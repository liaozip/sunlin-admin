package com.sunlin.dit.module.ocr.controller;

import com.sunlin.dit.module.ocr.controller.admin.OcrController;
import org.junit.jupiter.api.Test;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.lang.annotation.Annotation;
import java.lang.reflect.Method;
import java.util.Arrays;

import static org.junit.jupiter.api.Assertions.*;

/**
 * F-5 / AC-1：管理后台接口必须由登录态 + 权限保护，且不接收内部凭证。
 */
class OcrControllerTest {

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

}
