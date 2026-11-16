# 跟版、引入模块与验证流程

## 远程拓扑（只读源与发布源分离）

| remote | 用途 | 是否可 push |
| --- | --- | --- |
| `upstream-gitee` | Gitee 官方镜像，日常 fetch 跟版 | 否 |
| `upstream-github` | GitHub 官方校验源 | 否 |
| `origin` | GitHub 私有主仓（CI/PR/发布） | 是，经 `git-push-all.sh` |
| `origin-gitee` | Gitee 私有镜像仓，只同步不开发 | 是，经 `git-push-all.sh` |

网络通道：本机 HTTPS 直连 github.com 主站不通（GnuTLS -110），git 操作走 SSH；api.github.com 的 HTTPS 可达。Gitee 镜像是日常 fetch 主通道。详见 `docs/governance/init-checklist.md`。

## 跟版合并 SOP（阶段 8）

1. 从 main 建临时分支（**禁止在 main 直接 merge**）。
2. `brand-revert.sh all`：把本仓命名还原为上游命名。
3. `git fetch upstream-gitee --tags`，merge 目标上游 tag。
4. 手工处理文案类冲突（revert 只覆盖标识符，不覆盖中文文案）。
5. `brand-apply.sh all`：恢复本仓命名。
6. 最小验证清单（见下）。
7. 通过后合回 main，带 sign-off 提交，走 `git-push-all.sh` 双推。

版本规则见 `docs/governance/version-map.md`：每次跟版 Y 位 +1，并登记上游 tag 与 commit；`baseline/X.Y.0` 打在与上游一致的锚点 commit，永不移动。

## 引入上游模块 SOP

1. 确认模块在"已移除清单"内；自研 `sunlin-ext-*` 不走此流程。
2. 从 main 建临时分支，确认目标目录不存在（已存在则先做差异分析，不覆盖）。
3. 从上游同版本 tag 检出该模块目录，放入本仓；根 pom `<modules>` 增加条目。
4. `brand-apply.sh pkg` 回放包名/坐标替换（配置前缀走 `cfg`）。
5. 检查模块内 `@TableName`/权限标识/配置键是否与现有体系一致。
6. 最小验证；评估演示代码与推广残留是否需要清理（`cleanup.md`）。

## 最小验证清单

1. `mvn -DskipTests compile` 通过（JDK 25）。
2. `mvn -o -DskipTests install -pl sunlin-server -am` 出包；核对 jar 内 `BOOT-INF/classes/application-local.yaml` 与内嵌模块 jar 为最新（增量构建会跳过 repackage）。
3. 启动 `sunlin-server`（profile `local`，端口 48080），登录 `SunLin/SunLin@888` 返回 code 0。
4. 如改动涉及 codegen：跑 `CodegenEngine*Test`，断言基线必须与模板同步（见 `codegen.md`）。
5. 如改动涉及配置/品牌：全量 grep 残留应为 0（合法保留项除外）。

## 提交与留痕

- Conventional Commits + sign-off；已推送提交不得 amend。
- 每阶段完成先提交留痕，再做下一阶段。
- 推送只走 `scripts/git-push-all.sh`，任一 remote 失败即整体失败，不单独补推。
- 框架源码改动先在 `docs/governance/patch-registry.md` 登记补丁号（如 P-001）。
