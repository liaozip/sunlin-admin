# OCR 模型挂载点

默认引擎模型由 `rapidocr-onnxruntime` 包自带。繁体识别（3A）需要把 `chinese_cht` 的 recognizer 模型放在此目录（或由镜像构建参数解包到此处），并在运行时设置 `OCR_CHT_REC_MODEL_PATH` 指向该 `.onnx` 文件。

模型二进制不入库；镜像构建时用 `CHT_REC_MODEL_SHA256` 校验完整性。`/health` 的 `chtModel` 字段反映是否已成功加载繁体模型。
