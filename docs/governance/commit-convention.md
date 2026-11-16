# 提交信息规范与签名规则

> 适用底座版本：自 v1.0.0 起
> 对照上游：无（上游为自由格式提交信息）
> 本地差异：我方强制 Conventional Commits + sign-off
> 最后校验日期：2026-11-16
> 责任人：liaozip

## 1. 提交信息格式

```
<type>(<scope>): <subject>
```

type 取值（七类）：

| type | 用途 |
|---|---|
| feat | 自有新功能 |
| fix | 缺陷修复 |
| refactor | 重构（不改行为） |
| docs | 文档（含治理文档） |
| chore | 构建/脚本/依赖调整 |
| test | 测试 |
| upstream | 上游 merge 专用（见下） |

scope 用模块短名：`system`、`infra`、`bpm`、`framework`、`server`、`governance`、`deps` 等。

## 2. 上游合入专用格式

每次跟版 merge 的 merge commit 必须是：

```
upstream: merge v2026.11(jdk25) from gitee [baseline/1.0.0..v2026.11(jdk25)]
```

要素：上游 tag 原名 + 来源通道（gitee/github）+ 合入的 commit 区间。禁止在上游 merge commit 中夹带我方改动。

## 3. 签名规则

1. **所有提交必须带 sign-off**（DCO）：`git commit -s`。
2. GPG/SSH 提交签名：可选，启用后写入本节并更新 CI 校验。【待定：需用户决定是否申请 GPG key】
3. 提交身份统一：`liaozip <liaozip@users.noreply.github.com>`。仓库级配置命令（推荐执行一次，避免每次 `-c`）：

```bash
git config user.name  'liaozip'
git config user.email 'liaozip@users.noreply.github.com'
```
