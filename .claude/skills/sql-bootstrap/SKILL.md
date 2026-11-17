---
name: sql-bootstrap
description: 初始化数据库、清除演示数据或维护规范测试数据与上游 SQL 废弃时使用，触发词「初始化数据/清演示数据/SQL 规范」，不适用于线上业务数据修数。
base_version: baseline/1.0.0（上游 v2026.10 jdk25）
last_validated: 2026-11-17
owner: liaozip
---

# SQL 规范与演示数据生命周期

## 判定树

```
要动的是初始化/演示数据吗？
├─ 否（线上修数/DDL 变更）→ 不是本 skill 范围，停止。
└─ 是 → 是全新空库初始化吗？
   ├─ 是 → init.sh（仅空库）→ validate.sql 全为 0。
   └─ 否 → 是清除演示数据吗？
      ├─ 是 → clean-demo.sh（自动备份+确认）→ validate.sql。
      └─ 否 → 是改规范数据内容吗？→ 改 postgresql/*.sql → 空库重放验证 → 提交。
```

## 硬约束（不可推断，必须遵守）

- 上游 `sql/` 已废弃，**禁止**用它初始化；本仓唯一入口是 `sunlin-db/scripts/init.sh`。
- init 仅用于空库；非空库先 `clean-demo.sh`，禁止在有余库上重放 schema。
- clean 前脚本自动 `pg_dump -Fc` 备份且必须交互输入 `yes`；禁止跳过备份。
- 保留模块 = system/infra/bpm/report/pay/ai/mp/im；菜单 437 条（已剔除代码生成演示案例 10 条）、字典 71 类型全量保留。
- 超管 `SunLin / SunLin@888` 不可改；其余演示账号密码统一 `SunLin@888`。
- 演示数据必须规范：部门无重号电话/邮箱、用户中文姓名+`@sunlin-dit.com`、角色最小权限、无已删模块字典/菜单、无上游外链。
- 跟版时上游若带回 `sql/`，保持删除，禁止重新引入。
- 脚本改动先提交留痕，禁止直接在主库盲测。

## 命令（仅调用 scripts/，每行一条）

- 空库初始化：`bash .claude/skills/sql-bootstrap/scripts/init.sh [dbname]`
- 清除演示数据：`bash .claude/skills/sql-bootstrap/scripts/clean-demo.sh [dbname]`
- 规范校验：`bash .claude/skills/sql-bootstrap/scripts/validate.sh [dbname]`

## 错误处理（仅列会导致事故的分支）

- 对非空库跑 init → 脚本已拦截；不得强推，先 clean 或建空库。
- clean 未备份成功 → 立即停止，禁止继续删除。
- validate 任一非零 → 不得交付，先修复 bootstrap SQL。

## 参考（原理与流程，不在此复制）

- `docs/guide/sql-bootstrap.md`（数据资产设计、废弃上游 SQL 的原因、规范数据标准）
- `docs/guide/database.md`（方言布局、PG 初始化坑）
- `docs/guide/cleanup.md`（A/B 分类、外键安全边界）
