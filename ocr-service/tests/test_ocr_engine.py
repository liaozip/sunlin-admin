"""AC-11/AC-2: model singleton, language routing, box handling and merge."""

from __future__ import annotations

import sys
import time
import types

import pytest

from app.errors import OcrError
from app.normalizer import PageImage
from app.ocr_engine import OcrEngine
from app.settings import Settings

from conftest import png_bytes


@pytest.fixture
def fake_rapidocr(monkeypatch):
    module = types.ModuleType("rapidocr_onnxruntime")
    instances: list[object] = []

    class FakeRapidOCR:
        def __init__(self, **kwargs):
            self.kwargs = kwargs
            instances.append(self)

        def __call__(self, image):
            text = "繁體測試" if self.kwargs.get("rec_model_path") else "简体 English"
            return [[[[0, 0], [20, 0], [20, 10], [0, 10]], text, 0.9]], [0.1]

    module.RapidOCR = FakeRapidOCR  # type: ignore[attr-defined]
    monkeypatch.setitem(sys.modules, "rapidocr_onnxruntime", module)
    return instances


def test_model_is_built_once_and_reused(fake_rapidocr):
    engine = OcrEngine(Settings(internal_token="t", model_version="v1", cht_rec_model_path=""))
    page = PageImage(1, png_bytes(), 40, 20)
    for _ in range(4):
        engine.recognize([page], ["en", "zh-Hans"], True)
    engine.warmup()
    assert len(fake_rapidocr) == 1
    assert engine.cht_enabled is False
    assert engine.effective_model_version == "v1+nocht"


def test_traditional_request_fails_when_no_model(fake_rapidocr):
    """AC-B1-3: zh-Hant must not be silently answered by the default engine."""
    engine = OcrEngine(Settings(internal_token="t", model_version="v1", cht_rec_model_path=""))
    page = PageImage(1, png_bytes(), 40, 20)
    with pytest.raises(OcrError) as raised:
        engine.recognize([page], ["zh-Hant"], True)
    assert raised.value.code == "CHT_MODEL_MISSING"
    assert raised.value.http_status == 503
    assert "rec_model_path" not in raised.value.message


def test_recognize_stops_between_pages_on_deadline(fake_rapidocr, monkeypatch):
    """AC-B2-2: a multi-page job must not continue after its budget is gone."""
    engine = OcrEngine(Settings(internal_token="t", model_version="v1"))
    calls: list[int] = []

    def slow_run(_engine, _image_bytes):
        calls.append(1)
        time.sleep(0.03)
        return []

    monkeypatch.setattr(OcrEngine, "_run", staticmethod(slow_run))
    pages = [PageImage(index, png_bytes(), 40, 20) for index in range(1, 5)]
    with pytest.raises(OcrError) as raised:
        engine.recognize(pages, ["en"], True, deadline=time.monotonic() + 0.01)
    assert raised.value.code == "REQUEST_TIMEOUT"
    assert len(calls) == 1  # stopped before the second page


def test_with_box_false_nulls_boxes(fake_rapidocr):
    engine = OcrEngine(Settings(internal_token="t", cht_rec_model_path=""))
    results = engine.recognize([PageImage(1, png_bytes(), 40, 20)], ["en"], False)
    assert results[0].lines[0].box is None
    assert results[0].text
    assert 0 <= results[0].confidence <= 1


def test_traditional_model_route_and_merge(fake_rapidocr, tmp_path):
    cht_model = tmp_path / "cht_rec.onnx"
    cht_model.write_bytes(b"model")
    engine = OcrEngine(Settings(internal_token="t", cht_rec_model_path=str(cht_model)))
    assert engine.cht_enabled is True
    assert engine.effective_model_version.endswith("+cht")
    assert len(fake_rapidocr) == 2

    both = engine.recognize([PageImage(1, png_bytes(), 40, 20)],
                            ["en", "zh-Hans", "zh-Hant"], True)
    assert both[0].lines[0].text == "繁體測試"  # duplicate box prefers cht result

    cht_only = engine.recognize([PageImage(1, png_bytes(), 40, 20)], ["zh-Hant"], True)
    assert cht_only[0].lines[0].text == "繁體測試"
