# 上游残留清理：分类标准与安全边界

## 为什么要分类

上游 ruoyi-vue-pro 的代码与数据中混有两类内容：一类是 MIT 许可要求的署名与合法出处，另一类是演示账号、推广外链、宣传文档。一刀切替换会破坏许可合规或运行逻辑；只按关键词删除会漏掉实际生效的残留。因此先分类，再处理。

## A 类（应清理）

判定标准：**会实际生效或面向用户展示**，且不属于 MIT 署名/出处。

| 形态 | 例子 | 风险 |
| --- | --- | --- |
| 运行期配置 | `spring.application.name: yudao-server` | 传播到 MQ topic/exchange、OpenAPI、日志 |
| 面向用户的文档值 | `@Schema(example="https://www.iocoder.cn")`、Swagger license-url | 渲染在接口文档页面 |
| 后台菜单/租户/账号 | SQL 中的"作者动态""开发文档"外链菜单、演示租户、test 账号 | 导入数据库后直接展示 |
| 运行时日志与注释外链 | `log.error(...参考 https://doc.iocoder.cn...)` | 用户可见日志 |
| 推广文档/图片 | 《芋道 Spring Boot …入门》.md、`登录.jpg`（含上游地址栏截图） | 仓库内面向读者的宣传 |
| 生成模板 | codegen `.vm` 里的上游模块名与外链 | 污染用户新生成的代码 |
| 内部标识符 | Java 局部变量 `yudaoCacheProperties`、`YuDaoLogin:` 前缀 | 与品牌不符，但不影响外键 |

## B 类（合法保留）

| 形态 | 理由 |
| --- | --- |
| `@author 芋道源码` JavaDoc 署名 | MIT 上游署名，用户明确保留 |
| `LICENSE` MIT 协议文本 | 许可合规要求 |
| README、`docs/governance/` 中对 ruoyi-vue-pro 的出处引用与致谢 | 合法来源说明，非推广 |
| `scripts/brand_core.py` 中的反向映射（`com.sunlin.dit → cn.iocoder.yudao`） | 跟版 revert 必需的工具逻辑，不是展示残留 |
| SQL 基线文件名 `ruoyi-vue-pro.sql` 与 `sql/tools/` 转换工具 | 上游基线出处 |
| codegen 断言基线里的 `@author`（生成测试数据，非源码署名） | 需与 `table.json` 的 author 字段一致 |

## 外键安全边界（最关键）

SQL 基线中的演示行并非都能删除。以 `system_users` 为例，id=103/104 等账号被以下行引用：

- `system_dept.leader_user_id`
- `system_user_role.user_id`
- `system_notify_message.user_id`
- `system_tenant.contact_user_id`

直接删行会让初始化后的库出现孤儿引用。正确做法是**就地中和**：保留行与主键，只把 username/nickname/email 改成中性的 `demo-user`/`演示账号`/`demo-user@example.com`。只有确认无引用的推广菜单行与 OAuth 演示客户端行才删除，并同时删除其 `system_role_menu` 关联行。

## 清理后的验证

1. 全量 grep 关键词在"合法保留项之外"为 0：`yudao`、`iocoder.cn`、`zsxq`、`zhijiantianya`、`YunaiV`、`javayuanma`、`cn/iocoder`、`cn.iocoder`、`xingyu4j`、`yuanma`、`芋艿`、`芋道`。合法保留项除下文 B 类外，还包括文档类文件（`README.md`、`AGENTS.md`、`docs/**`、`.claude/**`）——它们引用这些词是为说明"要清理什么"，不是展示残留；扫描脚本已排除这些路径。
2. `mvn -DskipTests compile` 通过。
3. 若涉及 codegen：`CodegenEngine*Test` 全绿。
4. 若涉及配置：重新出包并核对 jar 内 yaml。
5. 改动先提交留痕（sign-off），再进入下一步。
