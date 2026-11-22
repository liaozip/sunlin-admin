package com.sunlin.dit.module.ocr.framework.client;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.sunlin.dit.framework.common.exception.ServiceException;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeRequest;
import com.sunlin.dit.module.ocr.framework.client.dto.OcrPythonRecognizeResponse;
import com.sunlin.dit.module.ocr.framework.config.OcrProperties;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.io.ByteArrayResource;
import org.springframework.http.HttpEntity;
import org.springframework.http.MediaType;
import org.springframework.http.client.MultipartBodyBuilder;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.util.MultiValueMap;
import org.springframework.util.StreamUtils;
import org.springframework.util.StringUtils;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestClient;

import java.io.IOException;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import java.time.Duration;

import static com.sunlin.dit.framework.common.exception.util.ServiceExceptionUtil.exception;
import static com.sunlin.dit.module.ocr.enums.ErrorCodeConstants.*;

/**
 * Java -> Python 内部 HTTP 客户端。仅内网调用 + 内部凭证，绝不配置重试。
 */
@Slf4j
@Component
public class OcrPythonClient {

    private final OcrProperties properties;
    private final ObjectMapper objectMapper;
    private final RestClient restClient;

    public OcrPythonClient(OcrProperties properties, ObjectMapper objectMapper,
                           RestClient.Builder restClientBuilder) {
        this.properties = properties;
        this.objectMapper = objectMapper;
        validateConfiguration(properties);

        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofMillis(properties.getConnectTimeoutMs()));
        factory.setReadTimeout(Duration.ofMillis(properties.getReadTimeoutMs()));
        this.restClient = restClientBuilder.baseUrl(properties.getBaseUrl())
                .requestFactory(factory)
                .build();
        log.info("[OcrPythonClient] 超时配置 connect={}ms read={}ms required>{}ms，不启用重试",
                properties.getConnectTimeoutMs(), properties.getReadTimeoutMs(),
                properties.requiredReadTimeoutMs());
    }

    /** F-5/F-4：启动即失败，避免运行期凭证缺失或合法请求被误超时。 */
    static void validateConfiguration(OcrProperties properties) {
        if (!StringUtils.hasText(properties.getInternalToken())) {
            throw new IllegalStateException("sunlin.ocr.internal-token 不能为空（请通过 OCR_SERVICE_TOKEN 注入）");
        }
        if (properties.getReadTimeoutMs() <= properties.requiredReadTimeoutMs()) {
            throw new IllegalStateException("sunlin.ocr.read-timeout-ms 必须大于 "
                    + properties.requiredReadTimeoutMs() + "ms（归一化 + maxPages×单页预算 + 排队 + 余量）");
        }
    }

    public OcrPythonRecognizeResponse recognize(OcrPythonRecognizeRequest request) {
        MultiValueMap<String, HttpEntity<?>> parts = buildParts(request);
        try {
            OcrPythonRecognizeResponse response = restClient.post()
                    .uri("/v1/ocr/recognize")
                    .header("X-OCR-Internal-Token", properties.getInternalToken())
                    .header("X-Request-Id", request.getRequestId())
                    .body(parts)
                    .retrieve()
                    .onStatus(status -> !status.is2xxSuccessful(), (req, res) -> {
                        String body = "";
                        try {
                            if (res.getBody() != null) {
                                body = StreamUtils.copyToString(res.getBody(), StandardCharsets.UTF_8);
                            }
                        } catch (IOException ignored) {
                            // 读取失败时仍按状态码返回稳定错误码，不泄漏原始报文
                        }
                        // 只记录 code + requestId，绝不输出 Python 的原始 message
                        String code = parseErrorCode(body);
                        log.warn("[recognize] Python 返回错误, requestId={}, code={}, http={}",
                                request.getRequestId(), code, res.getStatusCode().value());
                        throw mapPythonError(code, res.getStatusCode().value());
                    })
                    .body(OcrPythonRecognizeResponse.class);
            if (response == null) {
                throw exception(OCR_INTERNAL_ERROR);
            }
            return response;
        } catch (ServiceException ex) {
            throw ex;
        } catch (ResourceAccessException ex) {
            boolean timeout = hasTimeoutCause(ex);
            if (timeout) {
                throw exception(OCR_TIMEOUT);
            }
            throw exception(OCR_SERVICE_UNAVAILABLE);
        }
    }

    private MultiValueMap<String, HttpEntity<?>> buildParts(OcrPythonRecognizeRequest request) {
        ByteArrayResource file = new ByteArrayResource(request.getContent()) {
            @Override
            public String getFilename() {
                return request.getFileName();
            }
        };
        MultipartBodyBuilder builder = new MultipartBodyBuilder();
        builder.part("file", file, MediaType.APPLICATION_OCTET_STREAM);
        builder.part("lang", request.getLang());
        builder.part("withBox", String.valueOf(request.isWithBox()));
        builder.part("withPreview", String.valueOf(request.isWithPreview()));
        return builder.build();
    }

    private String parseErrorCode(String body) {
        try {
            OcrPythonRecognizeResponse.ErrorResponse envelope =
                    objectMapper.readValue(body, OcrPythonRecognizeResponse.ErrorResponse.class);
            return envelope.getError() == null ? "" : envelope.getError().getCode();
        } catch (Exception ignored) {
            return "";
        }
    }

    private static ServiceException mapPythonError(String code, int httpStatus) {
        if (code == null) {
            code = "";
        }
        return switch (code) {
            case "UNAUTHORIZED" -> exception(OCR_SERVICE_UNAUTHORIZED);
            case "INVALID_ARGUMENT" -> exception(OCR_PARAM_INVALID);
            case "EMPTY_FILE" -> exception(OCR_FILE_EMPTY);
            case "UNSUPPORTED_FORMAT" -> exception(OCR_FORMAT_UNSUPPORTED);
            case "SVG_UNSAFE" -> exception(OCR_SVG_UNSAFE);
            case "FILE_TOO_LARGE" -> exception(OCR_FILE_TOO_LARGE);
            case "PAGE_LIMIT_EXCEEDED" -> exception(OCR_PAGE_LIMIT_EXCEEDED);
            case "QUEUE_FULL", "QUEUE_TIMEOUT" -> exception(OCR_BUSY);
            case "REQUEST_TIMEOUT" -> exception(OCR_TIMEOUT);
            case "MODEL_NOT_READY" -> exception(OCR_SERVICE_UNAVAILABLE);
            case "CHT_MODEL_MISSING" -> exception(OCR_CHT_MODEL_MISSING);
            case "PREVIEW_UPLOAD_FAILED" -> exception(OCR_PREVIEW_FAILED);
            default -> httpStatus == 504 ? exception(OCR_TIMEOUT) : exception(OCR_INTERNAL_ERROR);
        };
    }

    private static boolean hasTimeoutCause(Throwable throwable) {
        Throwable current = throwable;
        while (current != null) {
            if (current instanceof SocketTimeoutException) {
                return true;
            }
            current = current.getCause();
        }
        return false;
    }

}
