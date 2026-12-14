# `_SemaphoreDelete` OC 规格修订和注解结果

冻结输入为 `4fc346f9`。当前外部 spec 通过 `safeExec(LastSeen(before), abs_semaphore_delete(sg, id), X)` 约束效果。越界 ID 直接返回，命中则清空等待链、注销并退役唯一命中的信号量，解锁后释放内存，原等待链非空时调度。正常查找未命中的路径保持抽象状态。

`os_inv` 现在要求 `dataqueue_inv (os_semaphores st) (os_dataqueues st)`。该谓词要求每个已发布队列的 `sem_blank` 和 `sem_data` 都有对应的现存信号量。删除只改变 semaphore 列表并保留 `os_dataqueues`。旧 `delete_global_frame` 还保留当前模型已移除的 `msgqueue_inv`，也没有对应的 dataqueue 资源。补齐资源 frame 后，退役归还 `os_inv` 仍缺必要的生命周期条件。

取一个已发布空队列，`base` 非零，容量为 2，`front = rear = 0`，`sem_blank = 7`，`sem_data = 8`。信号量列表中 ID 7 和 8 分别存在，地址非零且各异，两个信号量均无等待者。这样满足 `dataqueue_ready` 和 `dataqueue_semaphores`。当前运行任务可以是另外一个已发布的 RUNNING 任务。删除合法 ID 7 时，空等待链的 resume 效果为恒等，接着 `semaphore_unpublish` 摘掉唯一 ID 7。`replace_semaphores` 保留同一已发布队列，`dataqueue_semaphores` 中 ID 7 的存在条件随即为假。其余不变量条件不排斥此队列与信号量对应关系。

`OutsideCritical` 只给出全局静态配置和临界区 token，`Crtos_RTrans` 为 `True`。现有 `abs_semaphore_delete_locked` 的 `err` 恒假，调度模型也没有错误路径，所以取 `X := fun _ _ => True` 时，旧 `safeExec` 不排除上述加锁观察。`KSemaphoreDeleteOC` 只是直接转发同一 OC spec。现有 `KSemaphoreDeleteIC` / `_SemaphoreDeleteIC` 明确要求 `semaphore_delete_unreferenced`，`DeInitDataqueue` 已使用该 IC 契约。

建议将以下条件加入 `abs_semaphore_delete` 的合法 ID 分支、第一次 `task_atomic_cmd` 之前，限定加锁时命中对象没有已发布 dataqueue 引用。非法 ID、合法但未命中以及允许的删除效果均保持当前行为。要求空等待链会缩小现有删除功能，因此复用 `semaphore_delete_unreferenced`。

```coq
Definition semaphore_delete_entry (sg : StableGlobalState) (id : Z)
    (states : VarGlobalState -> Prop) : Prop :=
  forall st, states st -> current_task_running st ->
    os_inv sg st |-- “ semaphore_delete_unreferenced id st ”.
```

该修订改变共享抽象程序语义，影响 `_SemaphoreDelete` 与 `KSemaphoreDelete` 的 OC 契约。须先由用户确认并由 main 处理冻结规格的流程。获批后可沿用 `semaphore_resume_all_dataqueue_id_frame` 将入口条件传到 drain 后的状态，并调整 case lib 在 ID 移除时归还 dataqueue framing。现有可信 Lock 契约无需修改。

用户随后批准以上修订。主编排恢复并解冻原 attempt，在 `lib/semaphore/KSemaphoreDelete.v` 的合法 ID 分支实施 `assertS (semaphore_delete_entry sg id)`，同时提供 `semaphore_resume_all_preserves_unreferenced`。`_SemaphoreDeleteOC.c` 在 Lock 后用 `which implies` 提取该条件，在待删除对象摘除前保留 drain 后的条件和有效 ID 范围。取 ID manager 视图时显式导出全局 manager 非空，`NULL_PTR` 用 Coq 事实与 C 零比较对齐。在合法 ID 范围，现版 QCP 已把调用的 `uint16` 转换简化到 `id`，调用后的 manager 视图采用相同表示。

`SemaphoreDelete_lib.v` 的 `delete_global_frame` 组合当前 `os_inv` 的 dataqueue 资源，保留未受删除影响的已发布队列 ID 引用。旧退役、查询和资源拆分引理继续复用，按当前 `task_atomic_cmd`、`IF`、字对象互斥与地址合法性接口调整。`delete_unreferenced_at_lock` 提供 Lock 后新断言的推导，`retire_empty_semaphore_memory__retirement_commit` 接收 drain 后的引用保护条件。原始 C 代码和可信契约均未改动。

`formal-case-lib-design`、`symexec` 和 `formal-case-lib` 均通过。生成文件沿用 `SemaphoreDelete` 原名，本轮生成 23 条手工顶层 VC，共 41 个证明脚本入口（含拆分目标）。旧证明可从本次 annotation before history 复用。首次 attempt 无 failed-VC comparison，后续手工证明仍需 controller 验收。
