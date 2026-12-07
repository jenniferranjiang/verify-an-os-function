# Semaphore OC 删除契约变更

变更前基线为验证工程 `4fc346f9`、原始 CRTOS `531ac18e2`。用户已批准这项变更并要求继续验证。

`_SemaphoreDelete` 在 `_SemaphoreDeleteOC.c` 中先检查 ID 范围，随后锁内查找对象。命中后唤醒等待任务、注销 ID、摘除对象，再解锁并释放对象。`KSemaphoreDeleteOC.c` 直接转发。两份公开规格都通过 `safeExec` 引用 `abs_semaphore_delete`。变更前，该抽象程序的有效 ID 分支直接执行锁内抽象操作。

`os_inv` 包含 `dataqueue_inv`。后者要求每个已发布队列的两个信号量 ID 在当前信号量表中都有对应对象。例如，一个已发布的空队列引用 ID 7 和 8，两个对象均存在且等待链为空。删除 ID 7 会移除该队列唯一的空槽信号量见证，队列本身仍留在发布表中。因而现有的锁内删除效果无法重建该观察状态的 `os_inv`。`OutsideCritical` 和当前 rely 不排除这个锁观察；取恒真的 continuation 时，原删除抽象操作也没有检查该引用条件。

`abs_semaphore_delete` 在有效 ID 分支、`task_atomic_cmd` 之前通过 `assertS` 检查 `semaphore_delete_entry`。该检查复用已有的 `semaphore_delete_unreferenced id st`，要求它在 Lock 可能观察到、当前任务正在运行且满足 `os_inv sg st` 的状态成立。新检查增加调用者的 `safeExec` 义务，范围只涉及被已发布队列引用的命中对象。无效 ID 和查询未命中仍按原路径返回。

本轮在 `_SemaphoreDeleteOC.c` 的持锁观察及等待队列清空后的断言中传递该条件，证明注销后重建 `dataqueue_inv`，并重查 `KSemaphoreDeleteOC.c` 的直接转发。当前验证工程中，`DeInitDataqueue` 通过独立的 IC 契约调用删除。旧 OC 证明作为本轮重证的复用输入。

复用依据见 [IC 删除重建 dataqueue 资源的证明](../../../../VC/semaphore/SemaphoreDeleteIC_proof_manual.v#L348) 和 [删除效果保留队列映射、对保留对象追溯 ID 的引理](../../../../lib/semaphore/KSemaphoreDelete.v#L295)。这些引理可帮助证明资源恢复，OC 本轮仍须从自己的 Lock 观察建立必要前提。
