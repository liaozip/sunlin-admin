package com.sunlin.dit.module.ocr.enums;

import com.sunlin.dit.framework.common.exception.ErrorCode;

/**
 * OCR 模块错误码。
 *
 * 设计建议 1-041 段，但实施前 grep 发现该段已被 ai1-springai 占用，
 * 因此改用未占用的 1-042 段（见 implementation.md 记录）。
 */
public interface ErrorCodeConstants {

    // ========== OCR 1-042-000-000 ==========
    ErrorCode OCR_SERVICE_UNAUTHORIZED = new ErrorCode(1_042_000_000, "OCR 服务拒绝访问");
    ErrorCode OCR_PARAM_INVALID = new ErrorCode(1_042_000_001, "OCR 参数不正确");
    ErrorCode OCR_FILE_EMPTY = new ErrorCode(1_042_000_002, "文件为空");
    ErrorCode OCR_FORMAT_UNSUPPORTED = new ErrorCode(1_042_000_003, "不支持的文件格式");
    ErrorCode OCR_SVG_UNSAFE = new ErrorCode(1_042_000_004, "SVG 含被禁止的外部引用");
    ErrorCode OCR_FILE_TOO_LARGE = new ErrorCode(1_042_000_005, "文件超过大小限制");
    ErrorCode OCR_PAGE_LIMIT_EXCEEDED = new ErrorCode(1_042_000_006, "页数超过限制");
    ErrorCode OCR_BUSY = new ErrorCode(1_042_000_007, "OCR 服务繁忙，请稍后重试");
    ErrorCode OCR_TIMEOUT = new ErrorCode(1_042_000_008, "OCR 处理超时");
    ErrorCode OCR_SERVICE_UNAVAILABLE = new ErrorCode(1_042_000_009, "OCR 服务暂不可用");
    ErrorCode OCR_PREVIEW_FAILED = new ErrorCode(1_042_000_010, "OCR 预览生成失败");
    ErrorCode OCR_INTERNAL_ERROR = new ErrorCode(1_042_000_011, "OCR 处理失败");
    ErrorCode OCR_CHT_MODEL_MISSING = new ErrorCode(1_042_000_012, "繁体识别模型未就绪");

}
