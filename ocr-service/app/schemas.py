"""Internal contract models (Java -> Python -> Java)."""

from __future__ import annotations

from typing import Any

from pydantic import BaseModel, Field


class OcrLine(BaseModel):
    text: str
    box: list[list[int]] | None = None  # [[x,y],[x,y],[x,y],[x,y]]; null when withBox=false
    confidence: float


class OcrPageResult(BaseModel):
    page: int
    text: str
    confidence: float
    lines: list[OcrLine]


class OcrThumbnail(BaseModel):
    page: int
    mimeType: str
    width: int
    height: int
    contentBase64: str


class OcrDocument(BaseModel):
    mimeType: str
    filename: str
    contentBase64: str


class OcrPreview(BaseModel):
    thumbnails: list[OcrThumbnail]
    document: OcrDocument | None = None


class OcrRecognizeResponse(BaseModel):
    requestId: str
    status: str = "ok"
    detectedFormat: str
    lang: list[str]
    pages: int
    results: list[OcrPageResult]
    preview: OcrPreview | None = None
    modelVersion: str = ""
    extra: dict[str, Any] = Field(default_factory=dict, exclude=True)
