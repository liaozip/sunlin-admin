"""AC-5: SVG rasterization and XXE/SSRF refusal."""

from __future__ import annotations

import sys
import types

import pytest

from app.errors import OcrError
from app.normalizer import normalize
from app.settings import Settings

from conftest import png_bytes


@pytest.fixture
def fake_cairosvg(monkeypatch):
    calls: dict[str, object] = {}
    module = types.ModuleType("cairosvg")

    def svg2png(**kwargs):
        calls.update(kwargs)
        assert kwargs["unsafe"] is False
        try:
            kwargs["url_fetcher"]("http://169.254.169.254/latest/meta-data")
        except OcrError:
            pass  # expected: external references are always denied
        else:
            raise AssertionError("url_fetcher must deny external URLs")
        return png_bytes()

    module.svg2png = svg2png  # type: ignore[attr-defined]
    monkeypatch.setitem(sys.modules, "cairosvg", module)
    return calls


SAFE_SVG = b'<svg xmlns="http://www.w3.org/2000/svg" width="20" height="10"><rect width="20" height="10" fill="red"/></svg>'


def test_safe_svg_is_rasterized(fake_cairosvg):
    doc = normalize(SAFE_SVG, Settings(internal_token="t"))
    assert doc.detected_format == "svg"
    assert len(doc.pages) == 1
    assert fake_cairosvg["unsafe"] is False


@pytest.mark.parametrize("payload", [
    b'<!DOCTYPE svg [<!ENTITY x SYSTEM "file:///etc/passwd">]><svg>&x;</svg>',
    b'<svg xmlns:xlink="http://www.w3.org/1999/xlink"><image xlink:href="http://169.254.169.254/x"/></svg>',
    b'<svg><image href="file:///etc/passwd"/></svg>',
    b'<svg><image href="//attacker.example/x.png"/></svg>',
])
def test_unsafe_svg_is_rejected_without_fetching(payload, fake_cairosvg):
    with pytest.raises(OcrError) as raised:
        normalize(payload, Settings(internal_token="t"))
    assert raised.value.code == "SVG_UNSAFE"
    assert not fake_cairosvg  # rasterizer was never invoked
