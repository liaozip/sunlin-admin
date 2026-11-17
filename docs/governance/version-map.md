# 版本号规则与上游映射表

> 适用底座版本：自 v1.0.0 起
> 对照上游：ruoyi-vue-pro（月度发版：`vYYYY.MM(jdk8/11|jdk17/21|jdk25)` 三线同步 tag）
> 本地差异：我方版本与上游解耦，但每版必须登记上游锚点
> 最后校验日期：2026-11-16
> 责任人：liaozip

## 1. 版本号规则

格式：`sunlin-vX.Y.Z`（语义化版本）

| 段 | 递增时机 |
|---|---|
| X | 基线分支迁移（如未来 Spring Boot 5 / master-jdkXX 换线）或不可兼容的架构重构 |
| Y | 一次上游跟版合入（每季度窗口或紧急安全补丁） |
| Z | 我方自有缺陷修复 / 小功能，不伴随上游合入 |

规则：
1. 每次发布必须在本表登记对应的上游 tag 与 commit。
2. 基线 tag `baseline/X.Y.0` 打在"与上游完全一致"的锚点 commit 上（跟版合入前），永不移动已有 tag。
3. 发布 jar 命名 `sunlin-server-{version}.jar`（对应 sunlin-server 改名后的 sunlin-server）。

## 2. 映射表

| 我方版本 | 上游 tag | 上游 commit（jdk25 线） | 合入/冻结日期 | 补丁登记表版本 | 备注 |
|---|---|---|---|---|---|
| baseline/1.0.0 | `v2026.10(jdk25)` | `67be917c2f4ffbcebc0ceb3bffa336accc65cba1` | 2026-11-16（基线冻结） | v0 | 初始化基线，main 与上游一致，无任何自有改动 |

## 3. 配对前端仓库映射（sunlin-admin-ui / sunlin-admin-uniapp）

前端基线锚点记录在后端版本表中**同步登记**，保证前后端跟版版本可追溯：

| 前端版本 | 前端上游 tag | 前端上游 commit | 冻结日期 | 配对后端版本 | 前端映射表 |
|---|---|---|---|---|---|
| baseline/ui-1.0.0（PC） | yudao-ui-admin-vue3 `v2026.10` | `283486d` | 2026-11-16 | baseline/1.0.0 | 见 PC 前端仓 docs/governance/version-map.md |
| baseline/uiapp-1.0.0（移动端） | yudao-ui-admin-uniapp `v2026.10` | `0b5230e` | 2026-11-17 | baseline/1.0.0 | 见移动端仓 docs/governance/version-map.md |
