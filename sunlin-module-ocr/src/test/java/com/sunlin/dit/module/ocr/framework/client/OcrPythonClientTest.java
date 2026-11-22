package com.sunlin.dit.module.ocr.framework.client;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.sunlin.dit.framework.common.exception.ServiceException;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeRequest;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeResponse;
import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import okhttp3.mockwebserver.MockResponse;
import okhttp3.mockwebserver.MockWebServer;
import okhttp3.mockwebserver.RecordedRequest;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.web.client.RestClient;

import java.nio.charset.StandardCharsets;

import static com.sunlin.dit.module.ocr.enums.ErrorCodeConstants.*;
import static org.junit.jupiter.api.Assertions.*;

/**
 * F-1/F-4/F-5/AC-9：multipart 四字段、内部凭证头、稳定错误码映射、启动校验。
 */
class OcrPythonClientTest {

    private MockWebServer server;
    private OcrProperties properties;

    @BeforeEach
    void setUp() throws Exception {
        server = new MockWebServer();
        server.start();
        properties = new OcrProperties();
        properties.setBaseUrl(server.url("/").toString());
        properties.setInternalToken("unit-test-token");
    }

    @AfterEach
    void tearDown() throws Exception {
        server.shutdown();
    }

    private OcrPythonClient client() {
        return new OcrPythonClient(properties, new ObjectMapper(), RestClient.builder());
    }

    private OcrPythonRecognizeRequest request() {
        return OcrPythonRecognizeRequest.builder()
                .content("file-bytes".getBytes(StandardCharsets.UTF_8))
                .fileName("sample.png")
                .lang("en,zh-Hans,zh-Hant")
                .withBox(true)
                .withPreview(false)
                .requestId("req-1")
                .build();
    }

    @Test
    void sendsFourPartsAndInternalHeaders() throws Exception {
        server.enqueue(new MockResponse().setResponseCode(200)
                .addHeader("Content-Type", "application/json").setBody("""
                {"requestId":"req-1","status":"ok","detectedFormat":"png",
                 "lang":["en"],"pages":1,"results":[],"preview":null}
                """));
        OcrPythonRecognizeResponse response = client().recognize(request());
        assertEquals("png", response.getDetectedFormat());

        RecordedRequest recorded = server.takeRequest();
        assertEquals("/v1/ocr/recognize", recorded.getPath());
        assertEquals("unit-test-token", recorded.getHeader("X-OCR-Internal-Token"));
        assertEquals("req-1", recorded.getHeader("X-Request-Id"));
        String body = recorded.getBody().readUtf8();
        assertTrue(body.contains("name=\"file\""));
        assertTrue(body.contains("name=\"lang\""));
        assertTrue(body.contains("name=\"withBox\""));
        assertTrue(body.contains("name=\"withPreview\""));
        assertTrue(body.contains("true"));
        assertTrue(body.contains("false"));
    }

    @Test
    void mapsPythonErrorCodesWithoutLeakingMessage() {
        server.enqueue(new MockResponse().setResponseCode(422).setBody("""
                {"requestId":"req-1","status":"error",
                 "error":{"code":"PAGE_LIMIT_EXCEEDED","message":"internal path /srv/secret"}}
                """));
        ServiceException ex = assertThrows(ServiceException.class, () -> client().recognize(request()));
        assertEquals(OCR_PAGE_LIMIT_EXCEEDED.getCode(), ex.getCode());
        assertFalse(ex.getMessage().contains("/srv/secret"));
    }

    @Test
    void startupValidationFailsForMissingTokenOrBadTimeout() {
        OcrProperties noToken = new OcrProperties();
        noToken.setInternalToken("");
        assertThrows(IllegalStateException.class, () -> OcrPythonClient.validateConfiguration(noToken));

        OcrProperties badTimeout = new OcrProperties();
        badTimeout.setInternalToken("t");
        badTimeout.setReadTimeoutMs(1_000L);
        assertThrows(IllegalStateException.class, () -> OcrPythonClient.validateConfiguration(badTimeout));
    }

}
