---
name: predicate-and-spec-design
description: 基于 OS 验证切片设计或修改模块 Rocq predicate、抽象操作和 QCP 函数 spec，完成 Human / AI 审阅并记录明确 revision 与结论。
---

# Predicate and Spec Design

遵守主编排的[通用规则](../os-verification-coordinator/SKILL.md#通用规则)与[环境配置](../os-verification-coordinator/CONFIGURATION.md)；文件位置、imports、canonical 输入及依赖维护统一遵循[工程维护指南](../os-verification-coordinator/references/project-maintenance-guide.md)。以下步骤组成整体 workflow，接续任务从已有进度进入。

## 1. 接续上下文与已有设计

读取已确认的目标、配置、源码切片、工作树基线及验证记录，确认已有 predicate/spec、证明与授权对应的 revision。先扫描当前全局 `lib/` 和 annotated C 查清已有定义再决定补充什么。首次进入本轮设计时按需阅读设计指南通用要求与涉及的专题，经验文件按主题索引查阅；本轮已读且未变化内容直接复用。

## 2. 确定验证范围与调用依赖

Spec 语义与写法见 [Spec 编写指南](references/spec-writing-guide.md)（案例见 [Spec 设计经验](references/spec-experience.md)）。在源码切片适配完成后，从目标函数沿保留的直接调用、已解析的 function pointer/done-table dispatch 和宏展开调用逐一处理依赖：

- **递归边界**：`trust_base` 中已明确规定且适用的模型/可信契约，以及[第 4 节](#4-查找并选择-callee-spec)确定的 `reused-spec`；其余调用继续至叶子。
- 不能自行把复杂函数列为 `trusted`；无法唯一解析的调用须定位原因，解决前阻塞 review。

## 3. 分析调用上下文、OC/IC 与资源

- **OC/IC 契约判断**：新写或修改函数 spec 前，核对当前配置下该函数的**全部调用位置**（不局限于当前 caller；同版本分析可复用，变化时补查）。优先根据调用点上下文确定 OC/IC；信息不足时结合函数自身行为（如内部执行加锁/解锁则用 OC）；同时存在 OC、IC 场景时分别设计；仍无法确定时在设计说明中记录待明确的入口条件并报告用户。
- **资源与 Predicate 设计**：沿用源码分析结果识别各函数访问的对象、模块、生命周期、资源归属与未修改部分，按需与 spec 草案往返补充。Predicate 设计见 [Predicate 与 lemma 设计指南](references/predicate-lemma-design-guide.md)（案例见 [Predicate 设计经验](references/predicate-experience.md)），系统集成遵循[第 7.4.2 节](references/predicate-lemma-design-guide.md#742-构造与扩展-os_inv)。已有定义直接复用，缺少的状态/store/抽象操作/引理写回所属模块；重要定义旁写中文说明，文件中先定义、后引理与证明。

## 4. 查找并选择 callee spec

先在当前工程 annotated C 中按函数名查找已有 general spec 及模块化 instance，核对覆盖范围与来源，再结合当前调用的 OC/IC、前提和后置保证按分支处理（General 覆盖与入口判空拆分见 [Spec 指南第 5 节](references/spec-writing-guide.md#5-覆盖所有结果路径)）：

- **可直接复用**：按[工程维护指南第 3.2 节](../os-verification-coordinator/references/project-maintenance-guide.md#32-已有-spec-的导入与语义保持)导入到 caller 定义前。
- **可从已有契约推导的场景特化**：新增具名特化并记录推导义务（同场景已有特化直接复用），规则见[工程维护指南第 3.4 节](../os-verification-coordinator/references/project-maintenance-guide.md#34-新增场景特化与独立契约)。
- **已有契约不支持且不能推导**：区分新增独立契约（单独承担证明义务）与修订原契约（说明原 spec 不适用原因，按已批准设计变更流程处理）；确需假设新契约遵循既有信任授权规则。
- **无可用契约**：先依实现与全源码调用情况建立覆盖全部非空/正常内部分支的**单个 general spec**（复用工程已有 `VarGlobalState` 与模块谓词，避免另造孤立子堆；仅入口判空等资源量级不同的早返回边界单独拆出），再按需用 `<=` 派生具名 instance 并记录推导义务，继续处理 general 所需依赖；不能跳过 general 仅按当前 caller 写替代接口，也不能把非空内部 `if` 分支拆成多个平行独立 spec。

选中的已有契约及可推导特化作为 `reused-spec` 边界，不递归安排其函数体实现证明（用户明确指定的函数体证明目标保留）；证明缺失、Admitted 或模型不适配单独记录，caller 结论注明对未证契约的依赖。

## 5. 补齐 predicate、写出契约与草案迭代

- 接口不足时返回 predicate 草案补充再继续写 spec；资源展开/恢复、OC/IC 表达与完整路径覆盖遵循 [Spec 指南第 3.4、4、5 节](references/spec-writing-guide.md)。
- 将正式 `With/Require/Ensure` 写入 annotated C 并在调用处提供逻辑参数（文件与导入规则见[工程维护指南第 3 节](../os-verification-coordinator/references/project-maintenance-guide.md#3-annotated-c-与契约的组织与维护)）。
- 将本轮 predicate/spec 及库改动记入长期保留的[设计说明](../verification-report/references/reporting-guide.md#设计说明)。
- **草案迭代**：完成一批修改后，确定改动文件及其 transitive callers，重查受影响的源码路径、验证范围、callee contract 与 ownership，编译变化的 Rocq 文件及受影响使用处。草案（`draft`）可共同修改不做中间审阅；共享修改使已有结论失效时标为 `invalidated` 并复查受影响部分；修改已批准设计时按设计变更流程提交人类审阅（仅由真实源码缺陷触发时链接源码错误报告）。

## 6. 闭包检查与审阅准备

草案完成后人工核对适配后的目标函数及完整可达调用闭包（同源码/配置/切片/契约版本可复用已有分析），明确每项保留调用的处理方式：

- **证明函数体**：有明确 canonical 位置、唯一 active body、canonical spec 和一致的 caller-local contracts。
- **复用已有契约（`reused-spec`）**：记录来源、revision、适用性、已知证明状态与特化推导义务，导入 contract 与所选接口一致。
- **信任边界（`trust_base`）**：记录具体条目、contract、适用条件及结论限制。

处理方式不明、缺契约依据、接口冲突或未解析的 dispatch/宏调用会阻塞审阅；已按规则删除、替换或由 `reused-spec` 覆盖的内部调用不作为闭包缺失（用户指定的函数体目标仍保留）。仅缺少实现证明不阻塞设计审阅，但语义不适用或不一致须解决。

**`review-ready` 条件**：明确 predicate/spec 版本及对应关系；覆盖调用闭包及目标函数的返回/阻塞路径（非空路径已具备单个 general spec，子场景通过 `<=` 派生）；中层调用链复用已有 `VarGlobalState`/模块谓词、上下层资源无断层，且出口能恢复 `os_inv` 的函数已恢复 `os_inv`；正式 `With/Require/Ensure` 直接可读、每个 load/store 都能找到提供权限的 predicate，且复用工程公共常量、无硬编码结构体字节偏移或无用 `Extern Coq` 符号；相关 Rocq 文件通过编译/类型检查；annotated C 完成人工结构与源码对应检查；已知路径、effect、ownership、frame 及依赖问题已处理。

## 7. 联合审阅、复查与交接

审阅对照当前配置下的真实 C 源码，**共同检查 predicate、spec 及二者的一致性**，对同一组版本给出结论。默认只读，只查指定文件与版本（除非用户同时要求修改，否则不实施修复或代用户批准）。审阅时读取正式文件、源码证据、修改差异、检查结果、设计说明及 `review_whitelist`（按[白名单配置](../os-verification-coordinator/CONFIGURATION.md#用户审阅白名单)应用例外）。

- **Predicate 检查**：对象、内存归属与生命周期是否忠实源码，有无资源遗漏、重复归属或无依据假设（详查清单见 [Predicate 指南第 11 节](references/predicate-lemma-design-guide.md#11-检查并审阅-predicates)）。
- **Spec 检查**：验证范围、每条真实路径的参数/返回值/状态变化/资源转移/未修改资源是否与 C 一致；`Require` 是否足够执行且无无依据加强，`Ensure` 是否准确表达应保证行为；临界区与调用者资源在出口是否正确返还；callee 状态标注是否准确（详查清单见 [Spec 指南第 6 节](references/spec-writing-guide.md#6-spec-审阅)）。
- **结论区分**：明确区分已证明结论与信任假设；依赖信任假设的源码适配说明适用配置与限制，不表述为无条件源码等价。信任授权、适配假设或实际依赖变化时，只复查受影响结论。
- **按需检查**：按目标代码选择适用项，不要求逐项填表；适用的编译/类型检查须通过，影响正确性的未解决问题阻塞通过。

### 审阅状态与复查

- 满足准备条件标 `review-ready` 做首次完整审阅 → 有阻塞标 `needs-fix` → 满足条件标 `review-passed`；共享或设计变化使原结论不适用时标 `invalidated` 并复查受影响部分。
- 修复后只复查已报告问题、修改处及直接/间接受影响部分；格式、报告或不影响设计结论的证明步骤调整不触发重审；同一版本与依据不重复审阅；同一阻塞问题无新修改或证据时停止重复检查并向用户说明。
- 写 spec 发现 predicate 表达不足时同步补充 predicate 与 spec（涉及已通过审阅的设计时一起复查受影响的 predicate、spec 及对应关系）。
- 达到 `review-passed` 后提交更新后的[设计说明](../verification-report/references/reporting-guide.md#设计说明)与注明 revision 的[审阅报告](../verification-report/references/reporting-guide.md#审阅报告)；是否进入 Stage 2 遵循主编排的阶段门禁。
