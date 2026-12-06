# GetKTaskDescriptor 实现验证

`GetKTaskDescriptor220-20261206133730` 已到 `done`。两组共 6 个顶层 manual VC 经分组验收、整份 `goal_check` 编译、写回与独立重放终检。采用项目约定的 QCP 自动文件验收口径，其中 10 个原生 `Admitted` 随生成文件保留。

范围为 CRTOS 非 SMP、32 位小端切片 `annotated_C/src/kernel/task/GetKTaskDescriptor.c`（SHA256 `7246cb705ef9`），对应原源码 `531ac18e2` 的 getter。模型 `lib/task/GetKTaskDescriptor.v` 为 `170e32f85202`，正式 manual `VC/task/GetKTaskDescriptor220_proof_manual.v` 为 `a13f69051a95`。保留函数自身加锁，依赖既有 Lock 和 Unlock 契约。证明对应临界区内的读操作，不建立调度器实现性质。

原名任务 `GetKTaskDescriptor-20261206151008` 已重新生成、复用两组证明并独立通过 `final-check`，状态为 `done`。正式构建登记 `VC/task/GetKTaskDescriptor_*`，包含 96 行有效 manual Rocq 代码。原名任务的 case lib 策略为 absent，无专用库定义。旧后缀文件已移出 `VC/task`，原验证记录仍可查阅。
