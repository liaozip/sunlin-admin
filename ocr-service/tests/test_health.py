"""AC-10: /health distinguishes ready from not-ready."""

from __future__ import annotations

from fastapi.testclient import TestClient

from app.main import create_app


def test_ready_health(settings, fake_engine):
    with TestClient(create_app(settings, fake_engine)) as client:
        response = client.get("/health")
    assert response.status_code == 200
    body = response.json()
    assert body["status"] == "ready"
    assert body["model"] == "loaded"
    assert body["chtModel"] is True
    assert body["modelVersion"] == "test-v1+cht"
    assert body["maxPages"] == 20
    assert "internal_token" not in body


def test_not_ready_health():
    # Lifespan not started => model not loaded.
    client = TestClient(create_app())
    response = client.get("/health")
    assert response.status_code == 503
    assert response.json()["status"] == "not-ready"


def test_model_load_failure_keeps_probe_available(monkeypatch):
    monkeypatch.delenv("OCR_INTERNAL_TOKEN", raising=False)
    with TestClient(create_app()) as client:
        response = client.get("/health")
    assert response.status_code == 503
    assert response.json()["status"] == "not-ready"
    assert response.json()["model"] == "failed"
