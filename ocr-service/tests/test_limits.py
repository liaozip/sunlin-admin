"""AC-11/F-4: bounded queue, bounded waiters and total request timeout."""

from __future__ import annotations

import asyncio

import pytest

from app.errors import OcrError
from app.limits import ConcurrencyLimiter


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


def test_request_budget_timeout():
    limiter = ConcurrencyLimiter(1, 1, 1000, 10)

    async def scenario():
        with pytest.raises(OcrError) as raised:
            async with limiter.acquire():
                await asyncio.sleep(0.05)
        assert raised.value.code == "REQUEST_TIMEOUT"

    run(scenario())
