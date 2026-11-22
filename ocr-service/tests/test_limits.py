"""AC-11/F-4: bounded queue, bounded waiters and total request timeout."""

from __future__ import annotations

import asyncio
import threading
import time

import pytest

import app.api as api
from app.errors import OcrError
from app.limits import ConcurrencyLimiter, check_deadline
from app.normalizer import NormalizedDocument, PageImage
from app.settings import Settings


def run(coro):
    return asyncio.run(coro)


def test_concurrency_is_serialized():
    limiter = ConcurrencyLimiter(1, 10, 1000, 5000)
    state = {"active": 0, "max": 0}

    async def work():
        async with limiter.acquire():
            state["active"] += 1
            state["max"] = max(state["max"], state["active"])
            await asyncio.sleep(0.01)
            state["active"] -= 1

    async def gather_work():
        await asyncio.gather(work(), work(), work())

    run(gather_work())
    assert state["max"] == 1


def test_queue_full_when_waiters_exceed_capacity():
    limiter = ConcurrencyLimiter(1, 1, 200, 5000)

    async def scenario():
        release = asyncio.Event()

        async def holder():
            async with limiter.acquire():
                await release.wait()

        async with limiter.acquire():
            first = asyncio.create_task(holder())
            await asyncio.sleep(0)
            await asyncio.sleep(0)  # ensure the waiter is registered
            assert limiter.waiting == 1
            with pytest.raises(OcrError) as raised:
                await holder()
            assert raised.value.code == "QUEUE_FULL"
            release.set()
        await first  # outer slot released, queued request now proceeds

    run(scenario())
    assert limiter.waiting == 0


def test_queue_wait_timeout():
    limiter = ConcurrencyLimiter(1, 5, 20, 5000)

    async def holder():
        async with limiter.acquire():
            await asyncio.sleep(0.06)

    async def scenario():
        async with limiter.acquire():
            with pytest.raises(OcrError) as raised:
                await holder()
            assert raised.value.code == "QUEUE_TIMEOUT"

    run(scenario())


def _stub_pipeline(monkeypatch, page_count: int = 1) -> None:
    """Avoid real format detection/cairo in the timeout tests."""
    document = NormalizedDocument(
        detected_format="png",
        pages=[PageImage(index + 1, b"stub", 1, 1) for index in range(page_count)],
    )
    monkeypatch.setattr(api, "normalize", lambda content, settings: document)
    monkeypatch.setattr(api, "build_preview", lambda document, settings: None)


def test_request_budget_timeout(monkeypatch):
    """The old sleep-only case now exercises the cooperative deadline path."""
    limiter = ConcurrencyLimiter(1, 1, 1000, 10)
    _stub_pipeline(monkeypatch)

    class SlowEngine:
        def recognize(self, pages, langs, with_box, deadline=None):
            time.sleep(0.05)
            check_deadline(deadline)
            return []

    async def scenario():
        with pytest.raises(OcrError) as raised:
            async with limiter.acquire():
                await asyncio.to_thread(
                    api._process, b"png", Settings(internal_token="t"),
                    SlowEngine(), ["en"], True, False, limiter.new_deadline(),
                )
        assert raised.value.code == "REQUEST_TIMEOUT"

    run(scenario())


def test_blocking_worker_keeps_slot_until_it_really_exits(monkeypatch):
    """AC-B2-1/3/4/5: a blocking ONNX-style worker cannot free its slot early."""
    limiter = ConcurrencyLimiter(1, 1, 30, 100)  # one waiter, short queue wait
    _stub_pipeline(monkeypatch, page_count=20)
    started = threading.Event()
    exited = threading.Event()

    class BlockingEngine:
        def recognize(self, pages, langs, with_box, deadline=None):
            started.set()
            try:
                for _page in pages:
                    time.sleep(0.02)  # blocking, not awaitable
                    check_deadline(deadline)
            finally:
                exited.set()
            return []

    async def contender():
        async with limiter.acquire():
            pass

    async def scenario():
        deadline = limiter.new_deadline()
        async with limiter.acquire():
            worker = asyncio.create_task(asyncio.to_thread(
                api._process, b"png", Settings(internal_token="t"),
                BlockingEngine(), ["en"], True, False, deadline))
            assert await asyncio.to_thread(started.wait, 0.5)

            # While the blocking worker is still running, its execution slot
            # must NOT be available to the next request (AC-B2-3).
            with pytest.raises(OcrError) as busy:
                await contender()
            assert busy.value.code == "QUEUE_TIMEOUT"
            assert not exited.is_set()

            with pytest.raises(OcrError) as raised:
                await worker
            assert raised.value.code == "REQUEST_TIMEOUT"
            assert exited.is_set(), "worker thread must exit after the deadline"

        # Only after leaving acquire() is the slot actually available again.
        async with limiter.acquire():
            pass

    run(scenario())
    assert limiter.waiting == 0
