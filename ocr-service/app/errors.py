"""Stable error codes of the OCR sidecar.

Java maps these codes to its own unified errors; never expose stack traces,
absolute paths, tokens or model file locations in ``message``.
"""

from __future__ import annotations

from http import HTTPStatus
from typing import Final


class OcrError(Exception):
    """Application error with a stable, public code."""

    def __init__(self, code: str, message: str | None = None, *, pages: int | None = None):
        self.code = code
        self.message = message or PUBLIC_MESSAGES.get(code, "OCR 处理失败")
        self.pages = pages
        super().__init__(self.message)

    @property
    def http_status(self) -> int:
        return HTTP_STATUS_BY_CODE.get(self.code, HTTPStatus.INTERNAL_SERVER_ERROR)

    def envelope(self, request_id: str) -> dict:
        body = {
            "requestId": request_id,
            "status": "error",
            "error": {"code": self.code, "message": self.message},
        }
        if self.pages is not None:
            body["pages"] = self.pages
        return body


PUBLIC_MESSAGES: Final[dict[str, str]] = {
    "UNAUTHORIZED": "OCR 服务拒绝访问",
    "INVALID_ARGUMENT": "OCR 参数不正确",
    "EMPTY_FILE": "文件为空",
    "UNSUPPORTED_FORMAT": "不支持的文件格式",
    "SVG_UNSAFE": "SVG 含被禁止的外部引用",
    "FILE_TOO_LARGE": "文件超过大小限制",
    "PAGE_LIMIT_EXCEEDED": "页数超过限制",
    "QUEUE_FULL": "OCR 服务繁忙，请稍后重试",
    "QUEUE_TIMEOUT": "OCR 服务繁忙，请稍后重试",
    "REQUEST_TIMEOUT": "OCR 处理超时",
    "MODEL_NOT_READY": "OCR 服务暂不可用",
    "CHT_MODEL_MISSING": "繁体识别模型未挂载",
    "PREVIEW_UPLOAD_FAILED": "OCR 预览生成失败",
    "INTERNAL_ERROR": "OCR 处理失败",
}

HTTP_STATUS_BY_CODE: Final[dict[str, int]] = {
    "UNAUTHORIZED": 401,
    "INVALID_ARGUMENT": 400,
    "EMPTY_FILE": 400,
    "UNSUPPORTED_FORMAT": 400,
    "SVG_UNSAFE": 400,
    "FILE_TOO_LARGE": 413,
    "PAGE_LIMIT_EXCEEDED": 422,
    "QUEUE_FULL": 429,
    "QUEUE_TIMEOUT": 429,
    "REQUEST_TIMEOUT": 504,
    "MODEL_NOT_READY": 503,
    "CHT_MODEL_MISSING": 503,
    "PREVIEW_UPLOAD_FAILED": 500,
    "INTERNAL_ERROR": 500,
}
