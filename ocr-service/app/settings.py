"""Environment driven settings. No credential is ever stored in the repository."""

from __future__ import annotations

import os
from dataclasses import dataclass, field


def _int(name: str, default: int) -> int:
    raw = os.getenv(name)
    return int(raw) if raw not in (None, "") else default


@dataclass(frozen=True)
class Settings:
    internal_token: str
    max_pages: int = field(default_factory=lambda: _int("OCR_MAX_PAGES", 20))
    max_file_bytes: int = field(default_factory=lambda: _int("OCR_MAX_FILE_BYTES", 16 * 1024 * 1024))
    concurrency: int = field(default_factory=lambda: _int("OCR_CONCURRENCY", 1))
    queue_size: int = field(default_factory=lambda: _int("OCR_QUEUE_SIZE", 20))
    queue_wait_timeout_ms: int = field(default_factory=lambda: _int("OCR_QUEUE_WAIT_TIMEOUT_MS", 5000))
    per_page_budget_ms: int = field(default_factory=lambda: _int("OCR_PER_PAGE_BUDGET_MS", 3000))
    normalization_budget_ms: int = field(default_factory=lambda: _int("OCR_NORMALIZATION_BUDGET_MS", 10000))
    dpi: int = field(default_factory=lambda: _int("OCR_DPI", 150))
    thumbnail_max_edge: int = field(default_factory=lambda: _int("OCR_THUMBNAIL_MAX_EDGE", 960))
    model_version: str = field(default_factory=lambda: os.getenv("OCR_MODEL_VERSION", "unknown"))
    cht_rec_model_path: str = field(default_factory=lambda: os.getenv("OCR_CHT_REC_MODEL_PATH", ""))
    default_lang: str = field(default_factory=lambda: os.getenv("OCR_DEFAULT_LANG", "en,zh-Hans,zh-Hant"))

    @classmethod
    def from_env(cls) -> "Settings":
        token = os.getenv("OCR_INTERNAL_TOKEN", "")
        if not token:
            raise RuntimeError("OCR_INTERNAL_TOKEN must be injected via environment")
        settings = cls(internal_token=token)
        settings.validate()
        return settings

    @property
    def request_budget_ms(self) -> int:
        """F-4: full budget = normalization + max_pages * per-page budget."""
        return self.normalization_budget_ms + self.max_pages * self.per_page_budget_ms

    def validate(self) -> None:
        for name in ("max_pages", "max_file_bytes", "concurrency", "queue_size",
                     "queue_wait_timeout_ms", "per_page_budget_ms", "normalization_budget_ms",
                     "dpi", "thumbnail_max_edge"):
            if getattr(self, name) <= 0:
                raise RuntimeError(f"{name} must be positive")
        if not self.default_lang.strip():
            raise RuntimeError("OCR_DEFAULT_LANG must not be blank")

    def public_summary(self) -> dict:
        """Safe for /health and startup logs: no token, no paths."""
        return {
            "modelVersion": self.model_version,
            "maxPages": self.max_pages,
            "maxFileBytes": self.max_file_bytes,
            "concurrency": self.concurrency,
            "queueSize": self.queue_size,
            "queueWaitTimeoutMs": self.queue_wait_timeout_ms,
            "requestBudgetMs": self.request_budget_ms,
            "dpi": self.dpi,
            "thumbnailMaxEdge": self.thumbnail_max_edge,
            "defaultLang": self.default_lang,
        }
