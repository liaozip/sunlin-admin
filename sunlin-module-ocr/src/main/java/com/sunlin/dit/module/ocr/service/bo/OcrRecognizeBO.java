package com.sunlin.dit.module.ocr.service.bo;

import lombok.Builder;
import lombok.Data;

/**
 * Service 层输入。
 */
@Data
@Builder
public class OcrRecognizeBO {

    private byte[] content;
    private String fileName;
    private String lang;
    private boolean withBox;
    private boolean withPreview;
    private Long userId;
    private String requestId;
    private String contentSha256;

}
