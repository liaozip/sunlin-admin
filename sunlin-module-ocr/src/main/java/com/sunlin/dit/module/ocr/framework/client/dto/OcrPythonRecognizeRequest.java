package com.sunlin.dit.module.ocr.framework.client.dto;

import lombok.Builder;
import lombok.Data;

/**
 * Java -> Python 内部请求参数（F-1：两个布尔标志显式携带）。
 */
@Data
@Builder
public class OcrPythonRecognizeRequest {

    private final byte[] content;
    private final String fileName;
    private final String lang;
    private final boolean withBox;
    private final boolean withPreview;
    private final String requestId;

}
