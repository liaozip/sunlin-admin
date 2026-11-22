"""Format detection and normalization into per-page PNG images.

Detection uses magic bytes, never the file extension or Content-Type.
Heavy/third-party imports are lazy so security tests can run without cairo.
"""

from __future__ import annotations

import io
import re
from dataclasses import dataclass

from .errors import OcrError
from .settings import Settings

_IMAGE_FORMATS = {"png", "jpeg", "bmp", "gif", "webp"}
_MIME_TO_FORMAT = {
    "image/png": "png", "image/jpeg": "jpeg", "image/bmp": "bmp", "image/gif": "gif",
    "image/webp": "webp", "image/tiff": "tiff", "application/pdf": "pdf",
    "image/svg+xml": "svg",
}

_DOCTYPE_RE = re.compile(rb"<!DOCTYPE", re.IGNORECASE)
_ENTITY_RE = re.compile(rb"<!ENTITY", re.IGNORECASE)
_HREF_RE = re.compile(rb"(?:xlink:)?href\s*=\s*(['\"])(.*?)\1", re.IGNORECASE | re.DOTALL)
_EXTERNAL_RE = re.compile(rb"(?:[a-z][a-z0-9+.-]*:)?//|file:|data:", re.IGNORECASE)


@dataclass(frozen=True)
class PageImage:
    page: int
    png_bytes: bytes
    width: int
    height: int


@dataclass(frozen=True)
class NormalizedDocument:
    detected_format: str
    pages: list[PageImage]
    document_bytes: bytes | None = None  # PDF: original bytes; TIFF: synthesized PDF
    document_mime: str | None = None


def detect_format(content: bytes) -> str:
    """Return one of png/jpeg/bmp/gif/webp/tiff/svg/pdf, or raise UNSUPPORTED_FORMAT."""
    if content.startswith(b"\x89PNG\r\n\x1a\n"):
        return "png"
    if content.startswith(b"\xff\xd8\xff"):
        return "jpeg"
    if content.startswith((b"GIF87a", b"GIF89a")):
        return "gif"
    if content.startswith(b"BM"):
        return "bmp"
    if len(content) >= 12 and content[:4] == b"RIFF" and content[8:12] == b"WEBP":
        return "webp"
    if content.startswith((b"II*\x00", b"MM\x00*")):
        return "tiff"
    if content.startswith(b"%PDF-"):
        return "pdf"
    head = content[:4096].lstrip()
    if head.startswith(b"<?xml") or b"<svg" in head[:512].lower():
        if b"<svg" in head.lower():
            return "svg"

    # libmagic is the authoritative detector when available; signatures above
    # already cover the formats we support.
    try:
        import magic  # type: ignore

        mime = magic.from_buffer(content, mime=True) or ""
        detected = _MIME_TO_FORMAT.get(mime.lower().split(";")[0].strip())
        if detected:
            return detected
    except (ImportError, OSError):  # pragma: no cover - depends on host libmagic
        pass
    raise OcrError("UNSUPPORTED_FORMAT")


def _pil_image_to_png(image) -> PageImage:
    from PIL import Image

    if image.mode not in ("RGB", "L"):
        image = image.convert("RGB")
    buffer = io.BytesIO()
    image.save(buffer, format="PNG")
    return PageImage(page=0, png_bytes=buffer.getvalue(), width=image.width, height=image.height)


def _normalize_images(content: bytes) -> PageImage:
    from PIL import Image, UnidentifiedImageError

    try:
        with Image.open(io.BytesIO(content)) as image:
            image.verify()
        with Image.open(io.BytesIO(content)) as image:
            if getattr(image, "n_frames", 1) > 1:
                image.seek(0)  # GIF: first frame only
            page = _pil_image_to_png(image)
    except (UnidentifiedImageError, OSError, ValueError) as exc:
        raise OcrError("UNSUPPORTED_FORMAT") from exc
    return page


def _assert_svg_safe(content: bytes) -> None:
    if _DOCTYPE_RE.search(content) or _ENTITY_RE.search(content):
        raise OcrError("SVG_UNSAFE")
    for match in _HREF_RE.finditer(content):
        target = match.group(2)
        if not target.startswith(b"#") or _EXTERNAL_RE.search(target):
            raise OcrError("SVG_UNSAFE")


def _normalize_svg(content: bytes) -> PageImage:
    _assert_svg_safe(content)

    def _deny(_url: str):
        raise OcrError("SVG_UNSAFE")

    try:
        import cairosvg  # type: ignore

        png = cairosvg.svg2png(bytestring=content, unsafe=False, url_fetcher=_deny)
    except OcrError:
        raise
    except Exception as exc:  # cairosvg/cairo failures are reported as unsafe/invalid SVG
        raise OcrError("SVG_UNSAFE") from exc
    return _normalize_images(png)


def _normalize_tiff(content: bytes, settings: Settings) -> NormalizedDocument:
    import tifffile
    from PIL import Image

    try:
        with tifffile.TiffFile(io.BytesIO(content)) as tif:
            if len(tif.pages) > settings.max_pages:
                raise OcrError("PAGE_LIMIT_EXCEEDED", pages=len(tif.pages))
            pages: list[PageImage] = []
            for index, tif_page in enumerate(tif.pages, start=1):
                array = tif_page.asarray()
                image = Image.fromarray(array)
                page = _pil_image_to_png(image)
                pages.append(PageImage(page=index, png_bytes=page.png_bytes,
                                       width=page.width, height=page.height))
    except OcrError:
        raise
    except Exception as exc:
        raise OcrError("UNSUPPORTED_FORMAT") from exc
    return NormalizedDocument("tiff", pages)


def _normalize_pdf(content: bytes, settings: Settings) -> NormalizedDocument:
    import fitz  # PyMuPDF

    try:
        with fitz.open(stream=content, filetype="pdf") as doc:
            if doc.needs_pass or doc.is_encrypted:
                raise OcrError("UNSUPPORTED_FORMAT")
            if doc.page_count > settings.max_pages:
                raise OcrError("PAGE_LIMIT_EXCEEDED", pages=doc.page_count)
            zoom = settings.dpi / 72.0
            matrix = fitz.Matrix(zoom, zoom)
            pages: list[PageImage] = []
            for index, pdf_page in enumerate(doc, start=1):
                pixmap = pdf_page.get_pixmap(matrix=matrix, alpha=False)
                png = pixmap.tobytes("png")
                page = _normalize_images(png)
                pages.append(PageImage(page=index, png_bytes=png,
                                       width=page.width, height=page.height))
    except OcrError:
        raise
    except Exception as exc:
        raise OcrError("UNSUPPORTED_FORMAT") from exc
    return NormalizedDocument("pdf", pages, document_bytes=content, document_mime="application/pdf")


def normalize(content: bytes, settings: Settings) -> NormalizedDocument:
    """Validate size, detect format, and split/render into pages.

    F-6: this function always runs, regardless of the withPreview flag.
    """
    if not content:
        raise OcrError("EMPTY_FILE")
    if len(content) > settings.max_file_bytes:
        raise OcrError("FILE_TOO_LARGE")

    detected = detect_format(content)
    if detected in _IMAGE_FORMATS:
        page = _normalize_images(content)
        return NormalizedDocument(detected, [PageImage(1, page.png_bytes, page.width, page.height)])
    if detected == "svg":
        page = _normalize_svg(content)
        return NormalizedDocument("svg", [PageImage(1, page.png_bytes, page.width, page.height)])
    if detected == "tiff":
        return _normalize_tiff(content, settings)
    if detected == "pdf":
        return _normalize_pdf(content, settings)
    raise OcrError("UNSUPPORTED_FORMAT")
