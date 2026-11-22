package com.sunlin.dit.module.ocr.service;

import com.sunlin.dit.framework.common.exception.ServiceException;
import com.sunlin.dit.framework.test.core.ut.BaseMockitoUnitTest;
import com.sunlin.dit.module.infra.api.file.FileApi;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeRespVO;
import com.sunlin.dit.module.ocr.dal.dataobject.OcrRecognitionRecordDO;
import com.sunlin.dit.module.ocr.dal.mysql.OcrRecognitionRecordMapper;
import com.sunlin.dit.module.ocr.framework.cache.OcrResultCache;
import com.sunlin.dit.module.ocr.framework.client.OcrPythonClient;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeResponse;
import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeBO;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeResultBO;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.springframework.data.redis.RedisConnectionFailureException;
import org.springframework.test.util.ReflectionTestUtils;

import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.List;

import static com.sunlin.dit.framework.common.exception.util.ServiceExceptionUtil.exception;
import static com.sunlin.dit.module.ocr.enums.ErrorCodeConstants.OCR_BUSY;
import static com.sunlin.dit.module.ocr.enums.ErrorCodeConstants.OCR_FILE_EMPTY;
import static com.sunlin.dit.module.ocr.enums.ErrorCodeConstants.OCR_FILE_TOO_LARGE;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

/**
 * F-2/F-1/F-6/AC-12/AC-17：缓存命中、预览上传、失败记录。
 */
class OcrServiceImplTest extends BaseMockitoUnitTest {

    @InjectMocks
    private OcrServiceImpl ocrService;
    @Mock
    private OcrPythonClient ocrPythonClient;
    @Mock
    private OcrResultCache ocrResultCache;
    @Mock
    private FileApi fileApi;
    @Mock
    private OcrRecognitionRecordMapper ocrRecognitionRecordMapper;

    @BeforeEach
    void setUp() {
        ReflectionTestUtils.setField(ocrService, "properties", new OcrProperties());
    }

    private OcrRecognizeBO bo(boolean withPreview) {
        return bo(withPreview, "req-1");
    }

    private OcrRecognizeBO bo(boolean withPreview, String requestId) {
        return OcrRecognizeBO.builder()
                .content("png-bytes".getBytes(StandardCharsets.UTF_8))
                .fileName("sample.png")
                .lang("en,zh-Hans,zh-Hant")
                .withBox(true)
                .withPreview(withPreview)
                .userId(1L)
                .requestId(requestId)
                .bizId(42L)
                .build();
    }

    private OcrPythonRecognizeResponse pythonResponse(boolean withDocument) {
        OcrPythonRecognizeResponse.Line line = OcrPythonRecognizeResponse.Line.builder()
                .text("繁體測試").box(List.of(List.of(1, 2), List.of(3, 2), List.of(3, 4), List.of(1, 4)))
                .confidence(0.97).build();
        OcrPythonRecognizeResponse.PageResult page = OcrPythonRecognizeResponse.PageResult.builder()
                .page(1).text("繁體測試").confidence(0.97).lines(List.of(line)).build();
        OcrPythonRecognizeResponse.Preview preview = OcrPythonRecognizeResponse.Preview.builder()
                .thumbnails(List.of(OcrPythonRecognizeResponse.Thumbnail.builder()
                        .page(1).mimeType("image/png").width(10).height(10)
                        .contentBase64(Base64.getEncoder().encodeToString("thumb".getBytes())).build()))
                .document(withDocument ? OcrPythonRecognizeResponse.Document.builder()
                        .mimeType("application/pdf").filename("preview.pdf")
                        .contentBase64(Base64.getEncoder().encodeToString("pdf".getBytes())).build() : null)
                .build();
        return OcrPythonRecognizeResponse.builder()
                .requestId("python-req").status("ok").detectedFormat("pdf")
                .lang(List.of("en", "zh-Hans", "zh-Hant")).pages(1)
                .results(List.of(page)).preview(preview).build();
    }

    @Test
    void cacheMissCallsPythonAndWritesRecord() {
        when(ocrResultCache.buildKey(any(), anyString(), anyString(), anyBoolean(), anyBoolean()))
                .thenReturn("key-1");
        when(ocrResultCache.get("key-1")).thenReturn(null);
        when(ocrPythonClient.recognize(any())).thenReturn(pythonResponse(false));

        OcrRecognizeRespVO response = ocrService.recognize(bo(false));

        assertFalse(response.getCacheHit());
        assertEquals("req-1", response.getRequestId());  // not python-req
        assertEquals(1, response.getResults().size());
        assertEquals(4, response.getResults().get(0).getLines().get(0).getBox().size());
        assertNull(response.getPreviewUrl());
        assertNull(response.getPreview());
        verify(ocrResultCache).put(eq("key-1"), any());
        verifyNoInteractions(fileApi);
        ArgumentCaptor<OcrRecognitionRecordDO> captor = ArgumentCaptor.forClass(OcrRecognitionRecordDO.class);
        verify(ocrRecognitionRecordMapper).insert(captor.capture());
        assertEquals("SUCCESS", captor.getValue().getStatus());
        assertEquals("req-1", captor.getValue().getRequestId());
        assertEquals(42L, captor.getValue().getBizId());
    }

    @Test
    void missingBizIdIsFilledWithNumericValue() {
        when(ocrResultCache.buildKey(any(), anyString(), anyString(), anyBoolean(), anyBoolean()))
                .thenReturn("key-1");
        when(ocrResultCache.get("key-1")).thenReturn(null);
        when(ocrPythonClient.recognize(any())).thenReturn(pythonResponse(false));

        OcrRecognizeBO withoutBizId = OcrRecognizeBO.builder()
                .content("png-bytes".getBytes(StandardCharsets.UTF_8))
                .fileName("sample.png").lang("en").withBox(true)
                .requestId("req-fallback").build();
        ocrService.recognize(withoutBizId);

        assertNotNull(withoutBizId.getBizId());
        ArgumentCaptor<OcrRecognitionRecordDO> captor = ArgumentCaptor.forClass(OcrRecognitionRecordDO.class);
        verify(ocrRecognitionRecordMapper).insert(captor.capture());
        assertEquals(withoutBizId.getBizId(), captor.getValue().getBizId());
    }

    @Test
    void cacheDataAccessExceptionsDoNotFailSuccessfulRecognition() {
        when(ocrResultCache.buildKey(any(), anyString(), anyString(), anyBoolean(), anyBoolean()))
                .thenReturn("key-1");
        when(ocrResultCache.get("key-1")).thenThrow(new RedisConnectionFailureException("down"));
        when(ocrPythonClient.recognize(any())).thenReturn(pythonResponse(false));
        doThrow(new RedisConnectionFailureException("down")).when(ocrResultCache).put(eq("key-1"), any());

        OcrRecognizeRespVO response = ocrService.recognize(bo(false));

        assertFalse(response.getCacheHit());
        assertEquals(1, response.getResults().size());
        verify(ocrPythonClient).recognize(any());
        ArgumentCaptor<OcrRecognitionRecordDO> captor = ArgumentCaptor.forClass(OcrRecognitionRecordDO.class);
        verify(ocrRecognitionRecordMapper).insert(captor.capture());
        assertEquals("SUCCESS", captor.getValue().getStatus());
    }

    @Test
    void cacheHitSkipsPythonButStillWritesRecord() {
        when(ocrResultCache.buildKey(any(), anyString(), anyString(), anyBoolean(), anyBoolean()))
                .thenReturn("key-1");
        OcrRecognizeResultBO cached = OcrRecognizeResultBO.builder()
                .requestId("cached-req").lang("en").detectedFormat("png").pages(1)
                .results(List.of()).build();
        when(ocrResultCache.get("key-1")).thenReturn(cached);

        OcrRecognizeRespVO response = ocrService.recognize(bo(false, "current-req"));

        assertTrue(response.getCacheHit());
        assertEquals("current-req", response.getRequestId());
        verifyNoInteractions(ocrPythonClient);
        verify(ocrResultCache, never()).put(anyString(), any());
        ArgumentCaptor<OcrRecognitionRecordDO> captor = ArgumentCaptor.forClass(OcrRecognitionRecordDO.class);
        verify(ocrRecognitionRecordMapper).insert(captor.capture());
        assertEquals("current-req", captor.getValue().getRequestId());
    }

    @Test
    void withPreviewUploadsThumbnailsAndDocument() {
        when(ocrResultCache.buildKey(any(), anyString(), anyString(), anyBoolean(), anyBoolean()))
                .thenReturn("key-1");
        when(ocrResultCache.get("key-1")).thenReturn(null);
        when(ocrPythonClient.recognize(any())).thenReturn(pythonResponse(true));
        when(fileApi.createFile(any(), anyString(), anyString(), anyString()))
                .thenReturn("https://files/thumb.png", "https://files/detail.pdf");

        OcrRecognizeRespVO response = ocrService.recognize(bo(true));

        assertEquals("https://files/thumb.png", response.getPreviewUrl());
        assertEquals("https://files/thumb.png", response.getPreview().getThumbnails().get(0).getUrl());
        assertEquals("https://files/detail.pdf", response.getPreview().getDetailUrl());
        assertEquals("pdf", response.getPreview().getDetailType());
        verify(fileApi, times(2)).createFile(any(), anyString(), anyString(), anyString());
    }

    @Test
    void flipsFlagsProduceDifferentCacheKeys() {
        when(ocrResultCache.buildKey(any(), anyString(), anyString(), anyBoolean(), anyBoolean()))
                .thenReturn("key-box", "key-nobox");
        when(ocrResultCache.get(anyString())).thenReturn(null);
        when(ocrPythonClient.recognize(any())).thenReturn(pythonResponse(false));

        ocrService.recognize(bo(false));
        ocrService.recognize(OcrRecognizeBO.builder()
                .content("png-bytes".getBytes(StandardCharsets.UTF_8)).fileName("sample.png")
                .lang("en,zh-Hans,zh-Hant").withBox(false).withPreview(false).build());

        verify(ocrResultCache).buildKey(any(), anyString(), anyString(), eq(true), eq(false));
        verify(ocrResultCache).buildKey(any(), anyString(), anyString(), eq(false), eq(false));
        verify(ocrPythonClient, times(2)).recognize(any());
    }

    @Test
    void emptyFileWritesFailRecordWithNotNullColumns() {
        OcrRecognizeBO empty = OcrRecognizeBO.builder()
                .content(new byte[0]).fileName("empty.png").lang("en")
                .requestId("req-empty").bizId(42L).build();

        ServiceException ex = assertThrows(ServiceException.class, () -> ocrService.recognize(empty));
        assertEquals(OCR_FILE_EMPTY.getCode(), ex.getCode());

        ArgumentCaptor<OcrRecognitionRecordDO> captor = ArgumentCaptor.forClass(OcrRecognitionRecordDO.class);
        verify(ocrRecognitionRecordMapper).insert(captor.capture());
        OcrRecognitionRecordDO record = captor.getValue();
        assertEquals("FAIL", record.getStatus());
        assertEquals(String.valueOf(OCR_FILE_EMPTY.getCode()), record.getErrorCode());
        assertNotNull(record.getContentSha256());
        assertFalse(record.getContentSha256().isEmpty());
        assertEquals("en", record.getLang());
        assertEquals(0L, record.getFileSize());
        assertNotNull(record.getDurationMs());
        assertEquals(42L, record.getBizId());
    }

    @Test
    void oversizedFileWritesFailRecord() {
        OcrProperties small = new OcrProperties();
        small.setMaxFileBytes(4L);
        ReflectionTestUtils.setField(ocrService, "properties", small);
        OcrRecognizeBO oversized = OcrRecognizeBO.builder()
                .content("12345".getBytes(StandardCharsets.UTF_8)).fileName("big.png")
                .lang("en").requestId("req-big").bizId(43L).build();

        ServiceException ex = assertThrows(ServiceException.class, () -> ocrService.recognize(oversized));
        assertEquals(OCR_FILE_TOO_LARGE.getCode(), ex.getCode());

        ArgumentCaptor<OcrRecognitionRecordDO> captor = ArgumentCaptor.forClass(OcrRecognitionRecordDO.class);
        verify(ocrRecognitionRecordMapper).insert(captor.capture());
        assertEquals("FAIL", captor.getValue().getStatus());
        assertEquals(String.valueOf(OCR_FILE_TOO_LARGE.getCode()), captor.getValue().getErrorCode());
        assertNotNull(captor.getValue().getContentSha256());
        assertNotNull(captor.getValue().getLang());
        assertEquals(5L, captor.getValue().getFileSize());
        assertNotNull(captor.getValue().getDurationMs());
    }

    @Test
    void pythonErrorWritesFailRecordAndNoCache() {
        when(ocrResultCache.buildKey(any(), anyString(), anyString(), anyBoolean(), anyBoolean()))
                .thenReturn("key-1");
        when(ocrResultCache.get("key-1")).thenReturn(null);
        when(ocrPythonClient.recognize(any())).thenThrow(exception(OCR_BUSY));

        ServiceException ex = assertThrows(ServiceException.class, () -> ocrService.recognize(bo(false)));
        assertEquals(OCR_BUSY.getCode(), ex.getCode());
        verify(ocrResultCache, never()).put(anyString(), any());
        ArgumentCaptor<OcrRecognitionRecordDO> captor = ArgumentCaptor.forClass(OcrRecognitionRecordDO.class);
        verify(ocrRecognitionRecordMapper).insert(captor.capture());
        assertEquals("FAIL", captor.getValue().getStatus());
        assertEquals(String.valueOf(OCR_BUSY.getCode()), captor.getValue().getErrorCode());
    }

}
