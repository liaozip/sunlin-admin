# OCR sidecar — Python/ONNX dependencies isolated from the Java build.
# Build context: sunlin-admin/ocr-service
FROM python:3.11-slim AS builder

ARG CHT_REC_MODEL_URL=""
ARG CHT_REC_MODEL_SHA256=""
# Production images MUST ship the Traditional-Chinese recognizer. Set to 1
# only for local development / unit-test images that intentionally omit it.
ARG ALLOW_NO_CHT="0"

RUN apt-get update && apt-get install -y --no-install-recommends \
        libmagic1 libcairo2 libglib2.0-0 curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /tmp/requirements.txt
RUN pip wheel --no-cache-dir --wheel-dir /wheels -r /tmp/requirements.txt

COPY models /models
# Traditional-Chinese recognizer (决策 3A): fail closed when it is absent.
# A supplied archive must match the SHA-256 and must actually contain a model;
# a checksum mismatch makes the image build fail (no silent fallback).
RUN if [ -z "$CHT_REC_MODEL_URL" ] || [ -z "$CHT_REC_MODEL_SHA256" ]; then \
      if [ "$ALLOW_NO_CHT" != "1" ]; then \
        echo "CHT_REC_MODEL_URL and CHT_REC_MODEL_SHA256 are required for production images (set ALLOW_NO_CHT=1 only for dev/test)" && exit 1; \
      fi; \
    else \
      curl -fsSL "$CHT_REC_MODEL_URL" -o /tmp/cht.tar.gz \
      && echo "$CHT_REC_MODEL_SHA256  /tmp/cht.tar.gz" | sha256sum -c - \
      && tar -xzf /tmp/cht.tar.gz -C /models \
      && rm -f /tmp/cht.tar.gz \
      && find /models -type f -name '*.onnx' -size +0c | grep -q . \
      || (echo "CHT model archive is missing, corrupt or has no non-empty .onnx file" && exit 1); \
    fi

FROM python:3.11-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
        libmagic1 libcairo2 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --system --uid 10001 ocr

COPY --from=builder /wheels /wheels
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir --no-index --find-links=/wheels -r /tmp/requirements.txt

WORKDIR /app
COPY app ./app
COPY --from=builder /models ./models
RUN chown -R ocr:ocr /app
USER ocr

ENV OCR_CONCURRENCY=1 \
    OCR_QUEUE_SIZE=20 \
    OCR_MAX_PAGES=20 \
    OCR_MAX_FILE_BYTES=16777216
EXPOSE 8000

HEALTHCHECK --interval=10s --timeout=3s --retries=3 \
  CMD python -c "import sys,urllib.request; sys.exit(0 if urllib.request.urlopen('http://127.0.0.1:8000/health', timeout=2).status == 200 else 1)"

# OCR_INTERNAL_TOKEN and OCR_CHT_REC_MODEL_PATH are injected by the orchestrator only.
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
