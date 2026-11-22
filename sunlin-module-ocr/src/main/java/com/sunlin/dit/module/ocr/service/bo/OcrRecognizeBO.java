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
    /** 数字业务标识：操作日志 bizNo 与识别记录 biz_id 共用，禁止使用 UUID。 */
    private Long bizId;
    private String contentSha256;

}
