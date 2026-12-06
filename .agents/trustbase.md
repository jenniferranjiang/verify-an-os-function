# trustbase

本文件统一维护项目采用的可信契约、模型/API 边界及工具建模假设，由 `.agents/verify-os.config.json` 的 `trust_base` 指向。各 skill 引用本文件，不再另设默认或补充信任清单。迁移自现有规则，保留原有适用条件和授权范围。

采用条目时记录本文件版本、条目及实际使用的 contract / formal symbol、配置和结论限制。信任具体契约，不是信任某函数的任意 spec。用户新增或修改信任项时在此记录；agent 不因证明困难自行扩大。已有 spec 的复用仍单独记录来源与证明状态，不自动转为 trusted。审阅白名单仍只控制审阅例外，不授予可信契约。

## TB-API：可信契约

- `CriticalAreaLock`、`CriticalAreaUnLock` 的 specs。
- `KERNEL_MALLOC`、`KERNEL_FREE` 的 specs。
- `CONTAINER_OF` 作为特定函数处理，其人工 spec 未作函数体证明。

采用 trusted spec 时，本轮不证明该函数体，假设这些spec成立，调用者仍须满足其前置条件，才能使用后置条件。

## TB-MODEL：源码模型边界

以下沿用已有源码处理规则中的模型范围，操作细节见[源码处理指南](skills/source-processing/references/source-processing-guide.md)：

- 调试打印 `KPrint`、`KPrintf` 和 hook 调用按既有规则排除；新版 `NULL_PARAM_CHECK` 的调试输出和测试计数同样排除，不据此获得非空或内存权限。旧版死循环语义不能套用这一模型；其检查函数 spec 是否复用须另核对来源，不自动成为 trusted。
- IC 调用适配中，注释掉 callee 内部嵌套的临界区进入/退出操作；仅适用于已确定的 IC 上下文。
- `DO_KTASK_ASSIGN` 以抢占式模型中的空临界区进入/退出建模，替换为 `KTASK_ASSIGN()`；采用源码处理指南所列 `outside_critical` 契约及工程对应的 `abs_ktask_assign`。这不是调度器实现证明，不额外保证终止或公平性。
- OC callee 直接访问共享内存时，按已有规则在实际访问的 callee 内加入最小临界区；结论针对该适配模型，不能无条件宣称与未加锁源码等价。

## TB-TOOL：布局与工具模型假设

沿用[源码处理与 QCP 适配指南](skills/source-processing/references/source-processing-guide.md#3-qcp-c-输入与工具适配)中的既有范围：

- 使用适用的结构体对齐公理，例如 `StackRegisterContext`；记录实际公理和目标 ABI，不授权任意新增公理。
- task descriptor 的两个位域按两个普通 `uint32` 建模，不保持原位域物理布局。
- GCC `_Bool` 改为 `typedef unsigned char BOOL` 时核对表达式和存储语义，记录适用范围。
- 通过 `xsconfig.h` 采用 32 位目标配置，结论不自动覆盖 64 位行为。

普通等价转换（如有源码依据的固定函数指针转直接调用）仍由源码处理指南维护，不因此赋予 callee trusted 身份。标准库函数也不因属于标准库而自动可信；已有证明按来源复用，其余可信契约须明确列入本文件。
