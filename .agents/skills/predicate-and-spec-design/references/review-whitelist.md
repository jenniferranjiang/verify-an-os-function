# 默认审阅白名单

本文件随 skill 维护，默认读取。用户可通过 `review_whitelist` 指定补充文件；
两份文件分别保留、同时使用，冲突条目以用户规则为准，其余共同生效。
维护与使用规则见[用户审阅白名单](../../os-verification-coordinator/CONFIGURATION.md#用户审阅白名单)。

## 001：assertS 描述临界区观察条件

对应[证明的妥协 PC-001](../../os-verification-coordinator/SKILL.md#pc-001宽松-rely-下的-asserts-观察条件)。
本文件维护审阅例外，集中记录维护其建模含义及结论限制。

适用范围：非 SMP OS 验证沿用 `Rely=True` 的共享 critical protocol，抽象程序使用原生
`assertS` 检查随后进入临界区可能观察到的 global state 应满足的条件，并由 `safeExec`
承担该 checked 条件。条件形如对候选观察集合中的每个 `observed`，要求
`os_inv sg observed` 蕴含目标对象存在、pending 为空等操作条件。

本项目接受这种建模妥协：宽松 rely 使候选观察集合可能成为全集，检查因而比实际执行轨迹上的
条件更强。Predicate/spec reviewer 不得仅因无法从正常调用的实际入口状态或轨迹限制
建立上述全称条件，或尚未给出该条件在正常调用上的可满足性、非真空性依据，而阻塞审阅。
不得要求仅为消除这一审阅问题而修改现有 rely/Lock 契约，或把对象 witness 加回公开接口。

使用边界：允许使用 `assertS` 不表示可以把证明需要的所有假设都放进 entry。
entry 只保留必要的入口运行条件；如果这些也能由已有运行上下文推出，就连这处
`assertS` 一起去掉。已有 predicate、不变量和运行上下文能推出的事实，以及函数内部
设置状态、调用 suspend 等操作应建立的条件，应通过推导或 callee 的效果获得，不能
改成调用者对所有后继状态承担的假设。缺少相应引理或上下文表达时，应补齐其依据和
证明义务，不用扩大 `assertS` 掩盖缺口，也不将待证事实当作已证结论。

这里对候选临界区观察 `observed` 的全称量化，与预先要求所有内部执行后态满足条件
不同；上述白名单不授权后一种做法。具体例子见
[证明的妥协：assertS 条件与示例](../../os-verification-coordinator/SKILL.md#asserts-条件的来源时点与示例)。

补充（2026-12-01）：用户明确授权的任务入口 Lock 加强见
[证明的妥协 PC-002](../../os-verification-coordinator/SKILL.md#pc-002任务执行入口的-running-保证)，
优先于上述“不要求修改 Lock”的默认约定；它属于可信契约，不由本白名单自动授权。
assertS 还须覆盖正确时点：_MsgQueueRecv 的 task published 在进入临界区时即应
成立，不能仅在 while 分支或 exstatus 访问处要求。参见上述“证明的妥协”中的条件与示例。
