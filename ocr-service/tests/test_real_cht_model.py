"""AC-B1-4: real Traditional-Chinese model evidence (never faked by FakeRapidOCR).

The test is skipped unless an operator injects ALL THREE of:
  OCR_CHT_REAL_MODEL_PATH  - path to a real chinese_cht recognizer .onnx file
  OCR_CHT_SAMPLE_PATH      - path to a real image containing Traditional Chinese
  OCR_CHT_EXPECTED_TEXT    - text that the real model must recognise
A skip is reported as "未运行", never as a passing Traditional-Chinese result.
"""

from __future__ import annotations

import os

import pytest

from app.normalizer import PageImage
from app.ocr_engine import OcrEngine
from app.settings import Settings

pytestmark = pytest.mark.real_cht


def test_real_cht_model_recognizes_traditional_sample():
    model_path = os.getenv("OCR_CHT_REAL_MODEL_PATH", "")
    sample_path = os.getenv("OCR_CHT_SAMPLE_PATH", "")
    expected = os.getenv("OCR_CHT_EXPECTED_TEXT", "")
    if not (model_path and sample_path and expected
            and os.path.isfile(model_path) and os.path.isfile(sample_path)):
        pytest.skip("真实繁体模型/样本未提供，未运行（不得视为繁体验证通过）")

    engine = OcrEngine(Settings(internal_token="test", model_version="real-cht",
                                cht_rec_model_path=model_path))
    with open(sample_path, "rb") as sample:
        image_bytes = sample.read()
    results = engine.recognize([PageImage(1, image_bytes, 0, 0)], ["zh-Hant"], True)
    assert engine.cht_enabled is True
    assert expected in results[0].text
