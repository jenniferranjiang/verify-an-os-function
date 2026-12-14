# Spec 编写指南

本指南说明契约的语义、表达方法与技术审阅要点；调用闭包、复用选择与 OC/IC 判断按[设计流程](../SKILL.md#2-确定验证范围与调用依赖)执行，文件与导入规则见[工程维护指南第 3 节](../../os-verification-coordinator/references/project-maintenance-guide.md#3-annotated-c-与契约的组织与维护)。

Spec 规定调用所需资源、返回或非终止路径、abstract effect、具体内存 ownership 与值/结构前后态、ownership 转移以及 frame，使用当前 predicate revision 提供的状态、资源、抽象操作与临界区协议。

## 目录

1. [先固定模型和函数层次](#1-先固定模型和函数层次)
2. [确定参数和 effect](#2-确定参数和-effect)
   - [2.1 C 形参、逻辑参数与 continuation](#21-c-形参逻辑参数与-continuation)
   - [2.2 Stable/Mutable 在 Spec 中的使用](#22-stablemutable-在-spec-中的使用)
   - [2.3 Local/Glob 在 Spec 中的使用](#23-localglob-在-spec-中的使用)
3. [写每个函数的 Spec](#3-写每个函数的-spec)
   - [3.1 Spec 与注解位置](#31-spec-与注解位置)
   - [3.2 函数 Spec 的直接可审阅性](#32-函数-spec-的直接可审阅性)
   - [3.3 保持函数层次的抽象边界](#33-保持函数层次的抽象边界)
   - [3.4 Predicate 的展开、更新与恢复](#34-predicate-的展开更新与恢复)
   - [3.5 Predicate 接口不足时的处理](#35-predicate-接口不足时的处理)
4. [临界区内外的契约表达](#4-临界区内外的契约表达)
5. [覆盖所有结果路径](#5-覆盖所有结果路径)
6. [Spec 审阅](#6-spec-审阅)

## 1. 先固定模型和函数层次

以设计流程确定的函数与调用上下文为依据，使用当前项目的总状态、module state、read/update、抽象操作和临界区协议。状态或接口不足时返回 predicate 草案补充，不在 spec 中另建一套模型或含糊的资源 token。

只有已批准协议允许等待 lock 时环境推进状态，才区分 `old/current`；顺序或中断屏蔽语义保证无环境并发更新时，不机械引入两个状态。

函数层次应与源码职责对应：局部 link/array/bitmap 操作、对象或容器操作、跨模块操作、外层 API 可以使用不同粒度的资源和效果表达；源码中没有的层次无需补 wrapper。

### 单函数切片的等价转换

单函数切片的等价转换规则与边界统一见[源码处理与 QCP 适配指南第 2 节](../../source-processing/references/source-processing-guide.md#2-单函数切片的等价转换边界)。

## 2. 确定参数和 effect

- `sg`：稳定地址、大小、ID 和 config；不因量化 `sg` 自动获得内存权限。参考
  [glob_vars_and_defs.v](doc/glob_vars_and_defs.v)。
- `st_bef/st_lock/st_aft`：只在当前并发规则确实区分函数入口、取得锁和修改完成这几个时刻时使用；
  否则只保留当前函数真正需要的状态参数。
- module state：引用当前 predicate revision 的 module-state 读取函数与 `replace_*S` 局部更新函数，只实例化允许改变的模块。参考
  [Los_Verify_State_def.v](doc/Los_Verify_State_def.v)。
- `atomic_api(args)`：成功、失败、返回值和允许的状态变化；不得授权未涉及模块变化。
- `args/ret`：明确 C handle、错误码、buffer 与抽象值的对应。
- caller resources：输入/输出 pointer、私有对象和 buffer 单独列出并在出口返还。

每个 C load/store 必须由当前 predicate revision 的 `data_at`、object/module predicate 或 `OS_inv` 支持；抽象 state、锁 token 及 `RTrans/GTrans` 均为逻辑值或纯关系，不提供访问权限。函数 spec 还须表达 load 所需前态值、store 产生的新值/结构，以及 write footprint 之外的 frame。

### 2.1 C 形参、逻辑参数与 continuation

`With` 量化的是规格所需的逻辑上下文，不是把 C 形参再声明一次。正式注解可以直接按 C 参数名
引用当前函数的形参。抽象 program 和公开 predicate 中的对象标识应当与真实 C 接口一致：

- 若 C 签名真实接收 `id`，例如 `GetTaskWithIdnodeInfo(int32 id)`，则 `Require`、abstract program 和
  effect 可以直接使用这个 C 形参 `id`；不要再在 `With` 中量化一个同名 `id`。
- 若C签名只接收对象指针，例如 `_MutexDelete(struct Mutex *mutex)`，公开spec和abstract program接口直接用 `mutex` 定位对象。真实实现读取或缓存的内部ID可从对象表示及观察状态取得，作为抽象程序内部局部值或实例化callee契约的依据，无需在公开入口额外增加 `With id`。跨解锁的对象身份保持由适用的lifetime/ownership/generation条件表达，地址或ID相等本身不足以排除ABA。

`With` 仍然可以量化 `sg`、前态、抽象对象值和资源内容等 ghost context；这些值必须通过
当前设计的 predicate 或明确等式与 C 参数及真实内存关联，不能因为出现在 `With` 中就视为 C 输入。

需要调用者提供的逻辑参数通常放在 `With` 中；仅供内部推理使用的描述符或 ID 留在抽象操作或对象表示内部。是否使用存在量化，按接口含义和工具支持判断。

`safeExec(P, c, X)` 中的 `X` 是 continuation，表示抽象操作 `c` 完成后 caller 剩余的逻辑后续。对返回类型
`A` 的 program，它的类型形如 `A -> (VarGlobalState -> Prop) -> Prop`；QCP 注解中的单独 `X` 通常由上下文
推断这个类型。函数入口使用 `safeExec(..., operation, X)`，出口使用
`safeExec(..., return(result), X)`，表示当前 C 函数已精化 `operation`，并将同一后续 `X` 交还 caller。
没有 abstract command 或不使用 `safeExec` 的函数不要机械引入 `X`。

### 2.2 Stable/Mutable 在 Spec 中的使用

Stable/Mutable 的划分沿用当前 predicate revision（不在 Spec 阶段另写一套或临时将未修改字段移入 `sg`）。已拆分为 `sg`/`st` 时，在函数前后复用同一个 `sg`，仅在执行确实区分入口、取锁与修改完成时刻时才引入 `st_bef`/`st_lock`/`st_aft`；使用总 state 时沿用其更新函数或 stable-projection 保持关系；初始化/重配置/销毁重建函数可按接口单独处理 Stable 部分。

例如 `KTaskCreate` 的外层 Spec 形状：

```c
/*@ With (sg : StableGlobalState)
         (st_bef : VarGlobalState)
         (...)
    Require
      caller_resources *
      TaskOutsideCritical(sg, st_bef)
    Ensure
      exists (st_aft : VarGlobalState)
             (task : addr),
        result_relation(__return, task) &&
        function_effect(
          sg, st_bef, st_aft, task, __return) &&
        returned_caller_resources *
        TaskOutsideCritical(sg, st_aft)
 */
```

这里前后使用同一个 `sg`，表示 ID manager、task-head、`Done` 等全局对象的地址和固定配置仍然使用同一组逻辑值；`st_bef` 表示函数入口记录的可变共享内容，`st_aft` 表示函数返回时的可变共享内容。示意名称 `function_effect` 应替换为目标项目已经定义或本次正式设计的函数效果关系；它进一步说明 ID manager 和任务链表具体发生了什么变化，例如加入新分配的 ID、记录 `&(task->id)`，并把 `task->link` 插入任务链表。`TaskOutsideCritical(sg, st_aft)` 则说明函数返回时已经重新建立与新状态对应的共享资源，并退出临界区。

如果函数需要等待并取得锁，可以在函数效果中继续区分：

```coq
exists st_lock,
  TaskRTrans st_bef st_lock /\
  operation_effect sg st_lock st_aft /\
  TaskGTrans st_lock st_aft.
```

其中：

- `st_bef` 是函数入口时记录的状态；
- `st_lock` 是真正取得锁和共享内存时看到的状态；
- `st_aft` 是 C 代码修改完成、准备解锁时的状态；
- `sg` 在整个过程中保持为同一个参数；
- `operation_effect` 说明当前函数实际修改了什么，`TaskRTrans/TaskGTrans` 判断前后状态是否符合并发规则。

### 2.3 Local/Glob 在 Spec 中的使用

Local 指当前函数或调用者直接持有、在调用链中保留、更新或返回的资源；Glob 指由全局 invariant、临界区、IRQ 或 STS 协议维护的资源。这是说明资源位置的术语，正式 spec 使用项目已有的协议及 object、container、buffer predicates。

对于一条进入和退出临界区的调用链，可以用下面的形状理解资源位置：

```text
Local * OutsideCritical(before)
  -> Local * InsideCritical(current) * GlobMemory(current)
  -> Local' * InsideCritical(current) * GlobMemory(after)
  -> Local' * OutsideCritical(after)
```

这里：

- Lock 使当前执行取得 Glob protocol 和 Glob memory，但不会把它们变成
  Local；
- Local resources 不需要写入 Lock/Unlock 自己的 Spec，而是通过 frame
  rule 跨调用保留；
- 临界区内的真实 C 操作可以把 `Local` 更新为 `Local'`；
- Unlock 前必须以 `after` 状态重建 Glob memory；
- Unlock 后不能继续单独持有已经归还协议的 Glob memory。

例如，现有 Task 验证定义在取得任务临界区后使用：

```coq
TaskInsideCritical sg st_lock **
crtos_inv sg st_lock
```

共享 C 操作完成后，必须按允许的新状态重新建立：

```coq
TaskInsideCritical sg st_lock **
crtos_inv sg st_aft
```

随后 Unlock 消费 `crtos_inv sg st_aft` 并交回 Glob 协议，外层函数只保留
`TaskOutsideCritical sg st_aft` 和真实 caller-owned Local resources。现有 Task 验证定义
没有把 `KTaskCreate` 创建期间的全部 private remainder 作为公共接口；
因此本指南不为这些中间资源虚构名称。验证目标若发生类似的部分发布，应根据
目标对象的真实字段和 ownership 转移定义自己的 Local whole/remainder 与按操作命名的发布状态。

若临界区内发生 allocation、free 或 container membership 变化，使用相应 object/container predicates 描述 Local 资源的变化。

## 3. 写每个函数的 Spec

### 3.1 Spec 与注解位置

正式契约保存在 annotated C，Rocq library 提供其引用的语义组件；声明、函数体及 caller 副本的位置遵循[工程维护指南](../../os-verification-coordinator/references/project-maintenance-guide.md#32-已有-spec-的导入与语义保持)。

`Require` 写调用前必须持有的资源与事实；`Ensure` 按真实成功、失败、阻塞和早返回路径写结果、状态变化、资源转移与 frame。调用推理使用 callee 的完整契约，不能用裸 prototype 代替，也不能由 caller 证明反推 callee 已证。

### 3.2 函数 Spec 的直接可审阅性

可以用具名抽象操作表达函数行为，用对象或模块 predicate 表达资源，用辅助关系表达相关逻辑条件；
这些定义即使只使用一次也可以保留。函数的 `Require/Ensure` 应直接组合它们，让 reviewer 在注解中
看到调用条件、返回结果分支和资源交接。定义的职责与写法见
[Predicate 指南第 7.2 节](predicate-lemma-design-guide.md#72-封装-predicate)。

为函数定义抽象 atomic 操作是合理的：可以用 program 表达函数的返回结果和抽象状态变化，再由
`safeExec` 引用。这里禁止的是把这个 `safeExec` 连同参数条件、临界区资源、调用者资源等全部
入口要求一起放进一个 `pre`，再把返回分支和全部出口保证放进一个 `post`，让注解只剩
`Require pre(...)` 和 `Ensure post(...)`。Atomic 操作单独定义，其他条件与资源在注解中显式组合。

对于采用 `safeExec` 和 atomic command 的接口，old/new 与操作效果可以由具名、定义清楚的抽象
`program` 表达，不要求在 `Ensure` 中重复展开同一套状态更新。注解仍须显式展示 C 返回值与抽象结果的
对应、各结果分支、continuation 和资源交接；审阅时同时检查所引用的 program。具体分工见第 4 节。

避免在 spec 与其引用的 predicate、效果关系中重复编码同一入口条件。例如，Require 已说明目标
信号量存在、其 pending 等于 waiting，且 list 是该 pending 的链表头；空队列不执行任何更新时，
效果关系可直接写 `after = before`，不必再次查找信号量并要求其 pending 为空。简化须在已声明的
合法前态下保持语义，并检查该定义的其他使用处；不能把更新后的关联或必须返还的内存资源也当作重复项删去。


### 3.3 保持函数层次的抽象边界

使用合适的谓词描述函数的操作对象。已有谓词能表达该操作所需的资源时，
优先复用它，不应仅因 callee 是内存操作函数，就要求 caller 将对象表示转换成
字节数组。例如，可信 `x_free` 可直接接收 `dataqueue_buffer(q)`，无需先将
FIFO 元素和空闲区重组成 `CharArray::undef_full`。具体示例见 [Spec 设计经验第 5 条](spec-experience.md#5-释放接口的资源表示)。

Canonical contract 还必须保持函数层次的抽象边界。模块和容器函数使用当前设计的 predicate、abstract
state 和按动作命名的 transition，不把 manager 字段、bitmap bytes、数组元素或链表指针作为 API
沿调用链逐层传递。只有语义本身就是具体 memory shape 的底层内存原语，canonical contract 才可
直接暴露最小 shape，且应优先用透明、按结构命名的 predicate 表达。函数体访问具体字段时的资源
展开与恢复统一见 [第 3.4 节](#34-predicate-的展开更新与恢复)。

这种封装把相关字段组合成模块的真实状态。例如 semaphore create
可以分别描述“刚分配”“已经清零”“ID 已登记但尚未发布”“已经发布”等状态；具体名称由项目风格和
源码决定，不要求统一前缀。Callee 的 spec 只需说明它把哪个状态变成哪个状态，caller 就能直接使用
这个结果继续调用下一个函数。Reviewer 也能从 contract 看出函数完成了哪一步，而不必先理解 manager
字段、bitmap bytes 和链表指针的全部表示细节。

Task 模块的 `OutsideCritical -> InsideCritical + invariant -> OutsideCritical` 展示了这种“按协议状态组织
资源”的思路。其他模块可以借鉴命名状态、明确 ownership 转移和让 caller 组合 contract 的方法，但不能
照搬 Task 的状态或临界区协议。例如 semaphore 的真实 C 如果没有相同的进入/退出路径，就应根据自己的
lock、IRQ、生命周期和调用关系定义状态，只复用抽象方法，不虚构不存在的控制流或资源转换。

### 3.4 Predicate 的展开、更新与恢复

Spec 使用抽象 predicate，不妨碍函数体访问具体内存。裸 `store` 等表示层资源保留在 predicate
定义及实现证明的局部 view 中；通过拆分引理取得当前读写所需的字段、节点或容器资源，访问完成后
再恢复相应 predicate。不要仅因 C 读取链表指针或写入字段，就把 canonical spec 改成字段级接口。
锁 token、纯状态或成员关系本身不提供这些内存权限；资源必须来自实际持有的 predicate。

展开时只借出当前操作需要的部分，其余资源由明确的 frame 或归还关系保留，不盲目展开整个
`os_inv`。借出的资源不能同时留在完整 predicate 中重复拥有。

对表示层的拆分、读写权限提取、重组和规范化，先查已有 QCP strategy。即使目前只有一个使用点，只要谓词与资源的关系可复用且能安全匹配，就优先设计或扩展 strategy。选择拥有该资源的最小谓词，保留其余资源作为 frame；按需用 `core` 暴露字段，用 `post` 恢复操作间的抽象表示。检查触发条件、规则间的循环及过早重组。特定分支的一次性推导或自动匹配不稳定时，保留局部 `which implies`；数学关系和抽象状态转换用 Rocq 引理证明。

Stage 1 可设计策略。Stage 2 采用本轮新增或修改的策略时，核对该版本的 StrategyCheck 结果及生成的 soundness 义务的证明，包括 Stage 1 已写好、Stage 2 直接采用的规则。复用仍有效的同版本检查和证明，缺项时补做。用策略替换已有显式推理后，重新检查受影响的符号执行和 Rocq 证明。

只读访问在原资源归还后通常可恢复原 predicate；写入后必须更新抽象状态，并建立与新状态对应的
predicate。若其他模块的 predicate 引用了被更新的 task map 等共享抽象状态，即使没有写入它们的
内存，也要证明这些关联在新状态下仍成立。不能将新局部资源与任意旧 frame 拼接后直接 fold 成
新 `os_inv`。复杂更新可用 restore 关系记录“交回什么局部后态才能恢复哪个整体后态”；使用分离
蕴含 `-*` 时，该归还关系属于空间资源，不能当作可任意复制的纯事实。

函数体中间步骤可以暂时不满足完整 invariant，用局部 view 或生命周期中间态描述实际资源即可。
在调用要求完整 invariant 的 callee 前、返回承诺完整 invariant 的函数时，以及协议要求归还
invariant 的交接点，必须恢复相应状态的 invariant。对于创建和删除，恢复还包含 ownership 转移：
新发布对象并入 invariant，已撤销登记的对象由局部 predicate 接管，不能同时归全局和调用者所有。

### 3.5 Predicate 接口不足时的处理

验证闭包在设计流程中确定，因此展开新的可达函数时可能发现 predicate 层缺少对象表示、局部
ownership view、更新后的恢复接口或创建/删除过程的中间状态。遇到这种情况应暂停当前 spec，退回
predicate 设计步骤补齐相应 predicate 和引理接口，再继续写 spec；不得把缺失抽象改写成一串裸 `store`。如果被修改的 predicate
属于已通过审阅的设计，将受影响结论标记为 `invalidated`，固定新版本，并一起复查 predicate、spec 及二者的对应关系。

## 4. 临界区内外的契约表达

### 4.1 临界区外函数

使用项目给定的 Lock/Unlock 契约和临界区协议表达资源交接。外层函数负责进入、更新并退出临界区时，以抽象 `program` 描述结果与状态变化，通过 `safeExec` 接入契约（program 定义见 [Predicate 指南第 5 节](predicate-lemma-design-guide.md#5-为临界区操作定义抽象-program)）。

下面合并展示一个查询接口的入口和出口，名称及返回码仅为表达示例：

```text
With (sg : StableGlobalState) (st_bef : VarGlobalState) X
Require
  id < 65536 &&
  safeExec(LastSeen(st_bef), abs_get_task_with_idnode(sg, id), X) &&
  OutsideCritical(sg, st_bef)
Ensure
  (exists st_aft,
    __return == KNONE &&
    safeExec(LastSeen(st_aft), return(None), X) &&
    OutsideCritical(sg, st_aft))
  ||
  (exists st_aft,
    safeExec(LastSeen(st_aft), return(Some(__return)), X) &&
    OutsideCritical(sg, st_aft))
```

`id` 是 C 形参，`X` 是入口至出口的同一个 continuation；对象指针接口及内部 ID 的处理见第 2.1 节。实际函数的 caller-owned 资源须按真实 ownership 组合、保持或返还；没有 abstract-command 层的函数直接表达效果与资源变化。program、总状态提升或协议已表达的 effect 无需重复，未表达的保证（包括未修改模块的保持）必须补齐。查询本身不改变状态，不意味着外层入口与出口状态相等（取决于既有协议是否允许环境推进）。解锁前满足给定 Unlock 契约；恢复中断开关不会把修改后的共享状态改回旧状态。

### 4.2 临界区内函数

设计 IC 版本函数的 spec 时，根据函数自身行为、实际资源需求及源码调用情况，依次考虑以下四种内存表示。

这里的“对象”指 `task_inv`、`event_inv`、`delay_inv`、`assign_inv` 等表示的模块或资源抽象单元。访问多个任务实例仍可能只涉及一个 task 模块。下述“1～3 个 store”“不超过两个模块”等是选择接口粒度的经验标准，不是硬性规定。

#### 4.2.1 少量基础 store：局部资源 spec

如果函数本身是**叶级字段/节点原语**（如状态位读写、时间片字段读写、节点初始化），约 1～3 个基础 store 谓词就能完整、清楚地表达访问和修改的资源，优先使用局部资源 spec；当上层需要直接从 `os_inv` / `os_heap` 调用时，可通过 `<=` 派生上层特化（如 `rrr_timeslice_update <= local_resource_spec`）。不能为了满足数量限制遗漏资源，也不应拆散已有的、适合函数层次的对象抽象。

**禁止“伪局部资源”割裂全局状态**：对于模块内部协作或跨函数调用链中的中层函数（例如就绪队列插入链、延时取消），若工程已有统一的 `StableGlobalState` / `VarGlobalState` 与模块谓词/视图（如 `task_fields`、`assign_ready_pending`、`delay_inv`），**应优先直接复用 `(sg, st)` 与已有模块谓词**，保证调用链上下层能与 `os_inv` / `os_heap` 无缝衔接；不要另造一套脱离 `VarGlobalState` 的孤立堆谓词（如独立的 descriptor map 谓词），也不要把底层 `store_dll` 切分细节直接暴露给上层模块调用者。

“局部资源接口”表示本次调用只交接所需资源，不意味着这些内存原本就是私有内存。它们也可以由 caller 从共享 invariant 中拆出，调用后再归还；其余资源由 caller frame 保留。

例如，当前工程 `annotated_C/src/kernel/list/InitDoubleLinkList.c` 的契约为：

```c
void InitDoubleLinkList(DoubleLinklistType *linklist_head)
/*@ Require
      undef_data_at(&(linklist_head->node_prev)) *
      undef_data_at(&(linklist_head->node_next))
    Ensure
      linklist_head != 0 && store_node_self_linked(linklist_head)
 */
{
    linklist_head->node_next = linklist_head;
    linklist_head->node_prev = linklist_head;
}
```

函数只覆写两个指针槽，不读取旧值，入口提供两个可写槽即可；出口用自环节点谓词概括结果，无需引入完整 `os_inv`。Caller 仍须保证改写该节点符合自身数据结构和资源归属要求。

#### 4.2.2 少量模块：模块 inv 或 heap spec

如果局部 store 不适合表达函数层次，而不超过两个模块的 `[object]_inv` 就能清楚描述资源和行为，优先使用这些模块谓词；必要时可以组合少量独立字段资源。使用 `inv` 时，入口必须能够提供它，出口必须能够恢复与后态对应的它。

如果某个模块的 `[object]_world_wf` 在入口或出口不成立，或者对通用接口而言过强，考虑使用该模块的 `[object]_heap`，配合函数实际需要的纯条件：

- 只需要少量条件时，直接列出；需要完整模块条件时，复用 `[object]_world_wf`。
- 需要中间态条件时，定义含义明确的 `*_wf_adapted`，并注释调整条款及依据。
- 条件根据函数行为及调用情况选择，不能把某个 caller 恰好满足的全部条件提升为通用前提。

模块 heap 尚不存在时，应先完成正式拆分及其与 inv 的关系设计，不能只在注解中使用未定义的名称。

例如，当前 `annotated_C/src/kernel/semaphore/_SemaphoreObtain.c` 导入的 `KTaskSetDelay` 具名契约组合两个模块谓词和一个 task 字段：

```c
x_err_t KTaskSetDelay(KTaskDescriptorType task, x_ticks_t ticks)
/*@ for_null_inactive
    With (sg : StableGlobalState)
         (st_before : VarGlobalState) (desc : TaskDescriptorAbs)
    Require 0 <= ticks && ticks < KTICK_HALF_RANGE &&
      st_before.os_tasks.task_desc_map(task) == Some(desc) &&
      os_global_context(sg) &&
      (desc.tdDelay != 0 =>
        st_before.os_delays.delay_inactive_map(desc.tdDelay) != None) &&
      delay_list_window(st_before.os_tick,
                        st_before.os_delays.delay_active_nodes) &&
      store_ptr(&(task->task_dync_sched_member.delay), desc.tdDelay) *
      delay_inv(sg, st_before) * tick_inv(sg, st_before)
    Ensure exists st_after delay_after,
      ktask_set_delay_step(task, desc, ticks, delay_after,
                          st_before, __return, st_after) &&
      store_ptr(&(task->task_dync_sched_member.delay), delay_after) *
      delay_inv(sg, st_after) * tick_inv(sg, st_after)
 */;
```

#### 4.2.3 更多模块且 invariant 适用：os_inv spec

如果需要两个以上模块，例如 task、assign、delay，逐项列出资源会明显增加接口及 caller 的组合成本，并且入口能提供、出口能恢复 `os_inv`，优先使用基于 `os_inv` 的 spec。

`os_inv` 组织资源及一致性条件，spec 仍须描述返回值、实际状态更新、资源转移和未修改部分；仅保证执行前后都有 `os_inv` 不足以描述行为。

例如，当前 `annotated_C/src/kernel/mutex/KMutexReleaseAllByHolder.c` 的契约为：

```c
void KMutexReleaseAllByHolder(struct TaskDescriptor *task)
/*@ nonnull_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require task != NULL_PTR && os_inv(sg, before)
    Ensure exists after,
      mutex_release_all_by_holder_effect(task, before, after) &&
      os_inv(sg, after)
 */
/*@ null
    Require task == NULL_PTR && emp
    Ensure emp
 */;
```

释放互斥量并唤醒等待任务涉及 mutex、task、ready queue、delay 等资源，使用 `os_inv` 统一组织；具体更新和其余状态保持由 `mutex_release_all_by_holder_effect` 描述。空指针路径直接返回，不访问 OS 内存，因此单独使用 `emp` 契约，caller 已持有的资源通过 frame 保留。

#### 4.2.4 跨模块中间态：os_heap 配合必要纯条件

当跨模块操作在入口或出口不满足完整 `os_inv`（即中间态调用场景）时，基于统一的 `os_heap` 描述内存，并按需补充前后纯条件（说明依赖什么、保持/建立什么及恢复 `os_inv` 所需保证）；`os_heap` 与 `os_inv` 的拆分规则见 [Predicate 指南第 7.4.3 节](predicate-lemma-design-guide.md#743-为中间态函数构造-os_heap)。

**出口能恢复 `os_inv` 时必须恢复**：即使函数入口处于中间态（使用 `os_heap` + 适配的 `*_wf_adapted`），只要函数执行结束时所有模块不变量与跨模块一致性已经重新成立（例如扫描并处理完所有到期延时节点后的 `CheckTaskDelay`），其 `Ensure` 直接保证 `os_inv(sg, after)`，不能停留在 `os_heap(sg, after) && *_wf(after)` 把不变量恢复义务留给调用者。若该函数同时也支持从完整 `os_inv` 入口调用，可在其上再通过 `<=` 派生一个 `os_inv -> os_inv` 的常规特化接口。

例如，caller 已把任务从等待队列摘出但尚未加入就绪队列，调度节点归属暂不满足 `os_world_wf` 的覆盖要求，下一步操作涉及 task、delay、assign 时：

```c
/* 设计示意：不是工程已有或已证明的接口。
 * os_heap、两个阶段条件及 effect 须先按实际源码正式定义。 */
void FinishWakeup(struct TaskDescriptor *task)
/*@ With (sg : StableGlobalState) (before : VarGlobalState)
    Require
      wakeup_stage_pre(task, before) && os_heap(sg, before)
    Ensure exists after,
      finish_wakeup_effect(task, before, after) &&
      wakeup_stage_post(task, after) && os_heap(sg, after)
 */;
```

此例要求 `os_heap` 确实能表示该中间态，并拥有被摘出节点的内存。`wakeup_stage_pre` 给出当前操作必需的条件；`finish_wakeup_effect` 明确状态更新和未修改部分；`wakeup_stage_post` 提供后续恢复 invariant 所需的保证。若函数完成了全部恢复，出口可以直接保证 `os_inv`。如果节点直接由 caller 独立持有，应在接口中另外列出相应资源，避免遗漏或重复归属。

#### 4.2.5 最终衡量标准与共同要求

最终以使用 spec 验证 callers 的效果衡量设计：在准确描述函数行为的前提下，兼顾可复用性、caller 验证效率和可读性。

可复用性至少体现为：`Require` 根据函数执行并满足所承诺 `Ensure` 所需的条件设计，适当弱化某个调用点恰好成立的较强假设，同时保留必要的安全性、结构和协议条件。这不要求追求形式上的绝对最弱前提；若弱化后缺少 caller 所需保证，迫使 callers 重复重建大量事实，同样不利于复用。需要不同使用层次时，可提供通用契约及可由其推导的具名特化；推导或独立实现证明义务按设计流程记录。

例中的现有契约仅作为设计参考，其存在不表示本次已核验实现证明。函数体内部暂时破坏 invariant，不等于公开接口必须使用 heap；只要入口成立、出口恢复，仍可使用 inv。资源拆分和恢复按第 3.4 节处理。

无论使用 `os_inv`、`os_heap` 还是模块 store 谓词，spec 都应明确操作前后的状态变化及未修改部分。操作需要的事实尚未由所用谓词保证时，将必要条件写入前提。

辅助函数不交接临界区资源时，`InsideCritical` 可由 caller frame 保留。

spec 优先描述操作前后的整体结果，不因实现使用循环就把公开接口写成逐步摘链的递归关系。例如唤醒整条等待链应表达链清空、任务状态、延时取消、就绪队列更新及其余状态保持。

## 5. 覆盖所有结果路径

General spec 依据函数实现及当前配置下的源码调用情况，描述相应调用上下文中的完整行为。前提来自安全执行、资源和协议需要；当前 caller 的特例用于选择契约或派生 instance，不用于裁剪 general 的行为范围。例如删除接口支持非空等待链时，不能因为一个 caller 没有等待者，就把“无等待者”作为通用要求。**没有可用 general 时必须先建立覆盖全部正常路径的单个 general spec，再按需要用 `instance <= general` 派生场景特化**；通用性与 caller 所需的后置保证应同时保留。

**严格区分“协议/资源级拆分”与“内部控制流分支”**：
- 仅在入口存在显著不同协议或资源量级的早返回边界时（典型如函数入口判空早返回且空路径仅需 `emp` 或独立 fault 资源），才将空指针路径与非空路径拆分为两个独立具名 spec，共享同一函数体；非空 spec 的 effect / abstract program 只描述非空路径，空指针行为由空指针 spec 单独表达。源码无入口判空时不强拆。
- **在非空（正常执行）路径内部，禁止按 `if` 分支或对象子状态机械拆成多个平行的独立 spec**（例如将 `KTaskUnSetDelay` 的 `active` / `inactive` / `null_delay` 拆成三个互不蕴含的独立契约，并把它们的并集当作 general）。必须先写一个覆盖全部非空内部路径的统一 general spec（如 `all_case_delay`），再对调用点需要的具体子状态用 `<=` 派生具名特化，使函数体只需独立证明一次，且未知子状态的 caller 仍可直接调用 general spec。

各路径只要求其实际需要的资源；无访问的早返回路径不应被其他路径的对象权限要求排除，并应明确返回值、状态变化及调用者资源的保持。

对每条成功、失败、阻塞和早返回路径写明：

- C return/buffer 对应的 abstract result；
- 目标 module 的 new state 与未修改 module 的保持；
- caller resources 和项目协议资源是否恢复；
- 合法前态至少存在一个 transition，避免 partial-correctness 真空成立。

## 6. Spec 审阅

审阅时按[用户审阅白名单](../../os-verification-coordinator/CONFIGURATION.md#用户审阅白名单)应用豁免，根据目标代码选择适用项检查（影响正确性的未解决问题不能留到 proof 阶段）：

1. **验证范围与源码一致性**：
   - 按[闭包检查](../SKILL.md#6-闭包检查与审阅准备)核对本轮目标、边界分类（`reused-spec`、`trust_base`）、canonical 输入与 caller 声明。
   - 核对每个切片与当前配置下原始 C 的一致性：包括函数体、实际生效的宏与调用目标、类型、字段布局和全局对象声明（只比较函数体文本不足以确认一致性；QCP 检查不能替代此核对）。等价转换说明行为保持依据，模型抽象适配说明规则依据、适用条件与结论限制。
   - 调用者使用的 callee spec 须与来源契约一致；新增特化检查来源契约、特化内容、调用点前提依据与资源安排。
2. **Spec 语义与资源**：
   - 按第 5 节检查 general spec 行为范围与前提依据：确认非空/正常路径已先建立单个覆盖全部内部分支的 general spec，再用 `<=` 派生场景特化（未把内部 `if` 分支拆成平行独立 spec）；按[工程维护指南第 3.4 节](../../os-verification-coordinator/references/project-maintenance-guide.md#34-新增场景特化与独立契约)核对特化与来源关系，按第 4 节检查资源接口、效果与恢复义务。
   - **状态复用与出口恢复**：中层模块函数是否复用工程已有 `StableGlobalState`/`VarGlobalState` 与模块谓词（未另造与上层 `os_inv`/`os_heap` 断层的孤立堆谓词）；入口使用 `os_heap` 的函数若出口已恢复完整不变式，是否已将 `Ensure` 收敛为 `os_inv`。
   - **内存与 ownership**：`Require` 拥有 C 执行所需全部内存并给出足够地址/下标条件；`Ensure` 描述实际写入后的内存并原样返还未修改资源；锁、IRQ 或 shared invariant 按项目协议取得与归还。
   - **常量与记法一致性**：返回码、空指针、上限等是否复用工程公共常量（避免魔数），`CONTAINER_OF` 等是否使用逻辑变量/`field_addr` 而非硬编码结构体字节偏移，header 中无未使用的 `Extern Coq` 符号，底层 store 记法与工程保持一致。
   - **函数行为**：成功、失败、阻塞和早返回各路径的进入条件、返回值、abstract state 和 effect 与真实 C 一致，既不遗漏实现行为，也不承诺实现未保证的结果。
   - 核对 spec 引用的 predicate 版本与本次联合审阅的设计一致。
3. **产物完整性与结论**：
   - Rocq predicate 通过编译/类型检查；本轮实现目标的真实函数体与导入 `reused-spec` 均按各自边界完成核对。
   - 结合 [Predicate 指南第 11 节](predicate-lemma-design-guide.md#11-检查并审阅-predicates)给出联合设计审阅结论（流程与报告见[审阅与交接](../SKILL.md#7-联合审阅复查与交接)）。
