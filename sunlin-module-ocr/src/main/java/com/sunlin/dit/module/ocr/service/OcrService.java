package com.sunlin.dit.module.ocr.service;

import com.sunlin.dit.module.ocr.controller.admin.vo.OcrRecognizeRespVO;
import com.sunlin.dit.module.ocr.service.bo.OcrRecognizeBO;

public interface OcrService {

    /**
     * 发起一次 OCR 识别（鉴权由 Controller 负责）。
     */
    OcrRecognizeRespVO recognize(OcrRecognizeBO bo);

}
