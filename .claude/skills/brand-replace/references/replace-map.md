# 替换映射速查（权威在 docs/guide/brand-mapping.md）

## apply 方向

| 上游 | 本仓 | 作用域 |
| --- | --- | --- |
| `cn.iocoder.yudao` | `com.sunlin.dit` | pkg |
| `cn.iocoder.boot` | `com.sunlin.dit` | pkg |
| `<artifactId>yudao-*` | `<artifactId>sunlin-*` | pkg |
| `<module>yudao-*` | `<module>sunlin-*` | pkg |
| `<groupId>yudao</groupId>` | `<groupId>sunlin</groupId>` | pkg |
| `2026.10-jdk25-SNAPSHOT` | `1.0.0-SNAPSHOT` | pkg |
| `yudao.*` / `yudao:` | `sunlin.*` / `sunlin:` | cfg |

## revert 方向

上述映射全部反向。revert 只在跟版临时分支使用，禁止提交到 main。

## 不替换（硬边界）

- DB 表前缀：`system_` / `infra_` / `bpm_`
- Token Header
- `@author 芋道源码`（MIT 署名）
- MIT 协议文本、README/governance 出处引用
- 中文文案（人工处理）

## 执行顺序建议

1. `dryrun.sh <scope>` 预览命中范围。
2. `apply.sh <scope>` 执行（revert 需额外参数且仅临时分支）。
3. `verify.sh` 全量复核。
4. 若涉及 codegen 模板 → 转 `codegen-fixture-sync`。
5. 编译验证 + 提交留痕。
