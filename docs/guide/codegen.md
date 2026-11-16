# 代码生成：模板→变量→产物→断言

## 链路

```
src/main/resources/codegen/**/*.vm   Velocity 模板（含 ${...} 变量占位）
        ↓ CodegenEngine 绑定变量（table.author / basePackage / moduleName / sceneEnum.basePackage ...）
生成的 filePath + content（Map<String,String>）
        ↓ 测试中的 assertResult()
src/test/resources/codegen/<场景>/assert.json  +  同名 contentPath 文件（断言基线）
```

模板里的每个字面量都会原样进入生成结果。因此**改模板的任何示例值、注释、路径前缀，都必须同步改断言基线**，否则 `CodegenEngine*Test` 会报内容不匹配。

## 断言机制

`CodegenEngineAbstractTest.assertResult()` 做两件事：

1. 比较 `assert.json` 里的 `filePath` 集合与生成结果的 key 集合。
2. 逐个 `contentPath` 读取基线文件内容，与生成内容做规范化换行后的 `assertEquals`。

基线目录有 42 个场景（vue2/vue3/vben5/uniapp × tree/one/master 等），共约 896 个跟踪文件。测试类 `CodegenEngine*Test` 覆盖全部场景。

## 三个同步陷阱（本仓真实踩过）

1. **无扩展名文件**：`ErrorCodeConstants_手动操作`、`h2`、`InfraStudentMapper` 等基线文件没有扩展名。按 `.json`/`.java`/`.xml` 过滤会漏掉它们，导致模板改了、基线没改。必须按目录遍历所有文件。
2. **git 引用中文路径**：`git ls-files` 输出会把中文文件名转义并加引号，直接当路径读会 `FileNotFoundError`。基线同步脚本用文件系统遍历（`Path.rglob`），不用 `git ls-files`。
3. **示例域名二次替换**：不同批次脚本先后把 `iocoder.cn` 映射成 `example.com` 和 `www.example.com`，模板与基线各拿到一个值，断言失败。约定：codegen 目录内示例域名统一用 `example.com`（不带 www）。

## author 字段的来源

生成代码的 `@author` 来自 `codegen/table/*.json` 的 `author` 字段，不是模板字面量。该字段曾从上游 `芋道源码` 改为 `燊霖数智`，因此所有断言基线里的 `@author` 也要同步改为 `燊霖数智`；这不是 MIT 署名（署名在真实源码的 JavaDoc 上），而是测试夹具数据，改它合规。

## 改模板的正确顺序

1. 改 `src/main/resources/codegen/**` 的模板与 `CodegenEngine.java` 的路径拼接字面量。
2. 按目录全量遍历同步 `src/test/resources/codegen/**` 的断言基线（含无后缀文件、assert.json、author、示例域名）。
3. 跑 `mvn -pl sunlin-module-infra -am -Dtest='CodegenEngine*Test' test`，全绿才算完成。
4. 断言数据需要整体重生成时，用 `-Dcodegen.regenerate=true` 开关（见 `CodegenEngineAbstractTest`），生成后仍需人工复核差异。
