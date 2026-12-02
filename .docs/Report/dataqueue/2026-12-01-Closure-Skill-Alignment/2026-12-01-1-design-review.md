# Dataqueue 及调用依赖的 skill 对齐

本轮落实用户要求的原子操作分解、返回码常量、命题条件、公共长度接口和返回判断前置。基线为 `3dab54465ffd86915dabe7bfc827d1416e8dc244`；修改前正式文件均与该提交一致，已有未跟踪 `change.md` 原样保留。沿用既有 ILP32、非 SMP 配置与工具链，修改正式 `lib/` 和 canonical annotated C，不修改原始 OS、skill 或 VC。

## 设计改动

Dataqueue 五个函数均已检查：Init、DeInit、Peak、Push、Pop。Peak 已是一段锁内查询，保留其原子划分；Push/Pop 的读 ID、Obtain、ring 操作、Abandon 各段保持原有边界。Pop 的主程序直接列出流程，保留失败、空队列成功、取出元素成功三个结果；Push 的满队列分支仍不入队但返回成功，不能误写成成功必入队。

`KInitDataqueue.v` 将原来嵌套的整体关系改为顺序程序：分配候选 → 创建 blank semaphore → 创建 data semaphore → 发布队列。`dataqueue_create_semaphore` 复用 IC create effect，在创建后同一状态取得 ID/地址见证；`dataqueue_publish_initialized` 表达发布时的逻辑状态更新。创建失败分别保留待清理对象。整段仍只包一次 `os_atomic_cmd`；失败先解锁，再进入 DeInit 的 IRQ 临界区。成功条件直接写两个 ID 非负的命题。

`KDeInitDataqueue.v` 将两个条件删除写成 `IF ... ;; IF ...`，复用 semaphore 的 IC effect，不插入环境转换。buffer 和描述符的内存归属保持原契约：free 消费 buffer，描述符返还 caller。

`KSemaphoreAbandon.v` 定义共享的锁内 `semaphore_lookup`，然后明确区分未找到、交付等待者、计数饱和、计数递增。`KSemaphoreObtain.v` 复用该查询，按真实顺序组合扣减或清状态、挂起、安装 delay、失败回滚。无限等待不安装 delay；只有需要等待的结果才在解锁后调度，调度后另一次观察读取 exstatus。`assume!!` 仅保留旧关系中值为零、ticks 为正的分支过滤，没有新增 `assertS` 或调用条件。具体状态更新继续使用原 `replace_*` 和 task/delay effect，其他模块的 frame 保持。

各 `*_effect` 直接取顺序程序的 `nrm`，避免另维护一份可能漂移的整体关系。内部的 `get/update/IF` 并不代表新增临界区；只有原有 `os_atomic_cmd/task_atomic_cmd` 表达锁边界。

`after_*` 不再遮挡 Pop/Obtain 主程序的执行顺序。现有 C 注解和手工证明实际引用的 continuation 名称仍保留，注明用途；这些接口不是新的原子操作。`dataqueue_count` 同样仅为旧手工证明保留兼容别名，当前 ring predicate、Push 操作和资源义务直接用 `Zlength q.(dq_slots)`；计数引理已用公共 `Zlength_app` 重新编译。

公共常量集中在 `CrtosConstants.v` 和 `crtos_constants.h`：成功 KOK、失败 -KERROR、内存不足 -NOMEMORY、非法参数 -INVALID；原有 KTIMEOUT/KFULL 继续复用。新增 NULL_PTR 区分空地址与成功返回，UNREGISTERED_ID 区分 queue 的未登记 ID 与 KWAIT_FOREVER。无限等待的注解下界使用 KWAIT_FOREVER。普通计数、布尔返回、索引及算术中的数字保留。

常量覆盖 semaphore create/delete/obtain/abandon、Resume/ResumeAll、挂起、延时、唤醒及 ID API 的实际依赖定义/声明；event/mutex 中同名的共享 callee 声明同步，未扩展它们的实现验证。`DataqueuePeak`、`InitDataqueue`、`PushDataqueue`、semaphore create 的不依赖后态的返回判断移到 `exists after` 外；Pop 已采用该形式，补齐其内部成功码常量。

## 范围和审阅

本轮由同一 agent 修改并自检，不声称独立审阅。复用原有调用闭包记录：

- [Init/Peak 源码分析](../2026-11-16-InitDataqueue-DataqueuePeak/source-analysis.md)；
- [Pop/Push 闭包及依赖来源](../2026-11-18-PopDataqueue-PushDataqueue/source-analysis.md)；
- [历史 DQ-02/03 修复及授权](../2026-11-16-InitDataqueue-DataqueuePeak/source-errors.md)。

沿 canonical body 人工复核：Init → malloc/memset、Create、DeInit；DeInit → IRQ、Delete、free；Peak → Lock/Unlock；Push/Pop → Lock/Unlock、Obtain、Abandon；semaphore → ID、等待链、task、delay、tick 转换、调度边界。wrapper 继续调用同一底层实现，未增加裸调用、函数体副本、可信 symbol 或未解析 dispatch。IC/OC 条件编译文件沿用工程已有组织，两种配置都检查。复用接口仍是依赖契约，不是本轮已证实现。

路径核对：Init 的 malloc/首个 create/第二个 create 失败和成功；DeInit 的两个 ID 正负组合；Peak 的空/非空；Push/Pop 的 Obtain 错误和 ring 满/空；Obtain 的非法 ID/等待值、未找到、直接取得、零等待超时、无限等待、有限等待成功/分配失败回滚；Abandon 的未找到、唤醒、饱和、递增。顺序、返回符号和原子边界保持原设计。数据资源、payload 借用、caller 输出槽和系统不变量的归属未改变。

默认白名单 001 继续适用于原有观察条件；不扩大白名单，不新增入口断言或 Axiom/Admitted。Predicate/abstract-program 的本轮表达与分解自检通过；spec 的常量、量词和 caller/canonical 同步自检通过。这些结论只覆盖本轮改动，不重新授予整个历史规格或实现的完成状态。

**仍需处理的既有接口缺口**：Init 的旧抽象只允许零容量时分配失败；公共 malloc contract 本身允许零长度非空结果。核对当前 `kernel/memory/byte_manage.c:717` 的实际 x_malloc，两个 SRAM 配置分支均拒绝 size=0，因此旧抽象符合该源码行为，但不能仅凭目前较弱的公共 malloc contract 推导该事实。本轮移除了“allocator contract 已保证零长度失败”的错误注释，未偷偷加强 malloc 契约或排除 NodeNumber=0。Init 的完整 spec 集成审阅保留 `needs-fix`，后续须在公共 allocator 接口/适用的细化依据上补齐；不能把本轮表达检查或编译通过当作该缺口已解决。

## 检查与证明状态

- `make -j2 lib`：全局库及受影响依赖编译通过，使用项目启动器选择的 Coq 8.20.1；不是只编译 Dataqueue。
- GCC `-m32 -std=c11 -fsyntax-only -Wall -Wextra`：20 个输入通过，覆盖全部 Dataqueue、Semaphore、Pendlist canonical 文件及 semaphore 的 IC/OC 两种配置。
- 去除注释与新增的纯逻辑常量 include 后，修改前后可执行 C 完全相同；formal 注释括号配对检查通过；`git diff --check` 通过。
- 原始 data_queue.c SHA-256 为 `a8b12c43c3f2061df08320f50daaabda7ada033e40670c2d37ea2d8ef774f601`，semaphore.c 为 `dafd02bf7c6fa5a7324c6e0f824d9a1ddc1544c43f9e71aabeb902d832f30ab8`，与原记录一致。副本仍受既有修复/适配限制。

未运行 QCP parser、symbolic、VC 生成或 final-check。旧 VC/手工证明保留，受本轮程序展开、常量或后置结构影响的完成结论标记为 **invalidated**，包括 Dataqueue 各函数及 SemaphoreObtain/Abandon/Create/Delete 的受影响使用处。保留 helper 名称不表示旧证明已经适配。库编译证明的是定义与库引理可检查，不是 C 函数体证明。本轮为设计维护；Stage 2 仍按 coordinator 的版本确认门禁执行。

本轮 revision：`dq-closure-skill-20261201-r1`。以下聚合 SHA-256 按路径排序，对每个文件依次拼接路径、NUL、当前文件字节、NUL 计算：

- `lib/` 的 15 个修改文件：`8ad4e68be20379f7efe87578d5372ef044d6e67ac335216c4da1243c05a2b4cc`。
- `annotated_C/` 的 24 个修改文件：`b50d8d9af37ef3a3815130a987cad2fec6af8ffb2d7005858295cb3b6e2fc39e`。

修改文件：

- `annotated_C/src/headers/crtos_constants.h`
- `annotated_C/src/headers/dataqueue.h`
- `annotated_C/src/headers/id_module_spec.h`
- `annotated_C/src/kernel/dataqueue/DataqueuePeak.c`
- `annotated_C/src/kernel/dataqueue/InitDataqueue.c`
- `annotated_C/src/kernel/dataqueue/PopDataqueue.c`
- `annotated_C/src/kernel/dataqueue/PushDataqueue.c`
- `annotated_C/src/kernel/event/FindEventById.c`
- `annotated_C/src/kernel/event/LinklistResumeAll.c`
- `annotated_C/src/kernel/event/_EventDelete.c`
- `annotated_C/src/kernel/id/GetObj.c`
- `annotated_C/src/kernel/id/IdGetObj.c`
- `annotated_C/src/kernel/id/IdRemoveObj.c`
- `annotated_C/src/kernel/mutex/KMutexDelete.c`
- `annotated_C/src/kernel/mutex/LinklistResumeAll.c`
- `annotated_C/src/kernel/mutex/_MutexDelete.c`
- `annotated_C/src/kernel/pendlist/LinklistSuspend.c`
- `annotated_C/src/kernel/semaphore/KSemaphoreCreate.c`
- `annotated_C/src/kernel/semaphore/LinklistResume.c`
- `annotated_C/src/kernel/semaphore/LinklistResumeAll.c`
- `annotated_C/src/kernel/semaphore/_SemaphoreAbandon.c`
- `annotated_C/src/kernel/semaphore/_SemaphoreCreate.c`
- `annotated_C/src/kernel/semaphore/_SemaphoreDelete.c`
- `annotated_C/src/kernel/semaphore/_SemaphoreObtain.c`
- `lib/common/CrtosConstants.v`
- `lib/dataqueue/DataqueueInv.v`
- `lib/dataqueue/DataqueueState.v`
- `lib/dataqueue/KDeInitDataqueue.v`
- `lib/dataqueue/KInitDataqueue.v`
- `lib/dataqueue/KPopDataqueue.v`
- `lib/dataqueue/KPushDataqueue.v`
- `lib/delay/KTaskSetDelayState.v`
- `lib/pendlist/LinklistSuspend.v`
- `lib/semaphore/KSemaphoreAbandon.v`
- `lib/semaphore/KSemaphoreCreate.v`
- `lib/semaphore/KSemaphoreDelete.v`
- `lib/semaphore/KSemaphoreObtain.v`
- `lib/task/KTaskSuspend.v`
- `lib/task/KTaskWakeup.v`
