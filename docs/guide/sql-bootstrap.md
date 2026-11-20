# 数据资产：规范初始化与演示数据生命周期

## 为什么要废弃上游 SQL

上游 `sql/<dialect>/ruoyi-vue-pro.sql` 是完整的**演示库**：除表结构外，还灌入了上游用于验证功能的混乱数据——`hrmteam`/`测试数据权限12`/`某个子部门 2`/`人力资源`/mock 云存储 AK/`我是 1 我开始 2 了`等。这些数据被整体继承后，即便做了品牌替换，底层仍是上游那套无意义的演示数据，且夹杂大量已删模块（mall/erp/crm/mes/hrm/oa/iot/cms）的菜单、字典与定时任务。

结论：上游 SQL 只能作为**表结构参考**，绝不能作为初始化入口。本仓用 `sunlin-db/postgresql/` 自持一套规范化初始化资产，随代码走、随跟版维护。

## 数据资产布局

```
sunlin-db/
├── postgresql/      01_schema ~ 06_notice：空库初始化（唯一入口，PG 原生）
├── cleanup/        clean_demo_data.sql：清到干净开发环境
├── scripts/        init.sh / clean-demo.sh / validate.sql / gen_dialects.py
├── kingbase/       人大金仓方言 schema.sql + README
├── highgo/         瀚高方言 schema.sql + README
├── opengauss/      openGauss 方言 schema.sql + README
├── dm8/            达梦 DM8 方言 schema.sql + README + flowable-patch-*（Liquibase SPI 适配源码与测试工程）
└── oceanbase/      OceanBase（MySQL 模式）方言 schema.sql + README
```

## 信创库适配（为何保留、如何生成）

上游的**演示数据**已废弃，但**信创适配能力**是资产，必须保留：各信创库的方言脚本现以我方 PG 标准库 `postgresql/01_schema.sql + 07_module_tables.sql` 为唯一基准，由 `sunlin-db/scripts/gen_dialects.py` 静态转换生成，**不含任何演示数据**（01+07 合并口径：151 表 / 121 主键 / 47 外键 / 297 索引 / 74 序列，与标准库一致；07 补篇来源见下）。每个信创库独立子目录，`schema.sql` 为准，`README.md` 记录部署要点与校验口径。

达梦的 `flowable-patch-6.8.0/`、`flowable-patch-8.0.0/` 是 Flowable Liquibase 的 DM8 方言 SPI 适配源码（当前 bpm 模块用 Flowable 8.0.0，对应 8.0.0 补丁），`flowable-patch-tests/` 是独立测试工程——它们只作参考资产，不编入主构建；需要时在 bpm 模块按目标库引入。方言脚本为静态转换产物，首次部署必须在目标库实测 DDL 与 Spring 启动后回填 README。

## 保留边界（为何是这些）

代码裁剪后保留 8 个业务模块：system/infra/bpm/report/pay/ai/mp/im。菜单从原 1859 条中按顶层递归保留 447 条（含 312 按钮权限），剔除 CMS/OA 顶层及 1052 个父节点已删的孤儿按钮；另删除 10 条代码生成演示案例菜单（上游演示页与前端均已删除，保留会 404）；字典从 344 类型中保留 71（system/infra/bpm/pay/mp/ai/im/report/common），剔除 mes/oa/hrm/iot/pms/fms/crm/mall 等已删模块 326 个。

## 规范演示数据设计

基座仍需要演示数据来支撑学习与功能验证，但必须规范：组织围绕"燊霖数智"设 4 个职能部门、电话/邮箱无重号；用户用中文姓名 + 规范号段 + 企业邮箱；角色最小权限；通知/公告为单据识别业务语境。全部账号统一 `SunLin@888`，超管固定 `SunLin`。

## 生命周期

1. **新环境**：`init.sh [dbname]` 仅对空库加载 6 个脚本。
2. **学习/演示后**：`clean-demo.sh [dbname]` 自动备份 + 交互确认后清到干净环境（保留结构/菜单/字典/超管）。
3. **改数据规范**：改 `postgresql/*.sql` → 在临时空库重放 → `validate.sql` 全绿 → 提交。
4. **校验**：`validate.sql` 八项闸门（超管唯一、无演示账号、无孤儿菜单、无已删字典、无上游外链、无示例存储、无 demo 表、密码 hash 正确）。

## 与跟版的关系

跟版合并上游时，上游必然带回 `sql/` 目录。治理规则：保持删除，禁止重新引入；表结构变化通过对比 `01_schema.sql` 人工合入。.claude/skills/brand-replace 与 upstream-version-merge 的 SOP 都遵守这条。

## 回滚

`clean-demo.sh` 每次清理前自动 `pg_dump -Fc` 到 `backup/`，输出 `pg_restore` 回滚命令。全量重建前的手工备份在 `backup/sunlin_admin_pre_bootstrap_*`，可完整恢复混乱前状态。
