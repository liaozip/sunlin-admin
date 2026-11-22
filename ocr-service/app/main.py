"""FastAPI application: lifespan loads the model exactly once."""

from __future__ import annotations

import asyncio
import logging
from contextlib import asynccontextmanager
from typing import AsyncIterator

from fastapi import FastAPI, Request
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse

from .api import router
from .errors import OcrError
from .limits import ConcurrencyLimiter
from .ocr_engine import OcrEngine
from .settings import Settings

logger = logging.getLogger("ocr")


def _error_response(request: Request, error: OcrError) -> JSONResponse:
    rid = request.headers.get("X-Request-Id") or "-"
    return JSONResponse(status_code=error.http_status, content=error.envelope(rid))


def create_app(settings: Settings | None = None, engine: OcrEngine | None = None) -> FastAPI:
    @asynccontextmanager
    async def lifespan(app: FastAPI) -> AsyncIterator[None]:
        nonlocal settings, engine
        app.state.not_ready_reason = None
        try:
            if settings is None:
                settings = Settings.from_env()
            app.state.settings = settings
            logger.info("OCR service config: %s", settings.public_summary())
            if engine is None:
                engine = await asyncio.to_thread(OcrEngine, settings)
            app.state.engine = engine
            await asyncio.to_thread(engine.warmup)
            app.state.limiter = ConcurrencyLimiter(
                settings.concurrency, settings.queue_size,
                settings.queue_wait_timeout_ms, settings.request_budget_ms,
            )
            app.state.ready = True
            logger.info("OCR model loaded once; ready=true")
        except Exception:
            # 模型加载失败时保持进程可探活，/health 返回 not-ready(503)
            logger.exception("OCR model failed to load; service stays not-ready")
            app.state.ready = False
            app.state.not_ready_reason = "模型加载失败"
        try:
            yield
        finally:
            app.state.ready = False

    app = FastAPI(title="OCR Sidecar (internal)", lifespan=lifespan)
    app.state.settings = settings
    app.state.engine = engine
    app.state.limiter = None
    app.state.ready = engine is not None and settings is not None
    app.include_router(router)

    @app.get("/health")
    async def health() -> JSONResponse:
        settings_now: Settings | None = app.state.settings
        engine_now = app.state.engine
        if not app.state.ready or settings_now is None or engine_now is None:
            reason = getattr(app.state, "not_ready_reason", None) or "模型尚未加载完成"
            model_state = "failed" if getattr(app.state, "not_ready_reason", None) else "loading"
            return JSONResponse(status_code=503, content={
                "status": "not-ready", "model": model_state, "reason": reason})
        return JSONResponse(content={
            "status": "ready",
            "model": "loaded",
            **settings_now.public_summary(),
            "modelVersion": engine_now.effective_model_version,
            "chtModel": engine_now.cht_enabled,
        })

    @app.exception_handler(OcrError)
    async def handle_ocr_error(request: Request, exc: OcrError) -> JSONResponse:
        return _error_response(request, exc)

    @app.exception_handler(RequestValidationError)
    async def handle_validation(request: Request, exc: RequestValidationError) -> JSONResponse:
        return _error_response(request, OcrError("INVALID_ARGUMENT"))

    @app.exception_handler(Exception)
    async def handle_unexpected(request: Request, exc: Exception) -> JSONResponse:
        logger.exception("unexpected OCR failure, requestId=%s", request.headers.get("X-Request-Id", "-"))
        return _error_response(request, OcrError("INTERNAL_ERROR"))

    return app


app = create_app()
