package com.sunlin.dit.module.ocr.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * 识别记录状态。
 */
@Getter
@AllArgsConstructor
public enum OcrStatusEnum {

    SUCCESS("SUCCESS"),
    FAIL("FAIL");

    private final String value;

}
