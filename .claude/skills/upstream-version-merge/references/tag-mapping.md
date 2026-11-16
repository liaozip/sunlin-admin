# 上游 tag 与本仓版本映射（速查）

> 事实权威在 `docs/governance/version-map.md`；此处只放跟版时需快速判断的规则。

- 上游每月同时打三条线：`(jdk8/11)`、`(jdk17/21)`、`(jdk25)`。本仓基线取 **jdk25 线**（一级维护线）。
- 当前基线：`baseline/1.0.0` ↔ 上游 `v2026.10(jdk25)` / commit `67be917c...` / 冻结日 2026-11-16。
- 基线 tag 打在"与上游完全一致"（revert 后）的锚点 commit，**永不移动**。
- 版本格式 `sunlin-vX.Y.Z`：X=换线/不兼容重构，Y=一次上游跟版合入，Z=我方自有修复。
- 每次跟版必须在 `version-map.md` 登记新上游 tag 与 commit，并打新的 `baseline/X.Y.0`。

## 选 tag 的判定

1. 只选 `v*`（上游正式 tag），不选本仓 `baseline/*`。
2. 同名版本优先 `v20XX.XX(jdk25)`；若目标线不存在则停止，不跨线。
3. 跟版前用 `list_tags.sh` 确认 tag 已 fetch 到本地。

## 网络通道

- 本机 HTTPS 直连 github.com 主站不通；git 走 SSH（`git@github.com`）。
- `upstream-gitee` 为日常 fetch 主通道；`upstream-github` 为校验源。
- 二者都**只读**，永不 push。
