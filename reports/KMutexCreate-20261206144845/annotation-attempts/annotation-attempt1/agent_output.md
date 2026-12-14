# KMutexCreate 原名重新生成

当前非 SMP 配置下，`KMutexCreate` 直接转发固定 `done.MutexCreate` 入口的结果。其规格复用 `lib/mutex/KMutexCreate.v` 的 `abs_mutex_create`，`safeExec` 和 `OutsideCritical` 贯穿调用，无本函数自有资源、状态谓词或循环。现有 `KMutexCreate_lib.v` 保留共享模型导入。调用目标的契约和函数行为保持冻结。

原名覆盖通过 handoff 的 symexec 发布。前置库检查、符号执行和后置库检查均返回 0 且状态为 passed。QCP 将两条返回义务和一条调用义务分类为 auto，manual 只含导入。本轮为首次尝试，无历史 failed VC 比较。callee 的证明状态由独立 run 跟踪。
