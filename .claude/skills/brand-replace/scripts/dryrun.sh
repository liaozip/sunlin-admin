#!/usr/bin/env bash
# 品牌替换 dry-run：只读列出将命中的文件与 hit 数，不修改。
# 用法: dryrun.sh <pkg|cfg|all>
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
SCOPE="${1:?用法: dryrun.sh <pkg|cfg|all>}"
case "$SCOPE" in pkg|cfg|all) ;; *) echo "scope 必须是 pkg|cfg|all" >&2; exit 2;; esac

echo "scope=$SCOPE（只读预览）"
if [ "$SCOPE" = "pkg" ] || [ "$SCOPE" = "all" ]; then
  echo "--- pkg: 包路径 / Maven 坐标命中文件数 ---"
  git grep -lE 'cn\.iocoder|<artifactId>yudao|<module>yudao|<groupId>yudao|2026\.10-jdk25-SNAPSHOT' -- '*.java' 'pom.xml' '**/pom.xml' 2>/dev/null | wc -l || true
fi
if [ "$SCOPE" = "cfg" ] || [ "$SCOPE" = "all" ]; then
  echo "--- cfg: 配置前缀命中（@Value/yaml/properties） ---"
  git grep -nE '(^|[^a-zA-Z])yudao\.|(^|[^a-zA-Z])yudao:' -- '*.yaml' '*.yml' '*.properties' '*.java' 2>/dev/null | head -20 || true
fi
echo "--- 不会修改任何文件；执行请用 apply.sh ---"
