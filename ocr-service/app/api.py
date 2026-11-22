"""Internal HTTP contract: POST /v1/ocr/recognize (multipart)."""

from __future__ import annotations

import asyncio
import time
import uuid

from fastapi import APIRouter, Depends, File, Form, Header, Request, UploadFile

from .auth import verify_internal_token
from .errors import OcrError
from .normalizer import normalize
from .preview import build_preview
from .schemas import OcrRecognizeResponse
from .settings import Settings

router = APIRouter(prefix="/v1", tags=["ocr"])


def _parse_bool(value: str, name: str) -> bool:
    normalized = value.strip().lower()
    if normalized not in ("true", "false"):
        raise OcrError("INVALID_ARGUMENT", f"{name} 必须为 true 或 false")
    return normalized == "true"


def _parse_langs(value: str) -> list[str]:
    langs = [part.strip() for part in value.split(",") if part.strip()]
    if not langs:
        raise OcrError("INVALID_ARGUMENT", "lang 不能为空")
    return langs


def _request_id(header_value: str | None) -> str:
    return header_value.strip() if header_value and header_value.strip() else str(uuid.uuid4())


def _process(content: bytes, settings, engine, langs: list[str], with_box: bool,
             with_preview: bool, budget_ms: int):
    """CPU-bound pipeline in a worker thread, with cooperative deadline checks."""
    deadline = time.monotonic() + budget_ms / 1000.0

    def check_deadline() -> None:
        if time.monotonic() > deadline:
            raise OcrError("REQUEST_TIMEOUT")

    document = normalize(content, settings)
    check_deadline()
    results = engine.recognize(document.pages, langs, with_box)
    check_deadline()
    preview = build_preview(document, settings) if with_preview else None
    check_deadline()
    return document, results, preview


@router.post("/ocr/recognize", response_model=OcrRecognizeResponse)
async def recognize(
    request: Request,
    file: UploadFile = File(...),
    lang: str = Form("en,zh-Hans,zh-Hant"),
    withBox: str = Form("true"),  # noqa: N803 - wire field name fixed by contract
    withPreview: str = Form("false"),  # noqa: N803 - F-1 explicit flag
    x_request_id: str | None = Header(default=None, alias="X-Request-Id"),
    _token: None = Depends(verify_internal_token),
) -> OcrRecognizeResponse:
    settings: Settings = request.app.state.settings
    engine = request.app.state.engine
    limiter = request.app.state.limiter
    if not request.app.state.ready or engine is None:
        raise OcrError("MODEL_NOT_READY")

    rid = _request_id(x_request_id)
    langs = _parse_langs(lang)
    with_box = _parse_bool(withBox, "withBox")
    with_preview = _parse_bool(withPreview, "withPreview")

    content = await file.read()
    if not content:
        raise OcrError("EMPTY_FILE")
    if len(content) > settings.max_file_bytes:
        raise OcrError("FILE_TOO_LARGE")

    # 同步 CPU/IO 工作放到线程，保持事件循环可响应 /health 与请求调度；
    # 总预算由 ConcurrencyLimiter 的 asyncio.timeout 兜底。
    async with limiter.acquire():
        document, results, preview = await asyncio.to_thread(
            _process, content, settings, engine, langs, with_box, with_preview,
            settings.request_budget_ms,
        )

    return OcrRecognizeResponse(
        requestId=rid,
        detectedFormat=document.detected_format,
        lang=langs,
        pages=len(document.pages),
        results=results,
        preview=preview,
        modelVersion=engine.effective_model_version,
    )
