#!/usr/bin/env bash
# 运行代码生成断言测试（JDK 25）。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
cd "$ROOT"
export JAVA_HOME=/home/liaozip/jdks/jdk25
export PATH="$JAVA_HOME/bin:$PATH"
echo "运行 CodegenEngine*Test ..."
mvn -o -q -pl sunlin-module-infra -am -Dtest='CodegenEngine*Test' -Dsurefire.failIfNoSpecifiedTests=false test
echo "CODEGEN_TEST_OK"
