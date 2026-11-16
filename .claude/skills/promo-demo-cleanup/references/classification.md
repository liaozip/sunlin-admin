# A/B 分类速查（权威在 docs/guide/cleanup.md）

## A 类（清理）

| 形态 | 典型关键词 |
| --- | --- |
| 运行期配置 | `yudao-server`、`yudao-mcp-server`、`demo: true` |
| Swagger/@Schema 示例 | `https://www.iocoder.cn`、上游作者邮箱 |
| SQL 数据行 | `作者动态`、`Boot 开发文档`、`Cloud 开发文档`、`小租户`、`测试租户`、`yuanma`、`yudaoyuanma` |
| 运行时日志/注释外链 | `doc.iocoder.cn`、`t.zsxq.com`、上游 GitHub/Gitee issue 链接 |
| 推广文档与图片 | 《芋道 Spring Boot …入门》.md、`登录.jpg`（含上游地址栏）、`yudao-*.png` |
| 生成模板 | `.vm` 中的 `yudao-module-`、`iocoder.cn` 文档链接 |
| 内部标识符 | `yudaoCacheProperties`、`yudaoAiProperties`、`YuDaoLogin:`、`TODO @芋艿` |

## B 类（保留）

- `@author 芋道源码`（MIT 署名）
- `LICENSE`、README 与 `docs/governance/` 的出处引用
- `scripts/brand_core.py` 的 `com.sunlin.dit → cn.iocoder.yudao` 反向映射
- SQL 基线文件名 `ruoyi-vue-pro.sql`、`sql/tools/` 转换工具

## 外键安全清单（禁止删行）

这些表可能引用 `system_users` 演示行，必须先查再决定：

- `system_dept.leader_user_id`
- `system_user_role.user_id`
- `system_notify_message.user_id`
- `system_tenant.contact_user_id`
- `system_role_menu.menu_id`（删推广菜单时同步删关联）

处理策略：保留行与主键，中和 username/nickname/email 为 `demo-user`/`演示账号`/`demo-user@example.com`。
