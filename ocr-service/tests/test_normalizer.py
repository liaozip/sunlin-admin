"""AC-3/AC-4/AC-6: image, TIFF and PDF normalization."""

from __future__ import annotations

import io

import pytest
from PIL import Image

from app.errors import OcrError
from app.normalizer import detect_format, normalize
from app.settings import Settings

from conftest import png_bytes


@pytest.mark.parametrize("fmt", ["PNG", "JPEG", "BMP", "GIF", "WEBP"])
def test_mainstream_images_are_single_page(fmt: str):
    buffer = io.BytesIO()
    Image.new("RGB", (20, 10), "red").save(buffer, format=fmt)
    doc = normalize(buffer.getvalue(), Settings(internal_token="t"))
    assert doc.detected_format == fmt.lower()
    assert len(doc.pages) == 1
    assert doc.pages[0].page == 1
    assert doc.pages[0].png_bytes.startswith(b"\x89PNG")


def test_multi_page_tiff_is_split_with_sequential_page_numbers():
    images = [Image.new("RGB", (10, 10), color) for color in ("red", "green", "blue")]
    buffer = io.BytesIO()
    images[0].save(buffer, format="TIFF", save_all=True, append_images=images[1:])
    doc = normalize(buffer.getvalue(), Settings(internal_token="t"))
    assert doc.detected_format == "tiff"
    assert [page.page for page in doc.pages] == [1, 2, 3]


def test_multi_page_pdf_is_rendered_with_sequential_page_numbers():
    import fitz

    pdf = fitz.open()
    pdf.new_page()
    pdf.new_page()
    content = pdf.tobytes()
    pdf.close()
    doc = normalize(content, Settings(internal_token="t"))
    assert doc.detected_format == "pdf"
    assert [page.page for page in doc.pages] == [1, 2]
    assert doc.document_mime == "application/pdf"


def test_page_limit_is_rejected_before_rendering():
    images = [Image.new("RGB", (4, 4), "white") for _ in range(3)]
    buffer = io.BytesIO()
    images[0].save(buffer, format="TIFF", save_all=True, append_images=images[1:])
    with pytest.raises(OcrError) as raised:
        normalize(buffer.getvalue(), Settings(internal_token="t", max_pages=2))
    assert raised.value.code == "PAGE_LIMIT_EXCEEDED"
    assert raised.value.pages == 3


def test_empty_and_oversized_files():
    settings = Settings(internal_token="t", max_file_bytes=32)
    with pytest.raises(OcrError) as empty:
        normalize(b"", settings)
    assert empty.value.code == "EMPTY_FILE"
    with pytest.raises(OcrError) as large:
        normalize(png_bytes(), settings)
    assert large.value.code == "FILE_TOO_LARGE"


def test_unsupported_payload():
    with pytest.raises(OcrError) as raised:
        detect_format(b"not-an-image-at-all")
    assert raised.value.code == "UNSUPPORTED_FORMAT"
