---
name: brand-replace
description: 需要批量替换包名、配置前缀或 Maven 坐标等品牌标识符时使用，触发词「换包名/改配置前缀/品牌替换」，不适用于文案润色或 MIT 署名修改。
base_version: baseline/1.0.0（上游 v2026.10 jdk25）
last_validated: 2026-11-16
owner: liaozip
---

# 包名与配置前缀替换

## 判定树

```
要改的是标识符吗（包名/坐标/配置前缀/revision）？
├─ 否（中文文案、版权文字、署名）→ 不在本 skill 范围，人工处理或转 promo-demo-cleanup。
└─ 是 → 属于哪个作用域？
   ├─ 仅包路径/Maven 坐标 → scope=pkg
   ├─ 仅 yudao.* 配置前缀 → scope=cfg
   └─ 两者都有 → scope=all
   → dry-run → 执行 apply/revert → 全量 grep 复核 → 编译验证
```

## 硬约束（不可推断，必须遵守）

- `revert` 仅用于跟版临时分支，禁止提交到 main。
- 禁止替换：DB 表前缀、Token Header、`@author 芋道源码`、MIT 文本、README/governance 出处引用。
- 脚本只处理 git 跟踪文件；无后缀的 `META-INF/services` 文件必须纳入（脚本已显式处理）。
- 复合词类名（如 `YudaoXxx`）按前缀替换，不能用 `\bYudao\b` 词边界。
- 替换后必须全量 grep 复核，不能只查主流后缀；`cn.iocoder` 仅允许留在 `scripts/brand_core.py` 的反向映射中。
- 若改动涉及 codegen 模板，必须同步断言基线（转 `codegen-fixture-sync`）。
- 改动先提交留痕。

## 命令（仅调用 scripts/，每行一条）

- dry-run 预览将改动的文件：`bash .claude/skills/brand-replace/scripts/dryrun.sh <pkg|cfg|all>`
- 执行替换：`bash .claude/skills/brand-replace/scripts/apply.sh <pkg|cfg|all> [revert]`
- 全量残留复核：`bash .claude/skills/brand-replace/scripts/verify.sh`

## 错误处理（仅列会导致事故的分支）

- 在 main 上执行 `revert` → 立即停止，会破坏主分支品牌。
- `verify.sh` 报告 `cn.iocoder` 出现在 `brand_core.py` 之外 → 不得提交，先修复。
- 替换后 codegen 测试失败 → 模板与断言基线不同步，转 `codegen-fixture-sync`。

## 参考（原理与流程，不在此复制）

- `docs/guide/brand-mapping.md`（映射表、双向桥接原理、五个踩坑、不替换清单）
- `docs/guide/codegen.md`（模板→断言基线链路，为何必须同步）
- `docs/guide/workflows.md`（最小验证、提交留痕）
