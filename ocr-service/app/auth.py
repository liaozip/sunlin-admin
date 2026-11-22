"""Internal-token authentication: Java -> Python only; user JWTs are never accepted."""

from __future__ import annotations

import hmac

from fastapi import Header, Request

from .errors import OcrError


def verify_internal_token(
    request: Request,
    token: str | None = Header(default=None, alias="X-OCR-Internal-Token"),
) -> None:
    settings = request.app.state.settings
    if settings is None or not token or not hmac.compare_digest(token, settings.internal_token):
        raise OcrError("UNAUTHORIZED")
