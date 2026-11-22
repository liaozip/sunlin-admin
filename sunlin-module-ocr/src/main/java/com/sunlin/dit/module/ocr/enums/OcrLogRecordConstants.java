package com.sunlin.dit.module.ocr.enums;

/**
 * OCR 操作日志常量：只记 requestId、页数、状态、耗时，不记文件原文/凭证。
 */
public interface OcrLogRecordConstants {

    String OCR_TYPE = "OCR 识别";
    String OCR_RECOGNIZE_SUB_TYPE = "发起识别";
    String OCR_RECOGNIZE_SUCCESS = "完成 OCR 识别【{{#bo.requestId}}】";
    String OCR_RECOGNIZE_FAIL = "OCR 识别失败【{{#bo.requestId}}】";

}
