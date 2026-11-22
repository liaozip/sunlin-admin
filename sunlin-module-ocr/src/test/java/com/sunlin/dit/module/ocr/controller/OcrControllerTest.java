package com.sunlin.dit.module.ocr.controller;

import com.sunlin.dit.framework.test.core.ut.BaseMockitoUnitTest;
import com.sunlin.dit.module.ocr.controller.admin.OcrController;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeReqVO;
import com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeRespVO;
import com.sunlin.dit.module.ocr.service.OcrService;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeBO;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.lang.annotation.Annotation;
import java.lang.reflect.Method;
import java.util.Arrays;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

/**
 * F-5 / AC-1：管理后台接口必须由登录态 + 权限保护，且不接收内部凭证。
 */
class OcrControllerTest extends BaseMockitoUnitTest {

    @Mock
    private OcrService ocrService;
    @InjectMocks
    private OcrController controller;

    @Test
    void recognizeRequiresLoginPermissionAndNeverAcceptsInternalToken() throws Exception {
        Class<?> controller = OcrController.class;
        assertEquals("/ocr", controller.getAnnotation(RequestMapping.class).value()[0]);

        Method method = controller.getMethod("recognize",
                com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeReqVO.class);
        assertNotNull(method.getAnnotation(PostMapping.class));

        PreAuthorize preAuthorize = method.getAnnotation(PreAuthorize.class);
        assertNotNull(preAuthorize, "OCR 接口必须声明 @PreAuthorize");
        assertTrue(preAuthorize.value().contains("ocr:recognize:create"),
                "权限点必须为 ocr:recognize:create");

        for (Annotation annotation : controller.getAnnotations()) {
            assertFalse(annotation.annotationType().getSimpleName().equals("PermitAll"),
                    "OCR 接口不得加入 permit-all");
        }
        boolean hasInternalTokenParam = Arrays.stream(method.getParameterTypes())
                .anyMatch(type -> type.getSimpleName().toLowerCase().contains("token"));
        assertFalse(hasInternalTokenParam, "管理后台接口不得解析内部凭证作为用户身份");
    }

    @Test
    void recognizePresetsRequestIdAndNumericBizIdForLogRecord() throws Exception {
        OcrRecognizeReqVO reqVO = new OcrRecognizeReqVO();
        reqVO.setFile(new MockMultipartFile("file", "sample.png", "image/png", "png".getBytes()));
        when(ocrService.recognize(any())).thenReturn(
                OcrRecognizeRespVO.builder().requestId("resp-1").build());

        controller.recognize(reqVO);

        ArgumentCaptor<OcrRecognizeBO> captor = ArgumentCaptor.forClass(OcrRecognizeBO.class);
        verify(ocrService).recognize(captor.capture());
        assertNotNull(captor.getValue().getRequestId(), "@LogRecord 成功/失败文案需要 requestId");
        assertFalse(captor.getValue().getRequestId().isBlank());
        assertNotNull(captor.getValue().getBizId(), "bizNo 必须是数字，不能是 UUID");
    }

}
