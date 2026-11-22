"""Bounded concurrency + bounded queue + cooperative total request budget (F-4)."""

from __future__ import annotations

import asyncio
import time
from contextlib import asynccontextmanager
from typing import AsyncIterator

from .errors import OcrError


def new_deadline(budget_seconds: float) -> float:
    """Absolute monotonic deadline; readable from a blocking worker thread."""
    return time.monotonic() + budget_seconds


def check_deadline(deadline: float | None) -> None:
    """Cooperative cancellation point.

    ``asyncio.timeout`` only cancels the *waiting* coroutine; an ONNX call in a
    worker thread keeps running. Workers therefore poll this deadline between
    normalization/pages/preview and fail explicitly instead of overrunning the
    budget unnoticed.
    """
    if deadline is not None and time.monotonic() >= deadline:
        raise OcrError("REQUEST_TIMEOUT")


class ConcurrencyLimiter:
    """At most ``concurrency`` running requests; at most ``queue_size`` waiters.

    Waiting longer than ``queue_wait_timeout_ms`` fails with QUEUE_TIMEOUT.
    The slot is released **only when the caller leaves the ``acquire`` block**,
    i.e. after the worker thread has really exited. There is deliberately no
    ``asyncio.timeout`` around ``yield``: cancelling the wait must never free
    the slot while OCR is still running.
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

    def new_deadline(self) -> float:
        """Start the per-request budget at the point the request is admitted."""
        return new_deadline(self._budget_seconds)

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
            yield
        finally:
            if acquired:
                self._semaphore.release()
