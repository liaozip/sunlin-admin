"""AC-7/AC-8/AC-9: internal HTTP contract, flags, preview and error mapping."""

from __future__ import annotations

import io

import fitz
from fastapi.testclient import TestClient
from PIL import Image

from app.main import create_app

from conftest import FakeEngine, png_bytes


def multipart(fmt: str = "png") -> tuple[dict, bytes]:
    if fmt == "pdf":
        doc = fitz.open()
        doc.new_page()
        content = doc.tobytes()
        doc.close()
        return {"file": ("sample.pdf", content, "application/pdf")}, content
    if fmt == "svg":
        content = (b'<svg xmlns="http://www.w3.org/2000/svg" width="20" height="10">'
                   b'<rect width="20" height="10" fill="red"/></svg>')
        return {"file": ("sample.svg", content, "image/svg+xml")}, content
    return {"file": ("sample.png", png_bytes(), "image/png")}, png_bytes()


def client_for(settings, engine):
    return TestClient(create_app(settings, engine))


def test_contract_with_flags(settings, fake_engine, auth_headers):
    files, _ = multipart()
    with client_for(settings, fake_engine) as client:
        response = client.post("/v1/ocr/recognize", files=files,
                               data={"lang": "en,zh-Hans,zh-Hant", "withBox": "true",
                                     "withPreview": "false"}, headers=auth_headers)
    assert response.status_code == 200, response.text
    body = response.json()
    assert body["requestId"] == "req-123"
    assert body["status"] == "ok"
    assert body["modelVersion"] == "test-v1+cht"
    assert body["detectedFormat"] == "png"
    assert body["pages"] == 1
    assert body["preview"] is None  # F-6
    line = body["results"][0]["lines"][0]
    assert len(line["box"]) == 4 and all(len(point) == 2 for point in line["box"])
    assert 0 <= body["results"][0]["confidence"] <= 1
    assert body["results"][0]["page"] == 1
    assert fake_engine.calls[0] == (1, ["en", "zh-Hans", "zh-Hant"], True)


def test_traditional_request_without_model_fails_closed(settings, fake_engine_no_cht, auth_headers):
    """AC-B1-3: no fake 200 for a zh-Hant request when no CHT model is mounted."""
    files, _ = multipart()
    with client_for(settings, fake_engine_no_cht) as client:
        response = client.post("/v1/ocr/recognize", files=files,
                               data={"lang": "zh-Hant", "withBox": "true",
                                     "withPreview": "false"}, headers=auth_headers)
    assert response.status_code == 503, response.text
    body = response.json()
    assert body["error"]["code"] == "CHT_MODEL_MISSING"
    assert "Traceback" not in response.text
    assert fake_engine_no_cht.calls == []


def test_with_preview_true_adds_thumbnails_and_pdf_document(settings, fake_engine, auth_headers):
    files, _ = multipart("pdf")
    with client_for(settings, fake_engine) as client:
        response = client.post("/v1/ocr/recognize", files=files,
                               data={"lang": "en", "withBox": "false", "withPreview": "true"},
                               headers=auth_headers)
    assert response.status_code == 200, response.text
    preview = response.json()["preview"]
    assert len(preview["thumbnails"]) == 1
    assert preview["thumbnails"][0]["contentBase64"]
    assert preview["document"]["mimeType"] == "application/pdf"
    assert response.json()["results"][0]["lines"][0]["box"] is None
    assert fake_engine.calls[0][2] is False


def test_with_preview_false_still_normalizes_svg(settings, fake_engine, auth_headers, monkeypatch):
    import sys
    import types

    from conftest import png_bytes as make_png

    module = types.ModuleType("cairosvg")
    module.svg2png = lambda **_: make_png()  # type: ignore[attr-defined]
    monkeypatch.setitem(sys.modules, "cairosvg", module)

    files, _ = multipart("svg")
    with client_for(settings, fake_engine) as client:
        response = client.post("/v1/ocr/recognize", files=files,
                               data={"withPreview": "false"}, headers=auth_headers)
    assert response.status_code == 200, response.text
    assert response.json()["detectedFormat"] == "svg"
    assert response.json()["preview"] is None
    assert response.json()["results"][0]["text"]


def test_auth_and_validation_errors(settings, fake_engine, auth_headers):
    files, _ = multipart()
    with client_for(settings, fake_engine) as client:
        no_token = client.post("/v1/ocr/recognize", files=files)
        bad_token = client.post("/v1/ocr/recognize", files=files,
                                headers={"X-OCR-Internal-Token": "wrong"})
        bad_bool = client.post("/v1/ocr/recognize", files=files,
                               data={"withBox": "yes"}, headers=auth_headers)
        empty = client.post("/v1/ocr/recognize",
                            files={"file": ("empty.png", b"", "image/png")}, headers=auth_headers)
    assert no_token.status_code == 401
    assert no_token.json()["error"]["code"] == "UNAUTHORIZED"
    assert bad_token.status_code == 401
    assert bad_bool.status_code == 400
    assert bad_bool.json()["error"]["code"] == "INVALID_ARGUMENT"
    assert empty.status_code == 400
    assert empty.json()["error"]["code"] == "EMPTY_FILE"
    assert "Traceback" not in no_token.text
    assert fake_engine.calls == []


def test_page_limit_error_is_stable(fake_engine, auth_headers):
    from dataclasses import replace

    images = [Image.new("RGB", (4, 4), "white") for _ in range(3)]
    buffer = io.BytesIO()
    images[0].save(buffer, format="TIFF", save_all=True, append_images=images[1:])
    from app.settings import Settings

    limited = replace(Settings(internal_token="test-token", model_version="test-v1"), max_pages=2)
    with client_for(limited, fake_engine) as client:
        response = client.post("/v1/ocr/recognize",
                               files={"file": ("multi.tiff", buffer.getvalue(), "image/tiff")},
                               headers=auth_headers)
    assert response.status_code == 422
    body = response.json()
    assert body["error"]["code"] == "PAGE_LIMIT_EXCEEDED"
    assert body["pages"] == 3
    assert fake_engine.calls == []
