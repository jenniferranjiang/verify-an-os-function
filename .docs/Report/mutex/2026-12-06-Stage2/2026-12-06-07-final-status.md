# Mutex 函数最终验证报告

9 个 mutex 函数与 3 个依赖函数均按原名通过了原 QCP `final-check`。当时完成 232 条手工 VC。随后在 `KMutexCreateVerified` 补证了 `KMutexCreate` 的 3 条自动义务，累计 235 条顶层义务有手工证明。根 `Makefile` 与 `_CoqProject` 已登记这些证明文件。

统计截至 2026-12-06。只有 controller 状态为 `done` 的原名 run 计作完成。`proof_auto` 中 QCP 原生生成的 `Admitted` 按用户指定口径允许保留。下表的 group-work 是 owner 在分组证明阶段记录的累计工作时间，包含证明脚本编辑和 Coq 检查，也可能包含日志未单独拆出的依赖编译时间。因此它不是精确的纯人工推导时间。并行组的累计时间也不等于实际墙钟时间。

## 已通过 final-check

| 函数 | 手工 VC | 结果 |
|---|---:|---|
| `GetKTaskDescriptor` | 6 | done |
| `_MutexCreate` | 13 | done |
| `KMutexCreate` | 3 | 原 QCP 终检通过，随后补齐 3 条实际证明 |
| `_MutexDelete` | 12 | done |
| `KMutexDelete` | 7 | done |
| `_MutexAbandon` | 27 | done |
| `KMutexAbandon` | 7 | done |
| `_MutexObtain` | 63 | done |
| `KMutexObtain` | 7 | done |
| `KMutexReleaseAllByHolder` | 34 | done |
| `LinklistResumeAll` | 32 | done |
| `LinklistResume` | 24 | done |

正式生成文件使用原名，没有 `220` 后缀。以上各 run 均已通过各自 final-check。自动文件按原生生成规则验收。

## 可核对的证明阶段累计时间

| 函数 | group-work | 备注 |
|---|---:|---|
| `GetKTaskDescriptor` | 3.3 分钟 | 两组证明 |
| `_MutexCreate` | 29.3 分钟 | 四组证明 |
| `KMutexCreate` | 0 分钟 | 原 QCP 分组工时为 0，后续手工补证和检查约 52 秒 |
| `_MutexDelete` | 49.0 分钟 | 多轮分组检查与修复 |
| `KMutexDelete` | 22.9 分钟 | 三组证明 |
| `_MutexAbandon` | 120.7 分钟 | 七组证明 |
| `KMutexAbandon` | 7.1 分钟 | 三组证明 |
| `LinklistResumeAll` | 76.1 分钟 | 九组证明 |
| `LinklistResume` | 36.7 分钟 | 七组证明 |
| `_MutexObtain` | 208.6 分钟 | 14 组，已按控制日志从两组各扣除 89.16 分钟暂停时间 |
| `KMutexObtain` | 10.1 分钟 | 三组证明 |
| `KMutexReleaseAllByHolder` | 约 113.6 分钟 | 三轮原始累计 247.4 分钟，按工具日志扣除约 133.8 分钟的中断空档 |

ReleaseAll 的中断空档按每组中断前最后一次工具检查结束到恢复后第一次工具检查开始估算。`advancing_loop` 扣除 40.0 分钟，`mutex_fields` 扣除 44.6 分钟，`return_borrows` 扣除 49.3 分钟。合计按原始秒数计算。三组并行运行，因此这里从累计组工时中分别扣除各组的空档。检查之间可能还有少量手工工作，校正后的 113.6 分钟是估算值，仍包含正常编译和锁等待。

前 9 个已验收函数的原始 `group-work` 合计 345.0 分钟。对于全轮 12 个原名 run，按 `tool_calls.jsonl` 的 `call_id` 去重，组内已结束的工具调用累计 327.57 分钟，其中 `_MutexObtain` 107.15 分钟、`KMutexObtain` 2.97 分钟、ReleaseAll 59.50 分钟。该指标含失败重试、构建锁等待和依赖处理，不含主流程的合并、写回与终检，也不能和 `group-work` 相加。纯证明推导时间未独立采集，无法从现有日志精确还原。

## 本次续作结果与依据

- `_MutexObtain` 恢复后完成 `status_reads` 和 `holder_recheck`。两次读取保留各自的临界区观察，持有者复核后分别建立成功和失败的抽象执行。14 组完成验收并通过合并编译、写回及终检。Run 为 `MutexObtain-20261206145238`。
- `KMutexObtain` 完成三组证明，覆盖 ID 查询命中、未命中、负 ID 以及管理器资源的拆出和恢复。命中分支在调用 `_MutexObtain` 时保留原 `msec`。Run 为 `KMutexObtain-20261206144846`。
- `KMutexReleaseAllByHolder` 完成八组证明。每轮保留已处理前缀与未处理后缀的关系，证明空等待路径、等待者交接、字段更新及借用资源归还。Run 为 `KMutexReleaseAllByHolder-20261206180630`。

结论适用于本轮审阅的 C 切片、冻结规格和当前 32 位 CRTOS 模型，沿用 [设计审阅中的信任范围](../2026-12-06-Remaining-Runtime/2026-12-06-02-review.md)。本次共享 `LinklistResume` 的 semaphore 特化已验收。semaphore 模块其余旧证明的复查是后续工作。

## 计时边界

早期 `220` 临时 case run 是迁移过程，不作为额外函数统计。注解、VC 审阅、工具适配、最终写回及 final-check replay 不计入上表。组级详细记录保留在各自的 `reports/` 和 `verification_runs/` 目录。

## 汇总与剩余调用边界

按 12 个原名 run 的 `timing_summary.json` 汇总，原始分组累计为 989.35 分钟。按上文的暂停校正口径，累计约 677 分钟（11 小时 17 分钟），其中 9 个 mutex 函数约 561 分钟，3 个本轮验收的 callee 约 116 分钟。

`KMutexCreate` 原生成文件有三条 `Admitted`。补证时复用历史证明的资源归还方法，对当前生成的 `VC_Correct` 接口证明了失败返回、成功返回和调用资源传递，三条均以 `Qed` 结束。手工模块直接导入对应 goal，`Print Assumptions` 仅列出 SimpleC 已有的 `CNotation.eval_addr_expr`。生成文件保留原样，根构建编译了手工模块。[KMutexCreate 手工证明](../../../../VC/mutex/KMutexCreate_proof_manual.v#L15)

`KMutexCreate` 调用 `_MutexCreate`。后者已有本轮验收的 13 条顶层手工 VC，依赖下述分配、初始化、ID 和链表调用契约，并沿用 QCP 原生自动文件的验收规则。[调用切片](../../../../annotated_C/src/kernel/mutex/KMutexCreate.c#L42)

- `CalculateTickFromTimeMs` 有单独的历史终检记录，复用其既有契约，工时不重复计入本轮。[历史日志与计时](../../dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/proof-timing.md#L21)
- `LinklistSuspend` 的历史终检覆盖 semaphore 特化，mutex 的 `mutex_prio_ic` 及其函数体仍待按当前切片验证。`KTaskSetDelay`、`KTaskWakeup` 的实现也未纳入本轮验证。两套已验收的 Resume 证明完成了 `KTaskWakeup` 从基础契约到 `registered_suspended_ic` 的推导。[挂起与延时调用](../../../../annotated_C/src/kernel/mutex/_MutexObtain.c#L255) · [唤醒特化推导](../../../../VC/mutex/LinklistResumeAll_proof_manual.v#L393)
- `IdInsertObj`、`IdGetObj`、`IdRemoveObj`、`InitDoubleLinkList`、`DoubleLinkListInsertNodeAfter`、`DoubleLinkListRmNode`、`IsDoubleLinkListEmpty` 和 `memset` 使用现有调用契约，未在本轮验收其函数体。Lock、Unlock、分配、释放、`CONTAINER_OF` 与调度模型沿用工程信任边界。[调用闭包审阅](../2026-12-02-Latest-ReleaseAll/2026-12-02-02-review.md#L15) · [工程信任范围](../../../../.agents/trustbase.md)
