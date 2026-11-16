---
name: upstream-version-merge
description: 需要跟随上游月度发版做版本合并或同步 tag 时使用，触发词「跟版/合并上游/同步上游 tag」，不适用于单个 bugfix 或我方自有功能迭代。
base_version: baseline/1.0.0（上游 v2026.10 jdk25）
last_validated: 2026-11-16
owner: liaozip
---

# 跟版合并上游

## 判定树

```
是上游月度发版合并吗？
├─ 否（bugfix/自有迭代）→ 不用本 skill，走常规开发流程。
└─ 是 → 工作区干净且当前在 main 吗？
   ├─ 否 → 先提交/暂存，停止。
   └─ 是 → 临时分支 → revert → fetch+merge 上游 tag → 人工文案冲突 → apply → 验证 → 合回 main → 双推。
```

## 硬约束（不可推断，必须遵守）

- 禁止在 main 上直接 merge；必须先建临时分支。
- 顺序固定：`brand-revert.sh all` → merge 上游 tag → 人工处理文案冲突 → `brand-apply.sh all`。顺序错会导致冲突爆炸或品牌丢失。
- `upstream-gitee`/`upstream-github` 只读，永不 push。
- 只 fetch 目标 tag 所在线（jdk25 为一级维护线）；不要跨线合并。
- 合并后必须登记版本映射与 commit（见 `docs/governance/version-map.md`）。
- 验证通过后合回 main，带 sign-off 提交，走 `git-push-all.sh` 双推；禁止单独补推某一 remote。
- 改动先提交留痕，再做下一步。

## 命令（仅调用 scripts/，每行一条）

- 前置检查（分支/工作区/remote）：`bash .claude/skills/upstream-version-merge/scripts/precheck.sh`
- 拉取并列出可合并的上游 tag：`bash .claude/skills/upstream-version-merge/scripts/list_tags.sh`
- 执行跟版三步骤（revert→merge→apply）：`bash .claude/skills/upstream-version-merge/scripts/merge_flow.sh <upstream-tag>`

## 错误处理（仅列会导致事故的分支）

- 工作区不干净 → 停止，先提交留痕，禁止带脏工作区 merge。
- merge 出现文案类冲突 → 必须人工解决，禁止脚本自动选边。
- apply 后残留扫描非零 → 不得合回 main，先修复品牌残留。
- 双推任一 remote 失败 → 整体失败，排查后重跑，禁止只推成功的一侧。

## 参考（原理与流程，不在此复制）

- `docs/guide/workflows.md`（远程拓扑、跟版 SOP、最小验证、双推）
- `docs/guide/brand-mapping.md`（为何用双向桥接、脚本踩坑、不替换清单）
- `docs/governance/version-map.md`（版本规则与上下游映射事实）
