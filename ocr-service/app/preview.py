"""Preview artifacts (base64 only); file storage stays in the Java module."""

from __future__ import annotations

import base64
import io

from PIL import Image

from .normalizer import NormalizedDocument
from .schemas import OcrDocument, OcrPreview, OcrThumbnail
from .settings import Settings


def _thumbnail(page, max_edge: int) -> OcrThumbnail:
    with Image.open(io.BytesIO(page.png_bytes)) as image:
        image = image.convert("RGB")
        scale = min(1.0, max_edge / max(image.width, image.height))
        if scale < 1.0:
            image = image.resize((max(1, int(image.width * scale)), max(1, int(image.height * scale))))
        buffer = io.BytesIO()
        image.save(buffer, format="PNG")
        width, height = image.size
    return OcrThumbnail(
        page=page.page, mimeType="image/png", width=width, height=height,
        contentBase64=base64.b64encode(buffer.getvalue()).decode("ascii"),
    )


def _tiff_to_pdf(document: NormalizedDocument) -> bytes:
    images = []
    for page in document.pages:
        with Image.open(io.BytesIO(page.png_bytes)) as image:
            images.append(image.convert("RGB"))
    buffer = io.BytesIO()
    images[0].save(buffer, format="PDF", save_all=True, append_images=images[1:])
    return buffer.getvalue()


def build_preview(document: NormalizedDocument, settings: Settings) -> OcrPreview | None:
    """F-6: caller invokes this only when withPreview=true."""
    thumbnails = [_thumbnail(page, settings.thumbnail_max_edge) for page in document.pages]
    detail: OcrDocument | None = None
    if document.detected_format == "pdf" and document.document_bytes:
        detail = OcrDocument(mimeType="application/pdf", filename="preview.pdf",
                             contentBase64=base64.b64encode(document.document_bytes).decode("ascii"))
    elif document.detected_format == "tiff" and len(document.pages) > 1:
        detail = OcrDocument(mimeType="application/pdf", filename="preview.pdf",
                             contentBase64=base64.b64encode(_tiff_to_pdf(document)).decode("ascii"))
    return OcrPreview(thumbnails=thumbnails, document=detail)
