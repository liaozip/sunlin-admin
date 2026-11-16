---
name: codegen-fixture-sync
description: 改动代码生成模板、生成器路径拼接或示例值导致断言失败时使用，触发词「改 codegen 模板/断言不匹配/同步基线」，不适用于普通业务代码改动。
base_version: baseline/1.0.0（上游 v2026.10 jdk25）
last_validated: 2026-11-16
owner: liaozip
---

# 代码生成模板与断言基线同步

## 判定树

```
改动在 src/main/resources/codegen 或 CodegenEngine 的路径/示例字面量吗？
├─ 否 → 不是本 skill 范围，停止。
└─ 是 → 断言基线在 src/test/resources/codegen 下同步改了吗？
   ├─ 否 → 按目录全量遍历同步（含无后缀文件、assert.json、author、示例域名）。
   └─ 是 → 跑 CodegenEngine*Test，全绿才算完成。
```

## 硬约束（不可推断，必须遵守）

- 模板里每个字面量都会原样进入生成结果；改任何示例值/注释/路径前缀都必须同步断言基线。
- 必须按目录遍历所有文件：基线含无后缀文件（`ErrorCodeConstants_手动操作`、`h2`、`InfraStudentMapper`），按扩展名过滤会漏。
- 基线文件中文路径在 `git ls-files` 中被转义加引号，禁止直接当路径读取；用文件系统遍历。
- codegen 目录内示例域名统一 `example.com`（不带 www），避免二次替换导致模板/基线分叉。
- 生成代码的 `@author` 来自 `codegen/table/*.json` 的 author 字段；基线里的 `@author` 是测试夹具，必须同步（非 MIT 署名，可改）。
- 测试未全绿不得提交；改动先提交留痕。

## 命令（仅调用 scripts/，每行一条）

- 检查模板与基线的不同步项：`bash .claude/skills/codegen-fixture-sync/scripts/check.sh`
- 运行代码生成断言测试：`bash .claude/skills/codegen-fixture-sync/scripts/test.sh`

## 错误处理（仅列会导致事故的分支）

- 测试报 "生成文件集合不匹配" → `assert.json` 的 filePath 未同步，先修路径。
- 测试报内容不匹配且差异是 `example.com`/`www.example.com` → 域名未归一化。
- 差异是 `@author` → 基线 author 与 `table.json` 不一致，同步 author 字段。

## 参考（原理与流程，不在此复制）

- `docs/guide/codegen.md`（模板→变量→产物→断言链路、三个同步陷阱、author 来源）
- `docs/guide/brand-mapping.md`（示例域名二次替换为何发生）
- `docs/guide/workflows.md`（最小验证、提交留痕）
