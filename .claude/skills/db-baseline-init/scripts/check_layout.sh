#!/usr/bin/env bash
# 检查数据库脚本布局是否齐备：只读。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
echo "=== 上游基线（方言目录） ==="
find sql -maxdepth 2 -name 'ruoyi-vue-pro*.sql' | sort
echo "=== 我方增量目录 ==="
if [ -d sunlin-db/migration ]; then
  echo "  存在: sunlin-db/migration"
else
  echo "  缺失: sunlin-db/migration —— 写增量迁移前先建此目录"
fi
echo "=== 配置文件中 PSCache 开关（应为 false） ==="
grep -rn 'pool-prepared-statements' sunlin-server/src/main/resources/ 2>/dev/null || echo "  未发现显式配置（Hikari 下无需配置）"
echo "=== 存储实现依赖（只查 import 与 Maven 坐标；注释中的 MinIO 字样不算） ==="
if git grep -nE 'import (io\.minio|com\.minio)|<artifactId>minio' -- '*.java' 'pom.xml' '**/pom.xml' 2>/dev/null; then
  echo "  警告: 发现 MinIO 专用代码依赖，必须清除"
else
  echo "  0 命中（注释中提及 MinIO/RustFS 属 S3 协议说明，合法）"
fi
