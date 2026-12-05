# Dataqueue 依赖的 general spec 与 OC/IC 分文件

> 命名迁移（2026-12-05）：信号量验证切片的文件后缀由 `oc.c` / `ic.c` 统一改为 `OC.c` / `IC.c`，相关路径注释同步更新。本文保留审阅时的旧文件名及哈希作为历史依据；当前文件请按大写后缀查找。此次调整不改变函数体或契约语义。

本轮按用户要求修改正式代码，revision 为 `dq-general-ocic-20261202-r1`。基线为任务开始时的工作树，包含此前的 dataqueue 表达调整和 PC-002 等未提交修改；不以 HEAD 代替基线。已有修改原样承接，原始 OS 源码和历史 VC 不改写。

## 代码与规格

`KSemaphoreCreate`、`_SemaphoreCreate`、`KSemaphoreDelete`、`_SemaphoreDelete` 各拆为 `函数名oc.c` 与 `函数名ic.c`，位于 `annotated_C/src/kernel/semaphore/`。保留 C symbol，删除原混合宏文件及 `CRTOS_DATAQUEUE_SEMAPHORE_IC` 开关。每个文件独立作为验证输入，OC/IC 不在同一翻译单元链接。现行工具和构建中没有硬编码旧 C 路径；Makefile 中历史 VC case 名保留，下次生成需显式选择新输入及对应输出，不能用旧完成记录代替新版本检查。

IC create 的前提原本就是 `os_inv`，现命名为 `general_ic`，保留 `dataqueue_ic <= general_ic` 模块接口。底层实现、K wrapper 和 InitDataqueue 的声明保持一致，两次创建显式选择模块接口。general 词汇同时放入 semaphore 自己的 logic header；底层 create 仍复用旧 dataqueue header 中的全局不变量展开词汇，不因此添加 dataqueue 专用入口条件。

IC delete 的 `general_ic` 要求 `os_inv` 和 `semaphore_delete_unreferenced`。有效 ID 命中的对象不得被已发布 dataqueue 引用，这是删除后保持跨模块关联不变量所需的条件；没有命中时无需额外限制。不再要求等待链为空。`semaphore_delete_general_ic_effect` 区分非法 ID、未找到和找到：找到时复用已有完整 `semaphore_resume_all_effect`，描述等待者 exstatus、READY、delay、ready queue 更新，再注销同一信号量对象。其余状态由已有精确更新函数保持。dataqueue 模块接口从 general 派生，当前前后条件相同，不另加 caller 特例。

`DeInitDataqueue.c` 和 `KDeInitDataqueue.v` 同步使用 general effect；`dataqueue_sem_ref` 不再要求空 pending，清理 guard 和两次删除间的断言改用无外部引用条件。DeInit 仍接收 caller-owned、尚未发布的队列，不声称本轮实现了已发布队列的撤销协议。Init 的失败清理声明与 DeInit 保持一致；其创建效果本身仍准确保证新 semaphore 的等待链为空。

旧 `semaphore_delete_quiescent` 和旧空链 effect 仅留在库中供旧证明引用，当前 annotated C/dataqueue 不再采用。新增库引理连接旧特例与 general，并证明完整删除保持 dataqueue 状态及另一个 ID 的无引用条件，支持两次删除顺序组合；未新增 Axiom 或 Admitted。

## 源码适配与证明范围

拆分时逐个比较八个分支的预处理 C 和 formal 注解序列，均与工作树基线对应分支一致。后续规格调整未改 dataqueue、create、wrapper 或 OC 的可执行行为。

`_SemaphoreDeleteic.c` 保留非空等待链分支，并去除依赖空链/`resched == 0` 的旧内部注解。唯一有意的执行代码适配是将 resched 分支中的 `KTASK_ASSIGN()` 模型替换为空语句：依据现有源码处理规则，调度宏先建模为空临界区，IC 再消去其中嵌套 Lock/Unlock。该 IC 模型没有新增 rely 步骤；OC 仍保留锁和调度模型。这是已规定的抽象适配，不是实际调度器无行为或已证明的结论。新一般函数体的局部资源推导将在实现阶段重新建立。

调用闭包仍是 create → allocation/memset、ID 和 DLL；delete → ID 查询、container 转换、链空判断、ResumeAll、ID/DLL 删除、free；dataqueue → 两个 wrapper、IRQ/lock、buffer free。非空路径使用既有 `LinklistResumeAll/semaphore_waiters` 完整契约，canonical 与 caller 一致，其旧证明状态不因导入而追认为新证明。

## 审阅与检查

源码拆分、库接口、dataqueue 调用分别由子 agent 处理，主 agent 集成；另一 agent 对十个 C 输入和声明一致性做只读复查。Predicate 层的本轮 general effect/前提及 frame 引理完成源码对照和类型检查；Spec 层的本轮修改完成调用声明、分支和适配检查。两项结论仅覆盖本轮变化，不把全工程或已有依赖标为已证明。

沿用此前报告中的 Init 零容量分配接口缺口：现有 malloc contract 允许零大小非空分配，而 Init 抽象只覆盖该路径分配失败。本轮未改变 allocator 信任契约；完整 Init 设计集成仍为 `needs-fix`，见 `../2026-12-01-Closure-Skill-Alignment/2026-12-01-1-design-review.md`。

旧 create/delete IC、dataqueue Init/DeInit 及语义依赖于本轮定义的实现证明完成结论标为 **invalidated**；仅路径变化的 OC 历史记录保留原版本意义，不自动适用于新文件。未运行 QCP parser、symbolic、VC 生成或 final-check。`<=` 标明本轮新增的推导义务，不宣称生成的 spec derivation VC 已通过。实现证明须按 coordinator 的 Stage 2 版本确认规则继续。

实际检查结果：

- `make -j2 lib` 通过，包含本轮新增一般删除及 frame 引理，以及 Init/DeInit、Push/Pop、Obtain/Abandon 的受影响依赖。
- 八个 OC/IC 新输入与两个 dataqueue 输入通过 `gcc -m32 -std=c11 -fsyntax-only`；最终仅补充源码 provenance 注释。
- canonical/wrapper/caller 的 general 与 module spec 去空白后逐项一致；注释配对、宏残留检查与 `git diff --check` 通过。

本轮正式输入 SHA-256（用于区分已有未提交内容与本 revision）：

- `annotated_C/src/headers/dataqueue.h`: `54ca287ed8207a821790b48c988aa4c3bb442e852e2974e6ba194790a73b10c8`
- `annotated_C/src/headers/semaphore_create_logic.h`: `e109ffa6f7d4b7e1a6c0c528910065457dc9d14248186f816936659315e3a2db`
- `annotated_C/src/headers/semaphore_delete_logic.h`: `3f14dacced1b8578bf55cdecd5060b3c5def146a97ae4d50467cccb1db19142b`
- `annotated_C/src/kernel/dataqueue/DeInitDataqueue.c`: `48c73001dc874c9491e4b6bdf9104851d6ee0c47b298e3400ed2e28ed183c2c0`
- `annotated_C/src/kernel/dataqueue/InitDataqueue.c`: `8074abb2bf65c940537b435f31bd0dcc15da5f19a3cd16ad2875dd5e36ef4553`
- `annotated_C/src/kernel/semaphore/KSemaphoreCreateic.c`: `a05baa27e519e552052562c40eca4d3502363fb5767e72bb28cf4e1bfef263bf`
- `annotated_C/src/kernel/semaphore/KSemaphoreCreateoc.c`: `4c34a418182abab0e494e8d46f929718720f81ddd15d90acd6e2673ef2427de6`
- `annotated_C/src/kernel/semaphore/KSemaphoreDeleteic.c`: `2049136facee6abe525e5af75a298a34ad86666eb40c3f6cf7186a6affca6b9d`
- `annotated_C/src/kernel/semaphore/KSemaphoreDeleteoc.c`: `9b7a0f86aa631e7fb8b04e4b61809110f469ab2ddd3019f698a3095eacea3a9c`
- `annotated_C/src/kernel/semaphore/_SemaphoreCreateic.c`: `48876ddacb8a9a6153989bd56c043ca081c175feea8f7b9d5335182945be14cf`
- `annotated_C/src/kernel/semaphore/_SemaphoreCreateoc.c`: `b93326ba3cd44e15fea84eb8bdacb834924d22decaa237bf58397233724e54e6`
- `annotated_C/src/kernel/semaphore/_SemaphoreDeleteic.c`: `c5d1eb702b5a6bceaeb0844044dc8a63507a011de3ecd0422d22d43fa8837851`
- `annotated_C/src/kernel/semaphore/_SemaphoreDeleteoc.c`: `d257b1ee898ec3b8a733e4fc79d0162e3eba57b43e1389f34c29d7c9e4f25d31`
- `lib/dataqueue/KDeInitDataqueue.v`: `401615fcd1e90fafe79e8bdc4570e4bf019534da3a0a27657ec69471f49d2c2c`
- `lib/semaphore/KSemaphoreDelete.v`: `ad3e3a34f0ff47f644e4a48e5868f0030909dc93d577af55c35d4b905bdb2a53`
