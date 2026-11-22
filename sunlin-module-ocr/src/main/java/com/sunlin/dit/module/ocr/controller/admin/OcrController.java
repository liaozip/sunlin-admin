package com.sunlin.dit.module.ocr.controller.admin;

import com.sunlin.dit.framework.common.pojo.CommonResult;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeReqVO;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeRespVO;
import com.sunlin.dit.module.ocr.service.OcrService;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeBO;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.io.IOException;

import static com.sunlin.dit.framework.common.exception.util.ServiceExceptionUtil.exception;
import static com.sunlin.dit.framework.common.pojo.CommonResult.success;
import static com.sunlin.dit.framework.security.core.util.SecurityFrameworkUtils.getLoginUserId;
import static com.sunlin.dit.module.ocr.enums.ErrorCodeConstants.OCR_PARAM_INVALID;

/**
 * 管理后台 OCR 接口。
 *
 * F-5：仅登录态 + 权限 ocr:recognize:create；不接收内部凭证、不加入 permit-all。
 */
@Tag(name = "管理后台 - OCR 识别")
@RestController
@RequestMapping("/ocr")
@Validated
public class OcrController {

    @Resource
    private OcrService ocrService;

    @PostMapping("/recognize")
    @Operation(summary = "上传文件并发起 OCR 识别")
    @PreAuthorize("@ss.hasPermission('ocr:recognize:create')")
    public CommonResult<OcrRecognizeRespVO> recognize(@Valid OcrRecognizeReqVO reqVO) {
        byte[] content;
        try {
            content = reqVO.getFile().getBytes();
        } catch (IOException ex) {
            throw exception(OCR_PARAM_INVALID);
        }
        OcrRecognizeBO bo = OcrRecognizeBO.builder()
                .content(content)
                .fileName(reqVO.getFile().getOriginalFilename())
                .lang(reqVO.getLang())
                .withBox(Boolean.TRUE.equals(reqVO.getWithBox()))
                .withPreview(Boolean.TRUE.equals(reqVO.getWithPreview()))
                .userId(getLoginUserId())
                .build();
        return success(ocrService.recognize(bo));
    }

}
