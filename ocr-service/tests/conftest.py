"""Shared test helpers: no real ONNX model is needed for contract tests."""

from __future__ import annotations

import io

import pytest
from PIL import Image

from app.errors import OcrError
from app.schemas import OcrLine, OcrPageResult
from app.settings import Settings


def png_bytes(color: str = "white", size: tuple[int, int] = (40, 20)) -> bytes:
    buffer = io.BytesIO()
    Image.new("RGB", size, color).save(buffer, format="PNG")
    return buffer.getvalue()


@pytest.fixture
def settings() -> Settings:
    return Settings(internal_token="test-token", model_version="test-v1")


class FakeEngine:
    """Deterministic stand-in for the RapidOCR singleton."""

    def __init__(self, cht_enabled: bool = True):
        self.calls: list[tuple[int, list[str], bool]] = []
        self.warmup_calls = 0
        self.cht_enabled = cht_enabled

    @property
    def effective_model_version(self) -> str:
        """Mirror OcrEngine's cache-key suffix for API/health contract tests."""
        return "test-v1+cht" if self.cht_enabled else "test-v1+nocht"

    def warmup(self) -> None:
        self.warmup_calls += 1

    def recognize(self, pages, langs: list[str], with_box: bool, deadline=None) -> list[OcrPageResult]:
        if "zh-Hant" in langs and not self.cht_enabled:
            raise OcrError("CHT_MODEL_MISSING", "繁体识别模型未挂载")
        self.calls.append((len(pages), list(langs), with_box))
        results = []
        for page in pages:
            line = OcrLine(text="繁體測試 English 123", box=[[1, 2], [31, 2], [31, 18], [1, 18]],
                           confidence=0.97)
            results.append(OcrPageResult(page=page.page, text=line.text, confidence=0.97,
                                         lines=[line if with_box else OcrLine(
                                             text=line.text, box=None, confidence=0.97)]))
        return results


@pytest.fixture
def fake_engine() -> FakeEngine:
    return FakeEngine()


@pytest.fixture
def fake_engine_no_cht() -> FakeEngine:
    """Stand-in for a deployment where no Traditional model was injected."""
    return FakeEngine(cht_enabled=False)


@pytest.fixture
def auth_headers() -> dict[str, str]:
    return {"X-OCR-Internal-Token": "test-token", "X-Request-Id": "req-123"}
