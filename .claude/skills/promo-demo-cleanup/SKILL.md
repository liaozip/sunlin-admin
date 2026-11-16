---
name: promo-demo-cleanup
description: 需要清理残留的上游推广外链、演示账号或品牌文案时使用，触发词「清推广/清演示数据/扫描残留」，不适用于 MIT 署名与合法出处引用。
base_version: baseline/1.0.0（上游 v2026.10 jdk25）
last_validated: 2026-11-16
owner: liaozip
---

# 残留推广与演示数据清理

## 判定树

```
命中的是 MIT 署名/出处/桥接脚本反向映射吗？
├─ 是 → 合法保留，停止，不得删除。
└─ 否 → 会实际生效或面向用户展示吗？
   ├─ 否（纯内部且无害）→ 可保留，记录判断。
   └─ 是 → 是 SQL 中被引用的演示行吗？
      ├─ 是 → 就地中和（保留主键，改用户名/昵称/邮箱），禁止删行。
      └─ 否 → 删除行/文档/替换文案 → 全量 grep → 编译 → 涉及 codegen 则同步基线。
```

## 硬约束（不可推断，必须遵守）

- 合法保留清单：`@author 芋道源码`、MIT 文本、README/governance 出处、`scripts/brand_core.py` 反向映射、SQL 基线文件名与 `sql/tools/`。
- 演示行若被 `system_dept.leader_user_id`/`system_user_role`/`system_notify_message` 等引用，**只中和、不删行**。
- 删除推广菜单行时必须同时删除其 `system_role_menu` 关联行。
- 所有方言 SQL 基线必须一起改，避免各库初始化结果不一致。
- 只操作 git 跟踪文件；替换后按目录全量 grep（含无后缀文件）。
- 改动涉及配置则重新出包核对 jar；涉及 codegen 则转 `codegen-fixture-sync`。
- 改动先提交留痕。

## 命令（仅调用 scripts/，每行一条）

- 只读扫描残留（不修改）：`bash .claude/skills/promo-demo-cleanup/scripts/scan.sh`
- 复核清理后残留是否为 0：`bash .claude/skills/promo-demo-cleanup/scripts/verify.sh`

## 错误处理（仅列会导致事故的分支）

- 扫描命中合法保留项 → 不得删除，按判定树回流。
- 删除 SQL 演示行前未查外键引用 → 停止，改就地中和。
- `verify.sh` 非零且涉及 codegen 模板 → 不得提交，先同步断言基线。

## 参考（原理与流程，不在此复制）

- `docs/guide/cleanup.md`（A/B 分类标准、外键安全边界、验证口径）
- `docs/guide/database.md`（方言一致性、就地中和示例）
- `docs/guide/codegen.md`（模板与断言基线同步）
