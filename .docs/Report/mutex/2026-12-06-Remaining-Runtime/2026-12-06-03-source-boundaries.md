# Mutex 源码边界与未修改事项

本记录对应原始源码 `531ac18e2`。没有修改原始源码，没有在验证副本中修复或掩盖下列行为；predicate/spec 按当前行为设计。

## 缓存对象跨解锁

`KMutexObtain`、`KMutexAbandon` 在 ID 查询后解锁，再调用保存的 Mutex 指针；当前配置未启用静态对象限制。源码本身未在这段间隙持有引用计数或 pin。`_MutexObtain` 还跨调度保存 Mutex/task 指针。

如果其他线程被允许同时删除对应对象，仅凭之前一次查询命中不能证明后续读取安全。本设计在真正访问前用已批准的原生观察检查约束对象登记关系，不新增“环境永远不会删除”可信保证；白名单001不等于证明所有真实调用可满足该检查。是否需要额外API生命周期协议或源码修复，是独立于本轮规格完成的系统问题。

## 数值输入和计数

非负 ID 进入 IdGetObj 时转换为 uint16，因此大 ID 可能查询到截断后的对象。Mutex timeout 除0/-1外先转uint32；没有 Semaphore 的小于-1拒绝分支。规格均保留这些行为，没有替换算法。

既有 Mutex predicate 不含 count/holder 的额外关联。只有重复持有分支检查255；其他计数变化和val变化按真实8/16位转换建模。不能仅为得到更理想的互斥量抽象而新增 count>0 等前提。优先级继承/恢复代码在源码中被注释，本轮不声称它们发生。

## 调度后的两次读取

源码 `if (task->exstatus != EOK) return task->exstatus;` 包含两个读取。按现有源码处理规则，副本分别为这两次OC访问添加最小临界区，没有合并为单次快照。抽象程序允许两次观察的值不同；不能无条件由返回KOK推出最后执行过holder核对分支。

这一适配适用边界、内存权限和候选观察由正式spec及其abstract program表达；不声称完成了原始无锁读取程序的全部并发行为验证。

## 既有全局时间窗口

本轮复用的 os_inv/delay_inv 已包含前向窗口。Tick推进和过期Delay清理的中间态恢复仍见前轮 [迁移记录](../../common/2026-12-06-crtosverify-task/2026-12-06-01-migration.md)。ISR/嵌套临界区不能自动按普通任务稳定边界解释；本轮不借新增Mutex规格将该问题标为已解决。
# Obtain 回滚时的实参读取

原源码 `mutex.c:159` 在 `KTaskSetDelay` 失败时调用 `KTaskWakeup(task->id.id)`。验证切片在同一锁和同一分支内用相邻的 `int32 wakeup_id = task->id.id` 保存读取结果，再调用 `KTaskWakeup(wakeup_id)`。与 `_SemaphoreObtain` 的同类适配一致，保留了非 volatile ID 字段的单次读取及 `uint16` 到 `int32` 的转换。两句之间的注解归还借出的 ID 槽并恢复 `os_inv`，供 callee 使用。

mutex 切片 `LinklistResumeAll.c` 的循环内采用相同转换。`int32 resume_task_id = task->id.id` 和 `KTaskWakeup(resume_task_id)` 保持在写入 `exstatus` 之后的同一锁与同一分支内，中间的注解归还 ID 槽。

`semaphore/LinklistResume.c` 中 mutex 与 semaphore 共用的 `LinklistResume` 采用同样的局部缓存，保持 ID 的单次读取及提升转换，并在调用 `KTaskWakeup` 前归还槽。`KMutexReleaseAllByHolder.c` 给已有单句 `continue` 增加花括号以放置分支注解，循环增量和控制流相同。

