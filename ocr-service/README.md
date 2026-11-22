# OCR Sidecar（内部服务）

FastAPI + RapidOCR(CPU) 旁路服务，仅供 Java 单体在内网调用。**不监听公网端口**，不校验用户登录态；用户 JWT 在此服务上无效（F-5）。

## 本地运行

```bash
python -m venv .venv && . .venv/bin/activate
pip install -r requirements.txt
export OCR_INTERNAL_TOKEN='<由编排系统注入，禁止写入仓库>'
uvicorn app.main:app --host 127.0.0.1 --port 8000
curl http://127.0.0.1:8000/health
```

启动过程只构造一次 `OcrEngine`（模型单例）并预热一次空白图；`ready=true` 才表示模型可用。

## 环境变量

| 变量 | 默认 | 说明 |
| --- | --- | --- |
| `OCR_INTERNAL_TOKEN` | 必填 | 内部共享密钥；缺失则启动失败 |
| `OCR_MAX_PAGES` | 20 | 归一化后页数上限，超限立即返回 `PAGE_LIMIT_EXCEEDED` |
| `OCR_MAX_FILE_BYTES` | 16777216 | 单文件大小上限 |
| `OCR_CONCURRENCY` / `OCR_QUEUE_SIZE` | 1 / 20 | 执行位与有界等待位 |
| `OCR_QUEUE_WAIT_TIMEOUT_MS` | 5000 | 等待执行位超时 → `QUEUE_TIMEOUT` |
| `OCR_PER_PAGE_BUDGET_MS` / `OCR_NORMALIZATION_BUDGET_MS` | 3000 / 10000 | 总预算 = 归一化预算 + maxPages × 单页预算 |
| `OCR_DPI` / `OCR_THUMBNAIL_MAX_EDGE` | 150 / 960 | PDF 渲染 DPI 与缩略图最长边 |
| `OCR_MODEL_VERSION` | unknown | 进入 Java 缓存键；实际键值为 `<版本>+cht` / `<版本>+nocht`，隔离有无繁体模型的结果 |
| `OCR_CHT_REC_MODEL_PATH` | 空 | 繁体 recognizer 模型文件路径；未挂载时 `/health` 返回 `chtModel=false`，且含 `zh-Hant` 的请求直接失败 |
| `OCR_DEFAULT_LANG` | en,zh-Hans,zh-Hant | 默认语言；未部署繁体模型时须由编排系统改为不含 `zh-Hant` 的值 |

## 繁体模型

默认语言的简体/英文识别由 RapidOCR 自带 CPU 模型覆盖。繁体（3A）需将 `chinese_cht` recognizer 模型挂载到容器内，并通过 `OCR_CHT_REC_MODEL_PATH` 指向具体 `.onnx` 文件；构建镜像时可用：

```bash
docker build -f ocr-service/Dockerfile ocr-service \
  --build-arg CHT_REC_MODEL_URL='<模型包地址，由编排系统注入>' \
  --build-arg CHT_REC_MODEL_SHA256='<模型包 SHA-256，由编排系统注入>' \
  -t sunlin-ocr:prod
```

生产镜像 **fail-closed**：URL 或 SHA-256 任一为空即构建失败；校验和不匹配、解压后没有非空 `.onnx` 同样失败。仅本地开发/单测镜像可显式加 `--build-arg ALLOW_NO_CHT=1` 跳过内置繁体模型（此时请求含 `zh-Hant` 会返回 `CHT_MODEL_MISSING`/503，不回退默认引擎冒充繁体结果）。

真实繁体识别证据（非 FakeRapidOCR）需由具备模型的环境注入后运行，缺失即 skip 并标注“未运行”：

```bash
OCR_CHT_REAL_MODEL_PATH=/path/to/cht_rec.onnx \
OCR_CHT_SAMPLE_PATH=/path/to/traditional_sample.png \
OCR_CHT_EXPECTED_TEXT='繁體測試' \
python -m pytest -q -m real_cht
```

## 错误码

`UNAUTHORIZED / INVALID_ARGUMENT / EMPTY_FILE / UNSUPPORTED_FORMAT / SVG_UNSAFE / FILE_TOO_LARGE / PAGE_LIMIT_EXCEEDED / QUEUE_FULL / QUEUE_TIMEOUT / REQUEST_TIMEOUT / MODEL_NOT_READY / CHT_MODEL_MISSING / PREVIEW_UPLOAD_FAILED / INTERNAL_ERROR`。响应只含公开提示，不含堆栈、路径或凭证。

## 测试

```bash
python -m pytest -q
```
