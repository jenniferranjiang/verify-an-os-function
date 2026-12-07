# Semaphore 迁移验证报告

截至 2026-12-07，四个目标函数均已通过 QCP 终检，合计 82 条顶层手工 VC。结论以各自使用的被调契约与工程信任假设为前提。

验证工程基线为 `4fc346f9`，原始 CRTOS 为 `531ac18e2`。使用 QCP 2.2.0、Rocq 8.20.1 和工程既有的非 SMP、32 位小端配置。切片的可执行 C 与所有 `With/Require/Ensure` 注解已和基线核对。手工证明从旧脚本复用适用部分，每条义务用当前生成的 VC 重新检查。

| 函数 | Controller run | 顶层手工 VC | 状态 |
| --- | --- | ---: | --- |
| `_SemaphoreCreate` | `SemaphoreCreate-20261206213044` | 15 | `final-check` 通过 |
| `_SemaphoreObtain` | `SemaphoreObtainRuntime-20261206213044` | 44 | `final-check` 通过 |
| `_SemaphoreDelete` | `SemaphoreDelete-20261206213044` | 23 | `final-check` 通过 |
| `KSemaphoreDelete`（OC） | `KSemaphoreDelete-20261206234152` | 0 | `final-check` 通过 |

`_SemaphoreCreate` 在管理器和对象链表的拆出与归还之间保留 `dataqueue_inv`。发布新信号量只扩展原有序列，辅助引理 `dataqueue_inv_publish__publish` 保证原队列仍能找到两个引用 ID。返回证明从 Lock 的当前运行任务保证建立原子步骤。数值范围义务使用完整蕴含，从 `UShort` 空间资源取得上下界。证明按原有 `SemaphoreCreate` 文件名写回。Controller 的冻结比较包含正文使用的 Rocq 外部声明和旧辅助引理的证明脚本。复核公开契约和语义库定义后，在同一 annotation attempt 更新了这些内部项的比较基线。[创建切片](../../../../annotated_C/src/kernel/semaphore/_SemaphoreCreateOC.c)

`_SemaphoreObtain` 使用 `os_inv_delay_window` 从当前不变量提取时间窗口。挂起证明从当前运行任务和 `semaphore_obtain_entry` 取得真正阻塞路径的非服务任务条件。后续资源恢复、内存分配失败、超时、立即获取及调度后状态读取分别按当前抽象动作重证。旧脚本主要提供 ID 管理器拆分、字段与任务资源恢复、tick 范围和续接证明。正式证明已按既有 `SemaphoreObtainRuntime` 文件名覆盖。[获取切片](../../../../annotated_C/src/kernel/semaphore/_SemaphoreObtain.c)

`_SemaphoreDelete` 在有效 ID 分支用 `assertS` 检查当前 Lock 观察中的 `semaphore_delete_unreferenced`。等待链清空会保留队列映射和相关信号量 ID，证明将该事实传递到注销点，用于恢复 `dataqueue_inv`。`KSemaphoreDelete` 的 OC 转发与被调用路径引用同一个抽象操作，当前 QCP 生成的转发义务均走自动路线。[删除规格变更](2026-12-06-01-delete-contract-change.md)

验收沿用工程 trust base 的临界区、分配/释放和 CONTAINER_OF 契约，以及既有调度模型和 ABI 假设。ID 管理、链表和相关任务调用采用 caller-local 的既有契约，本轮结果只覆盖表中列出的函数体，对这些被调契约成立。用户允许 QCP 原生生成的 `proof_auto` 保留 `Admitted`，自动证明保持生成器原样并由终检检查一致性。[工程信任范围](../../../../.agents/trustbase.md)

## 分组证明用时

| 函数 | Controller 累计分组工时 | 分组工具调用累计 | 首次领取至最后交付的跨度 |
| --- | ---: | ---: | ---: |
| `_SemaphoreCreate` | 35.87 分钟 | 19.76 分钟 | 35.28 分钟 |
| `_SemaphoreObtain` | 67.54 分钟 | 27.77 分钟 | 43.96 分钟 |

分组工时包含证明编辑、检查和重试，其中创建包含两轮。工具调用按 `call_id` 去重，含编译和构建锁等待，已经包含在相应分组工时内。跨度包含中间的分组排队、验收和过渡。注解、VC 生成、主流程合并、写回和独立终检未计入累计分组工时。工具没有单独采集人工推导时间。

## 有效 Rocq 行数

基线为 `4fc346f9`，统计去除注释和空行后的逐行差异。

| 文件 | 新增 | 删除 | 净变化 |
| --- | ---: | ---: | ---: |
| `VC/semaphore/SemaphoreCreate_lib.v` | 35 | 6 | +29 |
| `VC/semaphore/SemaphoreObtainRuntime_lib.v` | 3 | 0 | +3 |
| `VC/semaphore/SemaphoreCreate_proof_manual.v` | 83 | 202 | −119 |
| `VC/semaphore/SemaphoreObtainRuntime_proof_manual.v` | 1300 | 593 | +707 |

辅助库合计新增 38 行、删除 6 行。Obtain 的 3 行是 controller 留下并编译的初始化文件，只含导入和 scope，证明未引用该文件。手工证明合计新增 1383 行、删除 795 行。未修改全局 `lib/` 和 strategy soundness 文件。生成的 goal、auto 和 goal_check 不计入上表。

## 整体检查

表中四个 run 的 controller 状态均为 `done`。独立符号执行重放、Rocq 完整编译和 `final-check` 通过。四套正式证明沿用根 `Makefile` 和 `_CoqProject` 的原有登记。用根 `Makefile` 重新编译这四个 `goal_check.vo` 目标均已通过，包含经共享删除库传递依赖重新编译的 `SemaphoreObtainRuntime`。手工证明及辅助库无新增公理、`Parameter` 或 `Admitted`。`KSemaphoreObtainRuntime` 对应外层 `KSemaphoreObtain`。2026-11-19 的终检按当时口径接纳生成文件，manual 只有导入，三条自动义务均是 `Admitted`。`KSemaphoreCreateIC` 和 `KSemaphoreDeleteIC` 的历史包装函数也各有三条此类义务。这三个包装切片与生成文件已归档，历史终检记录可追溯。下游 dataqueue 证明的验收状态需按各自版本判断。

| 函数 | C 切片 SHA-256 前 8 位 | 抽象规格库 SHA-256 前 8 位 | 手工证明 SHA-256 前 8 位 |
| --- | --- | --- | --- |
| `_SemaphoreCreate` | `83a0a848` | `e3b1592f` | `2a9890ac` |
| `_SemaphoreObtain` | `b1c3f73b` | `a5d59a32` | `fe6b1cc2` |
| `_SemaphoreDelete` | `9bd86cc4` | `af9ff1fa` | `6c686185` |
| `KSemaphoreDelete`（OC） | `957992b7` | `af9ff1fa` | `d6d02f37` |

## 删除续作记录

`_SemaphoreDelete` 的六个分组累计 26.96 分钟，其中工具调用累计 15.94 分钟，首次领取至最后交付相隔 18.52 分钟。等待规格批准的暂停发生在注解阶段，未计入。OC 转发函数没有手工 VC。创建与获取的前次分组工时采用同一统计口径，四项手工证明分组合计 130.37 分钟。

删除本体沿用 semaphore `LinklistResumeAll` 的 `semaphore_waiters` 契约。终检时，调用处的契约与当时的 semaphore 切片一致。该函数体的旧证明仍依赖过去的全局模型，已随本次 dataqueue 验证范围清理归档。当前删除结论依赖调用处保留的这份契约。

| 本次续作的有效 Rocq 行数 | 新增 | 删除 | 净变化 |
| --- | ---: | ---: | ---: |
| `lib/semaphore/KSemaphoreDelete.v` | 23 | 6 | +17 |
| `VC/semaphore/SemaphoreDelete_lib.v` | 89 | 51 | +38 |
| `VC/semaphore/SemaphoreDelete_proof_manual.v` | 173 | 645 | −472 |
| `VC/semaphore/KSemaphoreDelete_proof_manual.v` | 3 | 40 | −37 |

本次续作的库与辅助库新增 112 行、删除 57 行，手工证明文件新增 176 行、删除 685 行，strategy soundness 证明无变更。终检使用工作区基线 `4fc346f9` 上表所列的实际文件内容。
