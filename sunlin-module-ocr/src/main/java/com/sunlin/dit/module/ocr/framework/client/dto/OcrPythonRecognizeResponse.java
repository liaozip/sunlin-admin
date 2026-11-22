package com.sunlin.dit.module.ocr.framework.client.dto;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * Python 内部响应（成功与失败共用错误信封）。字段与 ocr-service/app/schemas.py 对齐。
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true)
public class OcrPythonRecognizeResponse {

    private String requestId;
    private String status;
    private String detectedFormat;
    private List<String> lang;
    private Integer pages;
    private List<PageResult> results;
    private Preview preview;
    private String modelVersion;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class PageResult {
        private Integer page;
        private String text;
        private Double confidence;
        private List<Line> lines;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class Line {
        private String text;
        private List<List<Integer>> box;
        private Double confidence;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class Preview {
        private List<Thumbnail> thumbnails;
        private Document document;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class Thumbnail {
        private Integer page;
        private String mimeType;
        private Integer width;
        private Integer height;
        private String contentBase64;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class Document {
        private String mimeType;
        private String filename;
        private String contentBase64;
    }

    /** 错误响应信封：只读取 code，message 不向前端透传。 */
    @Data
    @NoArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class ErrorResponse {
        private String requestId;
        private String status;
        private ErrorDetail error;
        private Integer pages;
    }

    @Data
    @NoArgsConstructor
    @JsonIgnoreProperties(ignoreUnknown = true)
    public static class ErrorDetail {
        private String code;
        private String message;
    }

}
