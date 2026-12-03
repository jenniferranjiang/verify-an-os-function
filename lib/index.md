# CRTOS 共享验证库

共享库使用 `CRTOS_Verify.lib` 逻辑根，各文件按模块归档，根 `lib/`
不放 `.v` 文件。根 `_CoqProject` 管理构建清单。

| 目录 | 内容 |
| --- | --- |
| `task/` | TaskState、TaskInv、任务状态、描述符、栈、唤醒与 exstatus |
| `assign/` | 调度状态、不变量、ready vector、bitmap 与任务调度 |
| `delay/` | 延时状态、不变量、设置与取消延时 |
| `tick/` | tick 不变量与顺序 |
| `event/`、`mutex/`、`semaphore/` | 各同步对象的状态、不变量、操作及创建/删除规格 |
| `dataqueue/` | 队列状态、DataqueueInv 资源表示及Init/初始化回滚/Peak/Pop/Push抽象程序 |
| `isr/` | ISR 状态与管理不变量 |
| `pendlist/` | 共享等待链挂起及优先级插入语义 |
| `id/`、`list/` | ID manager 和通用链表规格 |
| `common/` | 全局组合状态、全局不变量、临界区协议、配置、布局及通用基础库 |

示例：`Require Import CRTOS_Verify.lib.task.TaskState.`。
当前统一使用恢复的完整任务模型，`common/CrtosGlobState.v` 组合各模块状态，
`common/CrtosInv.v` 组合它们的空间不变量；不再保留平铺与模块化的同名副本。
`ObjectWaitNode.v` 保留独立的纯地址辅助定义，不拥有 task descriptor。

QCP基础库按工程配置直接引用，全局库由根 `_CoqProject` 管理。Dataqueue的模块状态直接接入 `CrtosGlobState` 与 `CrtosInv`，已有模块空间定义使用同一全局Assertion；共享更新保持未触达的dataqueue分量。

Dataqueue设计、已批准源码副本修复及当前限制见 [设计说明](../.docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md) 和 [整合检查](../.docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/integration-review.md)。设计和类型检查不等于C实现证明，原有证明的适用状态以当前依赖检查结果为准。

Pop/Push 本轮仅设计与审阅的输入及完整调用闭包见 [Pop/Push设计说明](../.docs/Report/dataqueue/2026-11-18-PopDataqueue-PushDataqueue/design.md)。Semaphore Obtain/Abandon 描述计数、挂起、超时及唤醒路径；设计审阅不等于这些实现已证。

2026-11-21：Dataqueue 的 `dq_slots` 改为 `list DataqueueElem`，只记录 FIFO 有效元素；环绕分段及空闲内存留在 `dataqueue_buffer` 中。当前定义与旧证明适用状态见 [FIFO 表示修改](../.docs/Report/dataqueue/2026-11-21-FifoRepresentation/design.md)及[审阅记录](../.docs/Report/dataqueue/2026-11-21-FifoRepresentation/review.md)。

2026-11-23：Dataqueue 的资源与模块不变量统一归档到 `dataqueue/DataqueueInv.v`，由 `common/CrtosInv.v` 导入。当前两段 buffer 表示及检查边界见[连续段表示说明](../.docs/Report/dataqueue/2026-11-23-SegmentRepresentation/design.md)。

2026-12-02：Mutex 对齐 crtoslatest `531ac18e2`，补充任务退出时批量释放的
`mutex/KMutexReleaseAllByHolder.v` 与通用 `pendlist/LinklistResume.v`；任务 pending
元数据和验证布局同步更新。设计及审阅状态见
[Mutex 最新源码设计](../.docs/Report/mutex/2026-12-02-Latest-ReleaseAll/2026-12-02-01-design.md)。
