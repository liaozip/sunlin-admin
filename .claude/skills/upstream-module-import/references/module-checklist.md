# 引入模块核对清单

引入后逐项核对，全部满足才算完成（细节见 `docs/guide/module-layout.md`）：

- [ ] 临时分支操作，未污染 main
- [ ] 根 pom `<modules>` 已加入 `sunlin-module-<module>`
- [ ] `bash scripts/brand-apply.sh pkg` 已执行，包名统一为 `com.sunlin.dit`
- [ ] 配置前缀已按 `cfg` 作用域处理（如模块自带 yaml）
- [ ] DB 表前缀未改（`system_`/`infra_`/`bpm_` 等）
- [ ] Token Header 未改
- [ ] `@author 芋道源码` 署名保留
- [ ] 演示代码（`demo` 包、`Demo*` 类）已评估是否清理
- [ ] 推广外链/演示账号已按 `cleanup.md` 处理或确认无
- [ ] `mvn -DskipTests compile` 通过
- [ ] 需要时 out-package 并核对 jar 内模块（增量构建坑见 `workflows.md`）
- [ ] 登录冒烟 `SunLin/SunLin@888` 通过
- [ ] 改动已提交留痕（sign-off）
