# 源代码处理与 QCP 适配指南

本文为默认规则，可与用户通过 `source_processing` 指定的补充规则按[规则叠加原则](../../os-verification-coordinator/CONFIGURATION.md#通用规则叠加原则)共同生效。可信契约与模型假设由 `trust_base` 统一维护，本指南说明具体实施方法；所有适配与经批准的缺陷修复均只写入 workspace 的 annotated C 副本，并记录原源码、激活配置、转换依据与结论限制。

## 1. OS 源码到验证切片的默认处理

- **调试输出与 hook**：注释掉打印语句（如 `KPrint`、`KPrintf`）及 `hook` 函数；`KPrintf` 的声明与使用均省略。
- **`NULL_PARAM_CHECK`（按当前源码与配置下的实际行为处理，不仅凭宏名）**：
  - **新版 CRTOS**：空指针时输出调试信息并增加仅用于测试的错误计数后继续执行。验证切片中注释掉该宏调用，与 `KPrint` 一样排除调试与测试观测，不为它生成检查函数或 `Ensure p != 0`。内存访问安全性由 caller 提供指针所指内存权限直接保证。
  - **旧版 CRTOS**：空指针时进入死循环阻断后续执行，不能套用注释规则。可复用 `NULL_PARAM_CHECK_1` 及其 spec，保留“正常返回时指针非空、空指针输入不保证返回”的语义（不提供所指内存权限）：

    ```c
    /* 旧版源码：NULL_PARAM_CHECK(task); 替换为调用 NULL_PARAM_CHECK_1(task); */
    inline void NULL_PARAM_CHECK_1(void *p)
    /*@
        Require emp
        Ensure p != 0
    */
    ;
    ```

    在 caller 定义前提供声明与 spec，所有适用的旧版调用点复用该接口，不在调用者中重复展开判断和死循环。
- **复杂宏定义**：优先采用本文或用户规则指定的处理方式；未指定的可抽象为函数并提供完整 spec，保留实际控制流、返回值及相关副作用（核对具体证明来源，不因已函数化就推定已证或 trusted）。
- **静态函数指针调用**：按[第 3.1 节](#31-函数指针调用转为直接调用)转为直接调用。
- **临界区内（IC）调用的 callee**：注释掉被调用函数内部嵌套的临界区进入/退出操作（加锁/解锁）。
- **`DO_KTASK_ASSIGN`**：显式让出执行权（优先执行高优先级任务后最终恢复）。当前抢占式模型将其视为一次空临界区进入/退出，替换为函数 `KTASK_ASSIGN()`：

  ```c
  void KTASK_ASSIGN()
  /*@ outside_critical
      With (sg : StableGlobalState) (before : VarGlobalState) X
      Require
        safeExec(LastSeen(before), abs_ktask_assign, X) &&
        OutsideCritical(sg, before)
      Ensure
        exists after,
          safeExec(LastSeen(after), return(tt), X) &&
          OutsideCritical(sg, after)
   */;
  ```

- **临界区外（OC）调用的 callee 访问共享内存**：应在实际执行该访问的 callee 内加入尽量小的临界区，不在 caller 中包裹该函数调用。对只读取一次共享字段并据此计算的辅助函数，推荐仅在临界区内读入局部变量，退出后再做掩码、比较和返回：

  ```c
  BOOL JudgeKTaskStatIsInit(KTaskDescriptorType task)
  {
      x_base lock = 0;
      uint8 stat = 0;

      /* NULL_PARAM_CHECK(task); 新版仅记录调试信息和测试计数，按上述规则省略。 */
      lock = CriticalAreaLock();
      stat = task->task_dync_sched_member.stat;
      CriticalAreaUnLock(lock);

      return ((stat & KTASK_STAT_MASK) == KTASK_INIT);
  }
  ```

  宏常量可按当前配置展开，与临界区放置无关。
- **文件组织**：不把整个模块的函数规约集中放进 `*_specs.h`；按本轮目标提取必要代码，组织与命名遵循[工程维护指南第 3 节](../../os-verification-coordinator/references/project-maintenance-guide.md#3-annotated-c-与契约的组织与维护)。

## 2. 单函数切片的等价转换边界

除经用户批准并按[源码错误报告](../../verification-report/references/reporting-guide.md#源码错误报告)记录的副本缺陷修复外，完整源码模式下只修改副本中的注解；缺陷修复不得冒充等价转换。

单函数切片为适配工具可做有源码与配置依据的等价转换（如拆分赋值或逗号表达式、展开函数式宏、解析固定函数表分派、将原编译单元中的 `static` 对象以外部声明形式提供给切片）：
- 必须保留求值顺序、执行路径、返回值、副作用、对象身份与实际访问字段的布局；外部声明须对应原对象，不新建替代对象。
- 不得换算法、遗漏路径/副作用、隐藏函数体或使用错误数据布局。
- 每项转换在设计审阅中说明位置、理由及源码/配置依据；第 1 节明确规定的模型抽象适配按其规则与 `trust_base` 记录适用条件，不要求表述为逐语句等价转换。

## 3. QCP C 输入与工具适配

- **预处理**：用 GCC / QCP 预处理展开宏和移除未激活条件编译分支，保持最小处理，由 agent 核对激活配置与结果。
- **结构体布局**：沿用适用的结构体对齐公理（如 `StackRegisterContext`），记录实际采用的公理与目标 ABI。
- **结构体位域**：原适配将 task descriptor 的两个位域作为两个普通 `uint32` 处理；使用时明确布局与模型假设，不宣称保持原位域物理布局。
- **布尔类型**：原适配将 GCC 内建 `_Bool` 改为 `typedef unsigned char BOOL` 并同步修改验证副本；核对相关表达式与存储语义，记录适用范围。
- **目标位宽**：原适配通过 `xsconfig.h` 选择 32 位配置；结论对应选定的 32 位配置，不自动覆盖 64 位源码行为。
- **C 标准库契约**：使用实际函数的 spec；QCP 中已有证明的按来源复用并记录证明状态，其余不因属于标准库自动标为已证或 trusted。

### 3.1 函数指针调用转为直接调用

当函数指针或 `done` 表项在验证覆盖的阶段内目标固定，且调用目标可由源码与配置唯一确定时，可在副本中将间接调用改为直接调用（固定目标是转换依据，不能仅因工具不支持函数指针就任意指定）：

```c
/* 原始 C：
static SemaphoreDoneType done = { .SemaphoreCreate = _SemaphoreCreate, ... };
return done.SemaphoreCreate(val);
*/
return _SemaphoreCreate(val);
```

- 转换须保留参数求值、调用顺序、返回值、目标函数副作用，以及表对象/表项定位表达式自身的可观察行为。
- 直接调用的函数仍按普通 callee 处理，不赋予 `trusted` 身份；记录原表项与目标函数的对应关系、配置及不变性依据。
- 若目标随运行时状态变化或无法确定，保留实际分派并按源码建模。
- 即使全部调用点已改为直接调用，切片仍保留静态操作表的类型、对象及初始化，抽象模型仍描述该对象（稳定状态保留表地址与固定表项，模块谓词描述表内容与访问权限并只归属一次，稳定上下文绑定 C 符号）。

### 3.2 不同编译单元中的同名静态全局变量

不同 C 文件定义的文件级 `static` 变量是不同对象。在 `annotated_C/src/` 中为同名静态变量赋予唯一可追溯名称（如将两张 `static ... done` 表分别命名为 `SemaphoreDone` 和 `MsgQueueDone`），按原编译单元逐一同步定义、声明、初始化、取址、使用处及注解符号，抽象状态分别为其保留地址字段并在模块谓词/上下文中引用对应符号，记录原文件、原名与切片名的对应关系。
