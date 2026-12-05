# Spec 编写指南

本指南说明契约的语义与表达方法；调用闭包、复用选择及 OC/IC 判断按 [设计流程](../SKILL.md#2-确定验证范围与调用依赖)执行，文件和版本按[工程维护指南](../../os-verification-coordinator/references/project-maintenance-guide.md#32-已有-spec-的导入与语义保持)组织。正式契约使用当前 predicate revision 提供的状态、资源、抽象操作与临界区协议。

Spec 是验证前写出的正式目标，不是验证结果：它规定调用所需资源、返回或非终止路径、abstract effect、
具体内存 ownership 与值/结构的前后态、ownership 转移以及 frame；后续 proof 才证明 C 实现满足该 spec。
写完或批准 spec 都不能称为“函数已验证”。

Spec review 只审查设计：验证范围、内存与 ownership、函数行为、路径和 frame。此阶段不运行 QCP；
用户确认 Stage 1 完成并明确指定进入 Stage 2 后，才在 `implement` 中进行 QCP 解析、符号执行、VC 生成和证明。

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

除按 [源码错误报告](../../verification-report/references/reporting-guide.md#源码错误报告)批准并记录的副本修复外，完整源码模式下，`annotated_C/src` 只增加或修改注解。缺陷修复只作用于验证工程全局annotated C中的源码副本，验证针对修复版本，不属于等价转换。单函数切片为适配工具可进行有源码与配置依据的等价转换，例如拆分赋值或逗号表达式、展开函数式宏、解析固定函数表分派，或把原编译单元中的 static 对象以外部声明形式提供给切片。

本节的等价转换必须保留求值顺序、执行路径、返回值、副作用、对象身份和实际访问字段的布局。外部声明须对应原对象，不能创建新的对象代替它。每项转换在 spec review 中说明位置、理由及源码/config 依据；不得换算法、隐藏函数体或凭空简化数据布局。《源代码处理》明确规定的抽象适配按对应阶段的专门规则执行，不要求将其表述为逐语句等价转换。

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

Stable/Mutable 是否拆分由当前 predicate revision 决定，在 spec 中不另写一套。若已拆分，同一个 `sg` 从
`Require` 传到 `Ensure`，Mutable state 再按真实协议使用 `st_bef`、`st_lock`、`st_aft`；若采用 combined state，
则使用当前 predicate revision 的 stable-projection 保持关系。

每个 C load/store 必须由当前 predicate revision 的 `data_at`、object/module predicate 或 `OS_inv` 支持；抽象 state
本身不提供访问权限。函数 spec 还必须表达 load 所需的前态值、store 产生的新值或结构，以及 write footprint
之外保持不变的 frame。

### 2.1 C 形参、逻辑参数与 continuation

`With` 量化的是规格所需的逻辑上下文，不是把 C 形参再声明一次。正式注解可以直接按 C 参数名
引用当前函数的形参。抽象 program 和公开 predicate 中的对象标识应当与真实 C 接口一致：

- 若 C 签名真实接收 `id`，例如 `GetTaskWithIdnodeInfo(int32 id)`，则 `Require`、abstract program 和
  effect 可以直接使用这个 C 形参 `id`；不要再在 `With` 中量化一个同名 `id`。
- 若C签名只接收对象指针，例如 `_MutexDelete(struct Mutex *mutex)`，公开spec和abstract program接口直接用 `mutex` 定位对象。真实实现读取或缓存的内部ID可从对象表示及观察状态取得，作为抽象程序内部局部值或实例化callee契约的依据，无需在公开入口额外增加 `With id`。跨解锁的对象身份保持由适用的lifetime/ownership/generation条件表达，地址或ID相等本身不足以排除ABA。

`With` 仍然可以量化 `sg`、前态、抽象对象值和资源内容等 ghost context；这些值必须通过
reviewed predicate 或明确等式与 C 参数及真实内存关联，不能因为出现在 `With` 中就视为 C 输入。

`safeExec(P, c, X)` 中的 `X` 是 continuation，表示抽象操作 `c` 完成后 caller 剩余的逻辑后续。对返回类型
`A` 的 program，它的类型形如 `A -> (VarGlobalState -> Prop) -> Prop`；QCP 注解中的单独 `X` 通常由上下文
推断这个类型。函数入口使用 `safeExec(..., operation, X)`，出口使用
`safeExec(..., return(result), X)`，表示当前 C 函数已精化 `operation`，并将同一后续 `X` 交还 caller。
没有 abstract command 或不使用 `safeExec` 的函数不要机械引入 `X`。

### 2.2 Stable/Mutable 在 Spec 中的使用

Stable/Mutable 如何划分由当前 predicate revision 决定，Spec 中不另写一套。对于初始化完成后正常运行的函数，如果状态已经拆成 `sg : StableGlobalState` 和 `st : VarGlobalState`，应在函数前后复用同一个 `sg`，用不同的 `st` 表示共享内容的变化。不要因为目标函数没有修改某个字段，就在 Spec 阶段临时把它移入 `sg`；也不要为了套用统一格式，让每个函数都同时携带 `st_bef`、`st_lock` 和 `st_aft`。只有实际执行过程确实区分函数入口、取得锁和修改完成这几个时刻，才需要这些状态参数。

例如，`KTaskCreate` 的外层 Spec 可以采用下面的形式：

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
- `operation_effect` 说明当前函数实际修改了什么；
- `TaskRTrans/TaskGTrans` 只判断这些前后状态是否符合当前并发规则，不提供内存权限，也不执行修改。

如果函数不使用锁，或者当前配置保证入口到执行期间共享状态不会被其他执行改变，就不必机械引入 `st_lock`。初始化、动态重配置或销毁重建函数可能建立或改变 Stable 部分，应按照当前 predicate revision 和函数接口单独编写 Spec。若使用一个总 state，则沿用当前 predicate revision 的更新函数或保持条件，保证固定地址和固定配置不会被普通状态更新替换。

### 2.3 Local/Glob 在 Spec 中的使用

Local/Glob 是帮助组织函数 Spec 中资源位置的说明性术语，
这里使用 Local/Glob 作为理解使用临界区相关函数 Spec 的术语，不要求项目定义名为 `Local` 或 `Glob` 的 Rocq predicate、
state 或 relation。Local resources 是当前函数或调用者直接持有、在调用链中作为 frame 保留或返回的资源；Glob
resources 是由全局 invariant、临界区、IRQ 或 STS 协议维护的资源。正式 Spec 仍然使用项目实际定义的
`OutsideCritical`、`InsideCritical`、`RTrans/GTrans`、`OS_inv` 或 module invariant，以及具体的 caller-owned
object 和 buffer predicates。

```text
Local resources
  当前函数或调用者直接持有，并在调用链中作为 frame 保留、更新或返回
  的资源；

Glob resources
  由全局 invariant、临界区、IRQ 或 STS 协议维护的资源。
```

正式 Spec 仍然使用项目实际存在的 `OutsideCritical`、
`InsideCritical`、`RTrans/GTrans`、`OS_inv` 或 module invariant，以及
具体的 object、container 和 buffer predicates。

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

`sg`、`st_bef`、`st_lock`、`st_aft` 和 `RTrans/GTrans` 都只是逻辑值或
纯关系，不提供具体内存权限。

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

Lock 后当前执行取得 Glob protocol 和 Glob memory，但它们不会因此变成 Local，因为 Unlock 前必须以允许的新状态
重建并归还。Lock/Unlock 自己的函数 Spec 不必列出外层调用者的 Local resources；这些资源由 frame rule 跨调用保留。
`sg`、`st_bef`、`st_lock`、`st_aft` 和 `RTrans/GTrans` 都只是逻辑值或纯关系，不提供内存权限。若临界区内还发生
allocation、free 或 container membership 变化，应使用已有 object/container predicates 描述相应的 Local frame
变化，不为此另建通用的 `Local` 或 `Glob` 定义。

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
FIFO 元素和空闲区重组成 `CharArray::undef_full`。具体示例见 [Spec 设计经验第 6 条](spec-experience.md)。

Canonical contract 还必须保持函数层次的抽象边界。模块和容器函数使用 reviewed predicate、abstract
state 和按动作命名的 transition，不把 manager 字段、bitmap bytes、数组元素或链表指针作为 API
沿调用链逐层传递。只有语义本身就是具体 memory shape 的底层内存原语，canonical contract 才可
直接暴露最小 shape，且应优先用透明、按结构命名的 predicate 表达。函数体访问具体字段时的资源
展开与恢复统一见 [第 3.4 节](#34-predicate-的展开更新与恢复)。

这种封装的目的不是把内存变化藏掉，而是把相关字段组合成模块的真实状态。例如 semaphore create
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
revision 已经 `review-passed`，将其标记为 `invalidated`，固定新 revision 并重新完成 predicate review，
之后才能进入 spec review。

## 4. 临界区内外的契约表达

### 4.1 临界区外函数

使用项目给定的 Lock/Unlock 契约和临界区协议表达资源交接。外层函数负责进入、更新并退出临界区时，以抽象 program 描述结果与状态变化，通过 `safeExec` 接入契约；program 的定义见 [Predicate 指南第 5 节](predicate-lemma-design-guide.md#5-为临界区操作定义抽象-program)。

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

`id` 是 C 形参，`X` 是入口至出口的同一个 continuation；对象指针接口及内部 ID 的处理见第 2.1 节。实际函数的 caller-owned 资源须按真实 ownership 组合、保持或返还。没有 abstract-command 层的函数直接表达效果与资源变化。

program、总状态提升或协议已表达的 effect 无需重复；未表达的保证必须补齐，包括未修改模块的保持。查询本身不改变状态，不意味着外层入口与出口状态相等：环境是否允许变化由既有协议决定。解锁前满足给定 Unlock 契约；恢复中断开关不会把修改后的共享状态改回旧状态。

### 4.2 临界区内函数

设计 IC 版本函数的 spec 时，根据函数自身行为、实际资源需求及源码调用情况，依次考虑以下四种内存表示。

这里的“对象”指 `task_inv`、`event_inv`、`delay_inv`、`assign_inv` 等表示的模块或资源抽象单元。访问多个任务实例仍可能只涉及一个 task 模块。下述“1～3 个 store”“不超过两个模块”等是选择接口粒度的经验标准，不是硬性规定。

#### 4.2.1 少量基础 store：局部资源 spec

如果约 1～3 个基础 store 谓词就能完整、清楚地表达访问和修改的资源，优先使用局部资源 spec。这适合字段读写、节点初始化等底层操作；不能为了满足数量限制遗漏资源，也不应拆散已有的、适合函数层次的对象抽象。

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

函数在临界区内被调用，或者被无中断嵌套的 ISR 调用时，若入口状态或出口状态不满足完整的 `os_inv`，则称该调用场景下的函数为中间态函数。
如果上一类操作的入口或出口不满足完整 `os_inv`，基于统一的 `os_heap` 描述内存，并补充函数实际需要的合法性及关联条件。是否属于中间态取决于调用上下文，同一函数可以支持不同场景。

`os_heap` 不表示删除所有约束：它仍保留内存表示需要的地址有效性、字段值、链表和数组结构及 ownership 等约束。放宽的是不适用于当前交接状态的逻辑一致性条件。前后纯条件可以不同，分别说明函数依赖什么、保持或建立什么，以及 caller 继续恢复完整 invariant 所需的保证。

例如，caller 已把任务从等待队列摘出，但尚未加入就绪队列，调度节点的归属可能暂时不满足当前 `os_world_wf` 对已发布任务的覆盖要求。若下一步函数还需更新 task、delay、assign，可以采用下面的接口形状：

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

具体拆分及条件适配见 [Predicate 指南第 7.4.3 节](predicate-lemma-design-guide.md#743-为中间态函数构造-os_heap)。拆分关系中的 `wf` 汇总拆出的模块条件和系统条件，不能仅理解为当前名为 `os_world_wf` 的那部分条件：

```text
os_inv(sg, st) <--> 完整良定义条件(sg, st) && os_heap(sg, st)
```

#### 4.2.5 最终衡量标准与共同要求

最终以使用 spec 验证 callers 的效果衡量设计：在准确描述函数行为的前提下，兼顾可复用性、caller 验证效率和可读性。

可复用性至少体现为：`Require` 根据函数执行并满足所承诺 `Ensure` 所需的条件设计，适当弱化某个调用点恰好成立的较强假设，同时保留必要的安全性、结构和协议条件。这不要求追求形式上的绝对最弱前提；若弱化后缺少 caller 所需保证，迫使 callers 重复重建大量事实，同样不利于复用。需要不同使用层次时，可提供通用契约及可由其推导的具名特化；推导或独立实现证明义务按设计流程记录。

例中的现有契约仅作为设计参考，其存在不表示本次已核验实现证明。函数体内部暂时破坏 invariant，不等于公开接口必须使用 heap；只要入口成立、出口恢复，仍可使用 inv。资源拆分和恢复按第 3.4 节处理。

无论使用 `os_inv`、`os_heap` 还是模块 store 谓词，spec 都应明确操作前后的状态变化及未修改部分。操作需要的事实尚未由所用谓词保证时，将必要条件写入前提。

辅助函数不交接临界区资源时，`InsideCritical` 可由 caller frame 保留。

spec 优先描述操作前后的整体结果，不因实现使用循环就把公开接口写成逐步摘链的递归关系。例如唤醒整条等待链应表达链清空、任务状态、延时取消、就绪队列更新及其余状态保持。

## 5. 覆盖所有结果路径

函数的 general 契约可以由多个具名 spec 共同组成，整体应覆盖函数支持的成功、失败和早返回路径，包括 NULL、非法参数、空容器、
未命中等情况，按实际行为在契约或 abstract program 中表达。但如果
函数入口判空时，默认分别提供 Require 指针非空和指针为空的两个 spec，各自描述对应路径的资源与行为，由 caller 根据上下文选择。其他情况各分支只要求其实际
需要的资源；无访问的早返回路径不应被其他路径的对象权限要求排除，并应明确
返回值、状态变化及调用者资源的保持。

对每条成功、失败、阻塞和早返回路径写明：

- C return/buffer 对应的 abstract result；
- 目标 module 的 new state 与未修改 module 的保持；
- caller resources 和项目协议资源是否恢复；
- 合法前态至少存在一个 transition，避免 partial-correctness 真空成立。

## 6. Spec 审阅

先按[用户审阅白名单](../../os-verification-coordinator/CONFIGURATION.md#用户审阅白名单)读取默认及用户补充例外，
冲突条目以用户规则为准，其余共同生效。对白名单中情况直接通过，
不得将 predicate review 已按同一例外接受的问题再次作为 spec review blocker。

从以下方面检查，根据目标代码选择适用的具体情形，不要求逐项写检查结论。验证范围、资源与行为一致性、产物完整性仍须保证，影响正确性的未解决问题不能留到 proof 阶段。

1. 检查验证范围。
   从适配后的目标函数重新扫描当前配置下保留的调用、dispatch 和宏处理结果。模型/API 边界核对
   配置 `trust_base` 指向的 trustbase 条目、contract 及结论限制，并按《源代码处理》核对具体适配，不要求递归被替换部分的原始内部调用。
   按 [SKILL 的闭包检查](../SKILL.md#6-闭包检查与审阅准备)核对本轮目标和边界分类，按工程维护指南检查 canonical 输入、caller 声明和来源版本。
   除文档规定且适用的适配外，切片提取和调用归一不能改变原 C 的控制流、返回值或副作用；

   调用者使用的 callee spec，必须与被调用函数对应的 spec 一致。对本轮需要证明的函数，必须验证其函数体满足 spec，不能仅凭声明上的 spec 就认定验证完成。复用的原 contract 保持语义；新增特化须检查原 spec 到特化的推导、调用点前提的依据及资源重组，不能把未证明的特化当成已验证保证。

   将每个切片与当前配置下对应的原始 C 函数核对，包括函数体、实际生效的宏和调用目标，以及用到的类型、字段布局和全局对象声明。只比较函数体文本不足以确认一致性；普通等价转换说明为何不改变行为，按《源代码处理》采用的抽象转换说明规则依据、适用条件和结论限制。审阅记录注明原源码、配置和切片版本，保留足以比较后续变化的依据。QCP 检查提交给它的 C，不能替代切片与原源码的核对。

2. 检查 spec 的两部分。

   按第 5 节检查 general spec 的行为范围与前提依据，按[场景特化规则](../../os-verification-coordinator/references/project-maintenance-guide.md#34-新增场景特化与独立契约)检查特化推导；按第 4 节检查所选资源接口、效果及恢复义务。

   - 内存与 ownership：`Require` 拥有 C 执行所需的全部内存，并给出足够的地址和下标条件；`Ensure`
     描述实际写入后的内存，原样返还未修改的资源。函数使用 lock、IRQ 或 shared invariant 时，按项目
     已有协议取得和归还相关资源。
   - 函数行为：成功、失败、阻塞和早返回各路径的进入条件、返回值、abstract state 和 effect 都与真实
     C 一致，既不遗漏实现行为，也不承诺实现没有保证的结果。

   所有 spec 固定使用同一个 review-passed predicate revision。

3. 检查产物完整性。
   Rocq predicate 文件必须能够 compile/typecheck。Annotated C 必须完成验证范围、callee spec 一致性和源码等价性检查；文件组织按用户/项目约定检查，真实
   函数体检查只针对本轮实现验证目标，导入 spec 按 `reused-spec` 边界检查。本阶段不运行 QCP parser/symbolic 或 closure script，
   不生成 VC，也不开始 proof。

4. 给出审阅结论。
   适用检查通过且没有影响正确性的未解决问题时，将该 spec 版本标为 `review-passed`；需要修复时标为 `needs-fix`。

审阅记录注明被审阅的文件和版本、结论，以及发现的问题和对应位置。写法见 [验证记录指南](../../verification-report/references/reporting-guide.md#审阅报告)，审阅与复查规则见对应阶段的 [审阅与交接步骤](../SKILL.md#7-审阅与交接)。Predicate 和 spec 均通过审阅后，请用户确认对应版本。
