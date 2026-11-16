---
name: upstream-module-import
description: 需要从上游恢复被裁剪的业务模块或按上游规范新增模块时使用，触发词「恢复模块/引入模块/新增上游模块」，不适用于我方自研 sunlin-ext-* 模块。
base_version: baseline/1.0.0（上游 v2026.10 jdk25）
last_validated: 2026-11-16
owner: liaozip
---

# 按需引入上游模块

## 判定树

```
要动的是模块级目录吗？
├─ 否 → 不是本 skill 的范围，停止。
└─ 是 → 目标模块在"已移除清单"内吗？（mall/member/erp/wms/crm/mes/hrm/fms/pms/oa/iot/yudao-ui）
   ├─ 否 → 自研模块，走常规开发，停止。
   └─ 是 → 目标目录当前不存在吗？
      ├─ 否 → 先做差异分析，禁止覆盖，转人工。
      └─ 是 → 从 main 建临时分支 → 检出模块 → 加根 pom → brand-apply → 最小验证 → 合回 main。
```

## 硬约束（不可推断，必须遵守）

- 必须在临时分支操作；禁止在 main 上直接引入。
- 目标目录已存在时禁止覆盖；先比对差异并转人工。
- 根 pom `<modules>` 必须显式加入新模块，否则 `-pl` 找不到。
- 只做标识符替换（包名/坐标/配置前缀）；DB 表前缀、Token Header、`@author 芋道源码` 一律不动。
- 引入后必须评估演示代码与推广残留，按 `promo-demo-cleanup` 处理。
- 完成前必须跑最小验证清单；改动先提交留痕再继续。

## 命令（仅调用 scripts/，每行一条）

- 前置检查（分支/目录/清单）：`bash .claude/skills/upstream-module-import/scripts/precheck.sh <module>`
- 从上游 tag 检出模块目录：`bash .claude/skills/upstream-module-import/scripts/fetch_module.sh <module> <upstream-tag>`

## 错误处理（仅列会导致事故的分支）

- `precheck` 报告目录已存在 → 停止，不覆盖，转人工差异分析。
- 检出后 `@TableName`/权限标识与现有体系冲突 → 停止，回退临时分支。
- 最小验证中 codegen 或登录失败 → 不得合回 main，先定位。

## 参考（原理与流程，不在此复制）

- `docs/guide/module-layout.md`（分层、依赖方向、已移除清单、引入风险）
- `docs/guide/workflows.md`（引入模块 SOP、最小验证清单、提交与双推）
- `docs/guide/brand-mapping.md`（替换映射与不替换清单）
