# 仓库初始化操作清单（阶段 1）

> 适用底座版本：sunlin v1.0.0（baseline/1.0.0）
> 对照上游：ruoyi-vue-pro `v2026.10(jdk25)`（commit `67be917c`）
> 本地差异：无（初始化阶段，main 与上游 tag 完全一致）
> 最后校验日期：2026-11-16
> 责任人：liaozip

本文记录 SunLin-Admin 仓库从零到基线冻结的全部实际执行步骤，可完整复现。

## 1. 环境前提（本机实测）

| 项 | 值 | 说明 |
|---|---|---|
| OS | Ubuntu Linux（liaozip-DEV） | |
| git | 2.53.0 | 全局无 user.name/email，提交身份用仓库级配置或 `-c` 参数 |
| Maven | 3.9.12 | |
| JDK | 系统 17.0.21 + `~/jdks/jdk25`（Temurin 25.0.5_8） | 编译 sunlin 仓库必须用 JDK 25：`JAVA_HOME=~/jdks/jdk25 mvn ...` |

## 2. 网络通道结论（实测，复现时按此选路）

1. 本机 HTTPS 直连 `github.com` 不通（`Error in the HTTP2 framing layer` / `GnuTLS recv error -110`），但 `api.github.com`、`mirrors.tuna.tsinghua.edu.cn` 直连通。
2. SSH 通道（`git@github.com`，密钥已认证 liaozip）可用但慢（~10KB/s），不适合大仓库 clone。
3. **首选通道：Gitee 官方镜像直连**（`https://gitee.com/zhijiantianya/ruoyi-vue-pro.git`），全量 clone 数分钟。
4. 备用通道：Windows 代理 `http://10.126.126.1:7890`（需在代理软件开启 Allow LAN；实测对大文件长连接有断流风险 `unexpected disconnect while reading sideband packet`，仅作元数据类小流量使用）。
5. 环境变量方式注入代理（不改任何 git 配置）：`HTTPS_PROXY=http://10.126.126.1:7890 git ...`

## 3. 初始化步骤（实际执行命令）

```bash
# 1. 全量 clone（Gitee 直连，完整历史）
git clone https://gitee.com/zhijiantianya/ruoyi-vue-pro.git /home/liaozip/development/SunLin-Admin

# 2. 镜像一致性校验：Gitee 与 GitHub 的 tag 解引用 commit 必须一致
git ls-remote --tags https://gitee.com/zhijiantianya/ruoyi-vue-pro.git | grep '2026.10(jdk25)'
# 实测：67be917c2f4ffbcebc0ceb3bffa336accc65cba1，与 GitHub 一致 → 镜像可信

# 3. 建立 main 主线，锚定上游 tag commit（不是分支 HEAD）
git checkout -b main 67be917c2f4ffbcebc0ceb3bffa336accc65cba1

# 4. 打我方基线 tag
git -c user.name='liaozip' -c user.email='liaozip@users.noreply.github.com' \
  tag -a baseline/1.0.0 67be917c -m '基线冻结：上游 ruoyi-vue-pro v2026.10(jdk25)'

# 5. 双 upstream remote（Gitee 为日常跟版通道，GitHub 为官方校验源）
git remote rename origin upstream-gitee
git remote add upstream-github https://github.com/YunaiV/ruoyi-vue-pro.git

# 6. 删除本地无用 master 分支（JDK8 线，仅通过 upstream-gitee/master 引用即可）
git branch -D master

# 7. origin（公司私有仓）待创建后添加：
# git remote add origin git@github.com:liaozip/sunlin-admin.git
```

## 4. 分支模型

| 分支/引用 | 指向 | 用途 |
|---|---|---|
| `main` | `baseline/1.0.0`（=上游 `v2026.10(jdk25)`） | 自有演进主线，一切自有提交落此分支 |
| `baseline/1.0.0`（tag） | `67be917c` | 基线冻结锚点，永不移动 |
| `upstream-gitee/*` | Gitee 远程跟踪引用 | 日常 fetch 跟版 |
| `upstream-github/*` | GitHub 远程跟踪引用 | tag SHA 校验与 Gitee 故障兜底 |
| `upstream/follow-<tag>`（临时分支） | 每次跟版时从 main 新建 | 上游 merge 在此分支进行，验证通过后 `--no-ff` 合入 main |

### 4.1 远程仓库拓扑与双推规范（2026-11-16 增补，用户决策）

| remote | 仓库 | 角色 |
|---|---|---|
| `origin` | `git@github.com:liaozip/sunlin-admin.git`（私有） | 主仓：CI（GitHub Actions）、PR 流程、发布物源头 |
| `origin-gitee` | `git@gitee.com:liaozip/sunlin-admin.git`（私有） | 镜像仓：国内加速与容灾备份，**只同步不开发** |
| `upstream-gitee` / `upstream-github` | ruoyi-vue-pro 官方仓库 | 上游只读源，**永不 push** |

规则：

1. `main` 与正式 tag 的一切推送必须经 `scripts/git-push-all.sh` 双推；GitHub 成功而 Gitee 失败视为整体失败，修复后重推。
2. Gitee 镜像仓禁止直接开发：不得在其上产生本地提交、不得在 Gitee 开分支/合 PR。
3. 基线冻结时一次性推送全量 tags 作为对照锚点（已执行）；此后日常推送仅携带我方 annotated tag（脚本用 `--follow-tags`），上游新 tags 通过双 remote fetch 自然获得，不手工推送。
4. Gitee 通道凭证：SSH key 与 GitHub 共用（`~/.ssh/id_ed25519.pub`，备注 bill-ocr-dev）；推送报 `Permission denied` 时先跑 `ssh -T git@gitee.com` 自检。

## 5. 上游活跃度基线（实测 2026-11-16，佐证基线分支选择）

| 分支 | 90 天提交数 | 最新提交 |
|---|---|---|
| master (jdk8/11) | 383 | 2026-11-06 |
| master-jdk17 | 351 | 2026-11-16 |
| **master-jdk25** | **387（三线最高）** | 2026-11-06 |

## 6. 已知坑与规避（本次实际踩过）

1. **后台 clone 进程残留**：转入后台执行的 clone 若中途管理不当，其重试循环会持续重建目标目录，导致后续 clone 报"目标路径已存在"。规避：clone 一律前台执行或确认进程清理（`pkill -9 -f <特征串>` + `ps aux | grep git clone` 归零）。
2. **git clone 默认检出 master**：clone 后须显式切到目标分支；本仓库治理以 `main` 为唯一本地主线。
3. **代理 CONNECT 中断**：经 Windows 代理 clone 大仓库会中途断流，长传输优先 Gitee 直连。
