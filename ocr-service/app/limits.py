"""Bounded concurrency + bounded queue + total request budget (F-4)."""

from __future__ import annotations

import asyncio
from contextlib import asynccontextmanager
from typing import AsyncIterator

from .errors import OcrError


class ConcurrencyLimiter:
    """At most ``concurrency`` running requests; at most ``queue_size`` waiters.

    Waiting longer than ``queue_wait_timeout_ms`` fails with QUEUE_TIMEOUT.
    Once a slot is acquired, the whole unit of work is bounded by
    ``request_budget_ms`` (normalization + OCR + preview).
    """

    def __init__(self, concurrency: int, queue_size: int,
                 queue_wait_timeout_ms: int, request_budget_ms: int):
        self._semaphore = asyncio.Semaphore(concurrency)
        self._queue_size = queue_size
        self._queue_wait_seconds = queue_wait_timeout_ms / 1000.0
        self._budget_seconds = request_budget_ms / 1000.0
        self._waiting = 0

    @property
    def waiting(self) -> int:
        return self._waiting

    @asynccontextmanager
    async def acquire(self) -> AsyncIterator[None]:
        if self._waiting >= self._queue_size:
            raise OcrError("QUEUE_FULL")
        self._waiting += 1
        acquired = False
        try:
            try:
                await asyncio.wait_for(self._semaphore.acquire(), timeout=self._queue_wait_seconds)
                acquired = True
            except (asyncio.TimeoutError, TimeoutError) as exc:
                raise OcrError("QUEUE_TIMEOUT") from exc
        finally:
            self._waiting -= 1

        try:
            try:
                async with asyncio.timeout(self._budget_seconds):
                    yield
            except (asyncio.TimeoutError, TimeoutError) as exc:
                raise OcrError("REQUEST_TIMEOUT") from exc
        finally:
            if acquired:
                self._semaphore.release()
