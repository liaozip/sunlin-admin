# 品牌替换原理与映射

## 为什么用双向桥接脚本

上游每月发版。若每次 merge 后手工把上游命名改成本仓命名，冲突多、易漏。本仓的策略是**把品牌替换做成可逆的幂等变换**：

1. 在临时分支执行 `revert`：本仓命名 → 上游命名，使工作树与上游一致。
2. merge 上游 tag（此时冲突最小，因为没有品牌差异）。
3. 执行 `apply`：上游命名 → 本仓命名，恢复我方品牌。
4. 最小验证通过后合回 main。

核心实现 `scripts/brand_core.py`，提供 `apply`/`revert` 两个方向与 `pkg`/`cfg`/`all` 三种作用域。

## 映射表（apply 方向）

| 类别 | 上游 | 本仓 |
| --- | --- | --- |
| 包名 | `cn.iocoder.yudao`、`cn.iocoder.boot` | `com.sunlin.dit` |
| Maven artifactId | `yudao-*` | `sunlin-*` |
| Maven groupId | `yudao` | `sunlin` |
| 配置前缀 | `yudao.*`、`yudao:` | `sunlin.*`、`sunlin:` |
| revision | `2026.10-jdk25-SNAPSHOT` | `1.0.0-SNAPSHOT` |
| 应用名 | `yudao-server` | `sunlin-server` |
| 界面标题/版权 | 上游品牌 | 燊霖数智 · SunLin-DIT |
| 前端工程 | `yudao-ui-admin-vue3` | `sunlin-admin-ui` |
| 镜像 | 上游镜像名 | `sunlin-admin` |

## 不替换清单（硬边界）

- DB 表前缀：`system_`、`infra_`、`bpm_` 等——改了会导致 SQL 基线全部失效。
- Token Header 名称——前端契约联动，单方面改会打断登录。
- `@author 芋道源码`——MIT 上游署名，属合法保留；改署名会破坏许可合规。
- MIT 协议文本、README 与 `docs/governance/` 中对上游出处的引用。
- 文案类（中文宣传语、界面标题）：不在脚本自动范围，merge 冲突时人工处理。

## 已知踩坑（脚本为何这样写）

1. **目录迁移层级**：`cn/iocoder/yudao` 位于 `src/main/java` 下三级，迁移基准目录是 `root.parents[2]`；早期误用 `root.parent` 导致 `cn/iocoder/com/sunlin/dit` 错误布局。
2. **SPI 文件名含点**：`META-INF/services/com.xxx.Interface` 的 `Path.suffix` 会被误判为非文本文件，脚本对 `services` 目录一律纳入。
3. **复合词类名**：`YudaoXxx` 不能用 `\bYudao\b` 词边界替换（后面跟大写字母时 `\b` 不成立），需用前缀匹配。
4. **无后缀文件**：codegen 断言基线的 `ErrorCodeConstants_手动操作`、`h2`、`assert.json`（有后缀）混排；批量替换必须按目录全量遍历，不能只按扩展名过滤。
5. **示例域名二次替换**：同一批文件被两个脚本先后替换时，若一处映射为 `example.com`、另一处映射为 `www.example.com`，会破坏 codegen 模板与断言基线的一致性（见 `codegen.md`）。

## 与残留清理的边界

品牌替换处理的是**标识符**（包名、配置键、Maven 坐标）；推广外链、演示账号、宣传文档属于 `cleanup.md` 的范畴。两者都做完后，全量 grep 应达到：`cn.iocoder`/`yudao`/`iocoder.cn`/`zsxq` 在合法保留项之外为 0。
