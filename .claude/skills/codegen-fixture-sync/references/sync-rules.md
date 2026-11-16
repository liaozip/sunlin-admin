# 同步规则速查（权威在 docs/guide/codegen.md）

## 链路

```
codegen/**/*.vm  ──(CodegenEngine 绑定变量)──>  Map<filePath, content>
                                                    │
                                          assertResult() 断言
                                                    │
codegen/<场景>/assert.json + contentPath 文件  <────┘
```

## 必须同步的四种改动

| 改动位置 | 基线要改什么 |
| --- | --- |
| `.vm` 模板示例值/注释 | 对应 contentPath 文件内容 |
| `CodegenEngine.java` 路径拼接（如 `yudao-module-` → `sunlin-module-`） | `assert.json` 的 filePath + 内容里的路径字符串 |
| `codegen/table/*.json` 的 `author` | 所有基线文件的 `@author` 行 |
| 示例域名 | 模板与基线统一 `example.com`（不带 www） |

## 三个陷阱

1. 无后缀基线文件（`h2`、`ErrorCodeConstants_手动操作`、`InfraStudentMapper`）按扩展名过滤会漏。
2. `git ls-files` 对中文文件名转义加引号，不能当真实路径用；用 `Path.rglob`。
3. 二次替换会把同一域名映射成 `example.com` 和 `www.example.com` 两个值，导致断言失败。

## 完整流程

1. `check.sh` 查看不一致项。
2. 按目录遍历同步基线（含无后缀、assert.json、author、域名）。
3. `test.sh` 跑测试，全绿。
4. 提交留痕（sign-off）。
