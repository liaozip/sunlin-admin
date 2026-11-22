package com.sunlin.dit.module.ocr.service;

import com.mzt.logapi.starter.annotation.LogRecord;
import cn.hutool.core.util.IdUtil;
import com.sunlin.dit.framework.common.exception.ServiceException;
import com.sunlin.dit.framework.tenant.core.context.TenantContextHolder;
import com.sunlin.dit.module.infra.api.file.FileApi;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrLineVO;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrPageVO;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrPreviewVO;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeRespVO;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrThumbnailVO;
import com.sunlin.dit.module.ocr.dal.dataobject.OcrRecognitionRecordDO;
import com.sunlin.dit.module.ocr.dal.mysql.OcrRecognitionRecordMapper;
import com.sunlin.dit.module.ocr.framework.cache.OcrResultCache;
import com.sunlin.dit.module.ocr.framework.client.OcrPythonClient;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeRequest;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeResponse;
import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeBO;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeResultBO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import org.springframework.dao.DataAccessException;

import jakarta.annotation.Resource;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Base64;
import java.util.HexFormat;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

import static com.sunlin.dit.framework.common.exception.util.ServiceExceptionUtil.exception;
import static com.sunlin.dit.module.ocr.enums.ErrorCodeConstants.*;
import static com.sunlin.dit.module.ocr.enums.OcrLogRecordConstants.*;
import static com.sunlin.dit.module.ocr.enums.OcrStatusEnum.FAIL;
import static com.sunlin.dit.module.ocr.enums.OcrStatusEnum.SUCCESS;

/**
 * OCR Service：缓存 -> Python 调用 -> 预览落存储 -> 记录落表。
 */
@Slf4j
@Service
public class OcrServiceImpl implements OcrService {

    @Resource
    private OcrPythonClient ocrPythonClient;
    @Resource
    private OcrResultCache ocrResultCache;
    @Resource
    private FileApi fileApi;
    @Resource
    private OcrRecognitionRecordMapper ocrRecognitionRecordMapper;
    @Resource
    private OcrProperties properties;

    @Override
    @LogRecord(type = OCR_TYPE, subType = OCR_RECOGNIZE_SUB_TYPE, bizNo = "{{#bo.bizId}}",
            success = OCR_RECOGNIZE_SUCCESS, fail = OCR_RECOGNIZE_FAIL)
    public OcrRecognizeRespVO recognize(OcrRecognizeBO bo) {
        long start = System.currentTimeMillis();
        String cacheKey = "";
        OcrRecognizeResultBO result = null;
        try {
            prepare(bo);
            cacheKey = ocrResultCache.buildKey(TenantContextHolder.getTenantId(),
                    bo.getContentSha256(), bo.getLang(), bo.isWithBox(), bo.isWithPreview());

            boolean cacheHit = false;
            result = readCache(cacheKey);
            if (result == null) {
                OcrPythonRecognizeResponse python = ocrPythonClient.recognize(
                        OcrPythonRecognizeRequest.builder()
                                .content(bo.getContent())
                                .fileName(bo.getFileName())
                                .lang(bo.getLang())
                                .withBox(bo.isWithBox())
                                .withPreview(bo.isWithPreview())
                                .requestId(bo.getRequestId())
                                .build());
                result = convertResult(python);
                if (bo.isWithPreview()) {
                    uploadPreviews(result, python, bo);
                }
                writeCache(cacheKey, result);
            } else {
                cacheHit = true;
            }

            // M2：缓存值里的 requestId 属于上一次请求；本次响应/识别记录必须
            // 使用当前 bo.requestId，避免缓存命中时前后不一致。
            result.setRequestId(bo.getRequestId());
            saveRecord(bo, result, cacheKey, SUCCESS.getValue(), null, cacheHit, start);
            return toRespVO(result, bo, cacheHit);
        } catch (ServiceException ex) {
            String errorCode = String.valueOf(ex.getCode());
            saveRecord(bo, result, cacheKey, FAIL.getValue(), errorCode, false, start);
            throw ex;
        } catch (Exception ex) {
            log.error("[recognize] OCR 处理失败, requestId={}", bo.getRequestId(), ex);
            saveRecord(bo, result, cacheKey, FAIL.getValue(),
                    String.valueOf(OCR_INTERNAL_ERROR.getCode()), false, start);
            throw exception(OCR_INTERNAL_ERROR);
        }
    }

    /** 参数校验、requestId/摘要生成；失败均以统一异常返回，不记录文件内容。 */
    private void prepare(OcrRecognizeBO bo) {
        if (!StringUtils.hasText(bo.getRequestId())) {
            bo.setRequestId(UUID.randomUUID().toString());
        }
        // Defensive for non-controller callers: @LogRecord requires a numeric
        // bizNo at method entry, never a UUID.
        if (bo.getBizId() == null) {
            bo.setBizId(IdUtil.getSnowflakeNextId());
        }
        byte[] content = bo.getContent();
        // M3：先把所有 NOT NULL 列写齐，再做校验抛错；否则 catch 分支里的
        // saveRecord 会因为 content_sha256/lang 为 null 插入失败并被吞掉。
        bo.setContentSha256(sha256Hex(content == null ? new byte[0] : content));
        String lang = StringUtils.hasText(bo.getLang()) ? bo.getLang().trim() : properties.getDefaultLang();
        bo.setLang(StringUtils.hasText(lang) ? lang : "-");
        if (content == null || content.length == 0) {
            throw exception(OCR_FILE_EMPTY);
        }
        if (content.length > properties.getMaxFileBytes()) {
            throw exception(OCR_FILE_TOO_LARGE);
        }
        if (!StringUtils.hasText(lang)) {
            throw exception(OCR_PARAM_INVALID);
        }
    }

    private static String sha256Hex(byte[] content) {
        try {
            return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(content));
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException("SHA-256 不可用", ex);
        }
    }

    /** M1：缓存设施故障只降级为未命中，不污染已经成功的识别结果。 */
    private OcrRecognizeResultBO readCache(String cacheKey) {
        try {
            return ocrResultCache.get(cacheKey);
        } catch (DataAccessException ex) {
            log.warn("[readCache] OCR 缓存不可用，按未命中处理, key={}", cacheKey, ex);
            return null;
        }
    }

    private void writeCache(String cacheKey, OcrRecognizeResultBO result) {
        try {
            ocrResultCache.put(cacheKey, result);
        } catch (DataAccessException ex) {
            log.warn("[writeCache] OCR 缓存不可用，跳过写入, key={}", cacheKey, ex);
        }
    }

    private static OcrRecognizeResultBO convertResult(OcrPythonRecognizeResponse python) {
        List<OcrRecognizeResultBO.PageResult> pages = java.util.stream.Stream.ofNullable(python.getResults())
                .flatMap(List::stream)
                .map(page -> OcrRecognizeResultBO.PageResult.builder()
                        .page(page.getPage())
                        .text(page.getText())
                        .confidence(page.getConfidence())
                        .lines(java.util.stream.Stream.ofNullable(page.getLines())
                                .flatMap(List::stream)
                                .map(line -> OcrRecognizeResultBO.Line.builder()
                                        .text(line.getText())
                                        .box(line.getBox())
                                        .confidence(line.getConfidence())
                                        .build())
                                .toList())
                        .build())
                .toList();
        return OcrRecognizeResultBO.builder()
                .requestId(python.getRequestId())
                .lang(python.getLang() == null ? null : String.join(",", python.getLang()))
                .detectedFormat(python.getDetectedFormat())
                .pages(python.getPages())
                .results(pages)
                .build();
    }

    /** F-1/F-6：仅 withPreview=true 时上传 base64，任一上传失败整单失败。 */
    private void uploadPreviews(OcrRecognizeResultBO result, OcrPythonRecognizeResponse python,
                                OcrRecognizeBO bo) {
        OcrPythonRecognizeResponse.Preview preview = python.getPreview();
        if (preview == null) {
            return;
        }
        try {
            java.util.List<OcrRecognizeResultBO.Thumbnail> thumbnails = new java.util.ArrayList<>();
            if (preview.getThumbnails() != null) {
                for (OcrPythonRecognizeResponse.Thumbnail item : preview.getThumbnails()) {
                    byte[] bytes = Base64.getDecoder().decode(item.getContentBase64());
                    String name = bo.getContentSha256() + "_p" + item.getPage() + ".png";
                    String url = fileApi.createFile(bytes, name, properties.getPreviewDirectory(),
                            "image/png");
                    thumbnails.add(OcrRecognizeResultBO.Thumbnail.builder()
                            .page(item.getPage()).url(url)
                            .width(item.getWidth()).height(item.getHeight()).build());
                }
            }
            String previewUrl = thumbnails.isEmpty() ? null : thumbnails.get(0).getUrl();
            String detailUrl = null;
            String detailType = null;
            if (preview.getDocument() != null) {
                String type = preview.getDocument().getMimeType();
                byte[] bytes = Base64.getDecoder().decode(preview.getDocument().getContentBase64());
                String name = bo.getContentSha256() + ".pdf";
                detailUrl = fileApi.createFile(bytes, name, properties.getDetailDirectory(), type);
                detailType = "pdf";
            }
            result.setPreviewUrl(previewUrl);
            result.setPreview(OcrRecognizeResultBO.Preview.builder()
                    .thumbnails(thumbnails).detailUrl(detailUrl).detailType(detailType).build());
        } catch (Exception ex) {
            log.error("[uploadPreviews] 预览产物上传失败, requestId={}", bo.getRequestId(), ex);
            throw exception(OCR_PREVIEW_FAILED);
        }
    }

    private OcrRecognizeRespVO toRespVO(OcrRecognizeResultBO result, OcrRecognizeBO bo, boolean cacheHit) {
        List<OcrPageVO> pages = result.getResults() == null ? List.of()
                : result.getResults().stream()
                .map(page -> OcrPageVO.builder()
                        .page(page.getPage())
                        .text(page.getText())
                        .confidence(page.getConfidence())
                        .lines(page.getLines() == null ? List.of() : page.getLines().stream()
                                .map(line -> OcrLineVO.builder()
                                        .text(line.getText()).box(line.getBox())
                                        .confidence(line.getConfidence()).build())
                                .toList())
                        .build())
                .toList();
        OcrRecognizeResultBO.Preview preview = result.getPreview();
        OcrPreviewVO previewVO = preview == null ? null : OcrPreviewVO.builder()
                .thumbnails(preview.getThumbnails() == null ? List.of()
                        : preview.getThumbnails().stream()
                        .map(thumb -> OcrThumbnailVO.builder()
                                .page(thumb.getPage()).url(thumb.getUrl())
                                .width(thumb.getWidth()).height(thumb.getHeight()).build())
                        .toList())
                .detailUrl(preview.getDetailUrl())
                .detailType(preview.getDetailType())
                .build();
        return OcrRecognizeRespVO.builder()
                .requestId(bo.getRequestId())
                .lang(bo.getLang())
                .detectedFormat(result.getDetectedFormat())
                .pages(result.getPages())
                .cacheHit(cacheHit)
                .results(pages)
                .previewUrl(result.getPreviewUrl())
                .preview(previewVO)
                .build();
    }

    /** 成功与失败均写记录；写记录失败只记日志，不影响主流程响应。 */
    private void saveRecord(OcrRecognizeBO bo, OcrRecognizeResultBO result, String cacheKey,
                            String status, String errorCode, boolean cacheHit, long start) {
        try {
            OcrRecognitionRecordDO record = new OcrRecognitionRecordDO();
            record.setBizId(bo.getBizId());
            record.setRequestId(bo.getRequestId());
            record.setUserId(bo.getUserId());
            record.setFileName(bo.getFileName());
            String fileName = bo.getFileName();
            if (fileName != null) {
                int dot = fileName.lastIndexOf('.');
                record.setFileType(dot >= 0 && dot < fileName.length() - 1
                        ? fileName.substring(dot + 1).toLowerCase(Locale.ROOT) : "");
            }
            record.setFileSize(bo.getContent() == null ? 0L : (long) bo.getContent().length);
            record.setContentSha256(bo.getContentSha256());
            record.setLang(bo.getLang());
            record.setWithBox(bo.isWithBox());
            record.setWithPreview(bo.isWithPreview());
            record.setPageCount(result == null ? null : result.getPages());
            record.setStatus(status);
            record.setErrorCode(errorCode);
            record.setCacheHit(cacheHit);
            record.setDurationMs(System.currentTimeMillis() - start);
            record.setResultRef(cacheKey);
            record.setPreviewUrl(result == null ? null : result.getPreviewUrl());
            record.setDetailUrl(result == null || result.getPreview() == null
                    ? null : result.getPreview().getDetailUrl());
            ocrRecognitionRecordMapper.insert(record);
        } catch (Exception ex) {
            // 可观测：字段摘要足以定位失败记录，绝不静默吞掉写库异常。
            log.error("[saveRecord] 识别记录写入失败, requestId={}, bizId={}, status={}, errorCode={}",
                    bo.getRequestId(), bo.getBizId(), status, errorCode, ex);
        }
    }

}
