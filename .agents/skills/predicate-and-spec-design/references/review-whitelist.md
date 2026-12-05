# 默认审阅白名单

本文件随 skill 维护，默认读取。用户可通过 `review_whitelist` 指定补充文件；
两份文件分别保留、同时使用，冲突条目以用户规则为准，其余共同生效。
维护与使用规则见[用户审阅白名单](../../os-verification-coordinator/CONFIGURATION.md#用户审阅白名单)。

## 001：assertS 描述临界区观察条件

本条对应历史编号 PC-001，沿用既有用户授权；本文件统一维护该审阅例外的建模含义、使用边界及结论限制。已有模型与审阅规则在用，具体函数的实现证明状态以各自报告为准。

适用范围：非 SMP OS 验证沿用 `Rely=True` 的共享 critical protocol，抽象程序使用原生
`assertS` 检查随后进入临界区可能观察到的 global state 应满足的条件，并由 `safeExec`
承担该 checked 条件。条件形如对候选观察集合中的每个 `observed`，要求
`os_inv sg observed` 蕴含目标对象存在、pending 为空等操作条件。

本项目接受这种建模妥协：宽松 rely 使候选观察集合可能成为全集，检查因而比实际执行轨迹上的
条件更强。Predicate/spec reviewer 不得仅因无法从正常调用的实际入口状态或轨迹限制
建立上述全称条件，或尚未给出该条件在正常调用上的可满足性、非真空性依据，而阻塞审阅。
不得要求仅为消除这一审阅问题而修改现有 rely/Lock 契约，或把对象 witness 加回公开接口。这一例外不等于证明真实调用可行，也不免除 VC 义务或授权新增信任公理。

使用边界：允许使用 `assertS` 不表示可以把证明需要的所有假设都放进 entry。
entry 只保留必要的入口运行条件；如果这些也能由已有运行上下文推出，就连这处
`assertS` 一起去掉。已有 predicate、不变量和运行上下文能推出的事实，以及函数内部
设置状态、调用 suspend 等操作应建立的条件，应通过推导或 callee 的效果获得，不能
改成调用者对所有后继状态承担的假设。缺少相应引理或上下文表达时，应补齐其依据和
证明义务，不用扩大 `assertS` 掩盖缺口，也不将待证事实当作已证结论。

这里对候选临界区观察 `observed` 的全称量化，与预先要求所有内部执行后态满足条件不同；上述白名单不授权后一种做法。

用户已授权的任务入口 Lock 加强由配置 `trust_base` 指向的信任基础维护，当前见[任务入口 Lock 保证](../../../trustbase.md#pc-002任务执行入口的-running-保证)。适用的可信契约优先于上述“不要求修改 Lock”的默认约定，不由本白名单自动授权；Lock 已提供的入口事实不再重复作为调用者的 assertS 义务。

### assertS 条件的来源、时点与示例

assertS 的条件既不能过强，也不能晚于首次使用才成立。逐项标明来源：
入口运行上下文、可信 Lock 保证、os_inv，或内部 callee 的效果。
能从这些来源推出的事实不再作为 entry 假设；必要而无法推出的入口条件，
才在对应观察边界由 assertS 承担。Lock 保证以配置 `trust_base` 指向的信任基础为准。

**SemaphoreObtain：** 采用授权的 Lock 保证后，当前任务非空、published、
RUNNING 来自进入临界区的观察，不应再重复放入 semaphore_obtain_entry。
更不能写 forall desc suspended sd 来要求所有内部后态的 delay 条件。
原先保留 RUNNING 的示例只适用于旧 Lock 契约，不再作为加强后的模板。
ktask_not_os_service 和有限等待的 delay_list_window 仍须逐项核对来源；
不能仅凭 RUNNING 一并删除。

**_MsgQueueRecv：** task = GetKTaskDescriptor() 后进入临界区时，就应建立
task 已 published，不能推迟到 while 分支内或访问 task->exstatus 时才要求。
若执行上下文保证缓存 task 等于当前任务，结合 Lock 即可取得 published/RUNNING；
否则须补齐对应协议，必要的 published 检查应覆盖入口观察，不能仅要求
“mq 为空时 task published”。while (mq->num_msgs <= 0) 只给出消息数量事实，
不发布任务，也不提供 descriptor 的内存权限。零次循环路径也必须满足入口要求。

```text
获取 task → 入临界区：task published，当前任务 RUNNING
  → while 判断：增加消息数量事实
  → LinklistSuspend：从当前任务身份及 RUNNING 前态证明挂起成功
  → 后态：SUSPEND，delay 为 NULL 或 inactive 且脱离 active 链
  → KTaskSetDelay：使用挂起后 descriptor 与其余必要条件
```

LinklistSuspend 中的 suspend 设置 SUSPEND 并调用 unset-delay；active delay
被摘链并变为 inactive，NULL/inactive 分支按原效果保留。脱链性质还须结合
delay 不变量。调用后是 SUSPEND，不能继续使用调用前的 RUNNING。
delay 的 NULL/inactive 条件由 callee 建立，不提前写入入口 assertS；
KTaskSetDelay 使用其后态及另外所需的资源和时间窗口，不沿用旧 descriptor。

每次解锁、调度、重新进入临界区，对新的 observed 重新建立 published 和
当前任务对应关系，不能把锁内保持直接跨越 Rely=True。循环不变量必须在
首次进入前建立、由回边保持，不能把它当作没有来源的假设。
