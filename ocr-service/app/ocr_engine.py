"""RapidOCR CPU engine, built once per process and reused for every request."""

from __future__ import annotations

import io
import os
from dataclasses import dataclass

from PIL import Image

from .errors import OcrError
from .limits import check_deadline
from .normalizer import PageImage
from .schemas import OcrLine, OcrPageResult
from .settings import Settings

DEFAULT_LANGS = {"en", "zh-Hans"}
CHT_LANG = "zh-Hant"


@dataclass(frozen=True)
class _RawLine:
    text: str
    box: list[list[int]]
    confidence: float

    def to_public(self, with_box: bool) -> OcrLine:
        return OcrLine(text=self.text, box=self.box if with_box else None,
                       confidence=round(self.confidence, 4))


class OcrEngine:
    """Singleton holder. Construct only from the FastAPI lifespan."""

    def __init__(self, settings: Settings):
        from rapidocr_onnxruntime import RapidOCR  # lazy: keeps unit tests light

        self.settings = settings
        self.default_engine = RapidOCR()
        self.cht_engine = None
        cht_path = settings.cht_rec_model_path
        if cht_path and os.path.isfile(cht_path):
            self.cht_engine = RapidOCR(rec_model_path=cht_path)
        self.model_version = settings.model_version
        self.cht_enabled = self.cht_engine is not None

    @property
    def effective_model_version(self) -> str:
        """Cache-key namespace: never mix results from a CHT and a no-CHT image."""
        return self.model_version + ("+cht" if self.cht_enabled else "+nocht")

    def warmup(self) -> None:
        """One throwaway inference per mounted engine at startup.

        A mounted but broken CHT model fails here, so /health ready=true always
        means every advertised engine is usable.
        """
        blank = io.BytesIO()
        Image.new("RGB", (8, 8), "white").save(blank, format="PNG")
        self._run(self.default_engine, blank.getvalue())
        if self.cht_enabled:
            self._run(self.cht_engine, blank.getvalue())

    @staticmethod
    def _run(engine, image_bytes: bytes) -> list[_RawLine]:
        import numpy as np

        with Image.open(io.BytesIO(image_bytes)) as image:
            image_array = np.asarray(image.convert("RGB"))
        result, _elapse = engine(image_array)
        lines: list[_RawLine] = []
        for item in result or []:
            try:
                box_raw, text, confidence = item[0], item[1], float(item[2])
            except (IndexError, TypeError, ValueError):
                continue
            box = [[int(round(float(point[0]))), int(round(float(point[1])))] for point in box_raw]
            if len(box) != 4 or not str(text).strip():
                continue
            lines.append(_RawLine(text=str(text), box=box, confidence=confidence))
        return lines

    @staticmethod
    def _iou(a: list[list[int]], b: list[list[int]]) -> float:
        def area(box: list[list[int]]) -> float:
            xs = [p[0] for p in box]
            ys = [p[1] for p in box]
            return max(0.0, max(xs) - min(xs)) * max(0.0, max(ys) - min(ys))

        ax0, ay0 = min(p[0] for p in a), min(p[1] for p in a)
        ax1, ay1 = max(p[0] for p in a), max(p[1] for p in a)
        bx0, by0 = min(p[0] for p in b), min(p[1] for p in b)
        bx1, by1 = max(p[0] for p in b), max(p[1] for p in b)
        inter = max(0, min(ax1, bx1) - max(ax0, bx0)) * max(0, min(ay1, by1) - max(ay0, by0))
        union = area(a) + area(b) - inter
        return inter / union if union > 0 else 0.0

    @classmethod
    def _merge(cls, default: list[_RawLine], cht: list[_RawLine]) -> list[_RawLine]:
        """Duplicate boxes prefer the traditional result when confidence is comparable."""
        used: set[int] = set()
        merged: list[_RawLine] = []
        for cht_line in cht:
            winner = cht_line
            for index, default_line in enumerate(default):
                if index in used or cls._iou(cht_line.box, default_line.box) < 0.85:
                    continue
                used.add(index)
                if default_line.confidence > cht_line.confidence + 0.05:
                    winner = default_line
                break
            merged.append(winner)
        merged.extend(line for index, line in enumerate(default) if index not in used)
        merged.sort(key=lambda line: (min(p[1] for p in line.box), min(p[0] for p in line.box)))
        return merged

    def recognize(self, pages: list[PageImage], langs: list[str], with_box: bool,
                  deadline: float | None = None) -> list[OcrPageResult]:
        use_cht = CHT_LANG in langs
        use_default = (not langs) or bool(set(langs) & DEFAULT_LANGS) or not use_cht
        if use_cht and self.cht_engine is None:
            # 决策 3A: never answer a Traditional-Chinese request with the
            # simplified/default engine and pretend it succeeded.
            raise OcrError("CHT_MODEL_MISSING", "繁体识别模型未挂载")

        results: list[OcrPageResult] = []
        for page in pages:
            # AC-B2-2: a multi-page request must stop at the budget instead of
            # running every page after the client has already timed out.
            check_deadline(deadline)
            default_lines = self._run(self.default_engine, page.png_bytes) if use_default else []
            check_deadline(deadline)
            cht_lines = self._run(self.cht_engine, page.png_bytes) if use_cht and self.cht_engine else []
            check_deadline(deadline)
            if use_cht and use_default:
                lines = self._merge(default_lines, cht_lines)
            else:
                lines = cht_lines if use_cht else default_lines
            public_lines = [line.to_public(with_box) for line in lines]
            confidence = (sum(line.confidence for line in public_lines) / len(public_lines)) if public_lines else 0.0
            results.append(OcrPageResult(
                page=page.page,
                text="\n".join(line.text for line in public_lines),
                confidence=round(confidence, 4),
                lines=public_lines,
            ))
        return results
