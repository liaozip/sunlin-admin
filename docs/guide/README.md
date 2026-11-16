# 开发指南（docs/guide）

本目录是 SunLin-Admin 后端**架构原理与操作流程的唯一权威**。`.claude/skills/*/SKILL.md` 只写硬约束与判定树，原理和流程用相对路径引用本目录，不复制正文。

## 文档索引

| 文档 | 内容 | 被哪些 skill 引用 |
| --- | --- | --- |
| `module-layout.md` | 模块分层、依赖方向、保留/已移除模块与依赖图 | upstream-module-import |
| `brand-mapping.md` | 品牌替换映射表、双向桥接脚本原理、踩坑与不替换清单 | brand-replace、upstream-version-merge |
| `workflows.md` | 跟版合并 SOP、引入模块 SOP、提交/双推规则、最小验证清单 | upstream-version-merge、upstream-module-import |
| `database.md` | PG/Redis/存储初始化坑、方言差异（历史）、数据资产目录关系 | sql-bootstrap |
| `sql-bootstrap.md` | 数据资产设计、废弃上游 SQL 的原因、规范数据标准、生命周期与校验 | sql-bootstrap |
| `codegen.md` | 代码生成引擎的模板→变量→产物链路、断言基线同步原理 | codegen-fixture-sync |
| `cleanup.md` | 上游残留的 A/B 分类标准、外键安全边界、为何保留 MIT 署名 | promo-demo-cleanup |

## 与治理文档的关系

- `docs/governance/`：版本映射（`version-map.md`）、提交规范（`commit-convention.md`）、补丁登记（`patch-registry.md`）、初始化清单（`init-checklist.md`）——记录**决策与事实**。
- `docs/guide/`：解释**为什么这样做、流程怎么走**；不重复治理文档的具体版本号与 commit。
- `AGENTS.md`：agent 必须遵守的硬约束摘要；原理回到本目录。

三处冲突时，优先级：`docs/governance/`（事实） > `docs/guide/`（解释） > `AGENTS.md`（摘要）。

## 维护规则

1. 新增流程先写进本目录对应文档，再在 skill 里加一行路径引用。
2. 本目录不写"执行命令清单"（那是 `scripts/` 的职责），只写原理、判定依据与风险边界。
3. 修改后同步更新引用它的 skill 的 `last_validated` 日期。
