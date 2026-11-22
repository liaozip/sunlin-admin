package com.sunlin.dit.module.ocr.service.bo;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * 识别结果 BO：与 Python 响应一一对应，但 base64 已替换为可访问 URL。
 * 作为缓存值直接序列化，因此字段保持简单 POJO。
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OcrRecognizeResultBO {

    private String requestId;
    private String lang;
    private String detectedFormat;
    private Integer pages;
    private List<PageResult> results;
    private String previewUrl;
    private Preview preview;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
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
    public static class Line {
        private String text;
        private List<List<Integer>> box;
        private Double confidence;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class Preview {
        private List<Thumbnail> thumbnails;
        private String detailUrl;
        private String detailType;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class Thumbnail {
        private Integer page;
        private String url;
        private Integer width;
        private Integer height;
    }

}
