---
name: predicate-and-spec-design
description: 基于 OS 验证切片设计或修改模块 Rocq predicate、抽象操作和 QCP 函数 spec，完成 Human / AI 审阅并记录明确 revision 与结论。
---

# Predicate and Spec Design

沿用主编排的[共用约束](../os-verification-coordinator/SKILL.md#通用验证约束)与[环境配置](../os-verification-coordinator/CONFIGURATION.md)，复用已有上下文及有效授权。

本 skill 基于 OS 源码及验证切片，分析函数调用上下文与资源，设计或修改 Rocq predicate、抽象操作和 QCP 函数 spec，并完成设计审阅、记录审阅结论。以下步骤组成整体 workflow；若接续任务从已有进度进入。

## 1. 接续上下文与已有设计

读取已确认的目标、配置、源码切片及验证记录，确认已有 predicate/spec、证明和授权对应的 revision。扫描当前全局库和 annotated C，先查已有定义，再决定需要补充什么。修改前记录实际工作树基线及未提交内容，不能用 HEAD 代替当前设计输入。

文件位置、imports、canonical 输入及依赖维护统一遵循[工程维护指南](../os-verification-coordinator/references/project-maintenance-guide.md)。沿用用户指定和项目已有布局；仅供资源分析的函数直接读源码，不因此复制函数体。

## 2. 确定验证范围与调用依赖

开始新写或修改 spec 前，完整阅读 [Spec 编写指南](references/spec-writing-guide.md)及 [Spec 设计经验](references/spec-experience.md)，仅采用适用经验。先按当前配置和[源码处理规则](../source-processing/references/source-processing-guide.md)完成适配，再从目标函数沿保留的直接调用、已解析的 function pointer/done-table dispatch 和宏展开调用处理依赖。

先确定目标和依赖分析规则，具体调用闭包随后续契约复用情况逐步确定。以下步骤对目标函数及需要继续分析的 callee 逐一执行。配置 `trust_base` 指向的 trustbase 中已明确规定且适用的模型或可信契约，以及[第 4 节](#4-查找并选择-callee-spec)规定的 `reused-spec`，是递归边界；其余调用继续至叶子。不能自行把复杂函数列为 trusted。无法唯一解析的调用应定位原因，解决前阻塞 review。

## 3. 分析调用上下文、OC/IC 与资源

新写或修改函数 spec 前，在当前配置的原始源码中检索该函数的全部调用位置。优先根据调用点上下文确定所需的 OC/IC 契约；调用点信息不足时，再结合函数本身行为判断。比如，如果函数内部执行加锁、解锁操作的情况，则判为 OC 调用。存在 OC、IC 两类调用场景时，分别设计相应契约；仍无法确定时，在设计说明中记录待明确的入口条件，报告用户。不能只分析当前 caller。

沿用源码分析结果，识别各函数实际访问的对象、所属模块、生命周期、资源归属及未修改部分。按后续步骤处理调用依赖，确定所需的 predicate 接口；predicate 与 spec 草案可以往返补充，不要求先一次性设计完全部 predicate。

开始新写或修改 predicate 前，阅读 [Predicate 与 lemma 设计指南](references/predicate-lemma-design-guide.md)和 [Predicate 设计经验](references/predicate-experience.md)，只采用适用当前 C 形态的经验。已有定义直接复用，缺少的状态、store、抽象操作与引理等写回所属模块；系统集成遵循 [Predicate 指南第 7.4.2 节](references/predicate-lemma-design-guide.md#742-构造与扩展-os_inv)。重要定义旁写中文说明，文件中先定义、后引理与证明。

## 4. 查找并选择 callee spec

禁止按照单个 caller 的场景生成函数的 general spec。General spec 应依据函数自身实现和第 3 步归纳的源码调用情况设计，描述相应调用上下文下的完整行为；当前 caller 的需求可以用于选择契约或派生模块化 instance，不能反过来裁剪 general 的行为范围或决定其通用前提。

函数开头检查指针是否为空时，默认直接写两个具名 spec，分别 Require 指针非空、指针为空；二者共同构成 general 契约，不要求先写一个合并 spec。根据全部调用位置的分析，由 caller 选择满足前提的版本；已知非空时直接复用非空 spec。每个 spec 只要求对应路径实际使用的资源，并描述该路径的 effect。

先在当前工程的 annotated C 中按函数名查找已有 general spec 及模块化 instance，核对其覆盖范围和来源。再检查当前调用的 OC/IC、前提和所需后置保证，选择适用契约；没有适用契约时按下面的分支处理。

- **可以直接使用**：复用所选契约，按[导入规则](../os-verification-coordinator/references/project-maintenance-guide.md#32-已有-spec-的导入与语义保持)写入 caller。
- **需要模块或场景接口，且可以从已有契约推导**：新增具名特化，记录推导义务；相同场景已有特化时直接复用。具体规则见[新增场景特化](../os-verification-coordinator/references/project-maintenance-guide.md#34-新增场景特化与独立契约)。
- **已有契约不支持当前调用，且不能推导所需接口**：区分新增独立契约与修订原契约。前者单独承担证明义务；后者说明原spec无法使用原因，按已批准接口的变更流程处理。不能仅改名或标记特化就增加假设；确需假设新契约时遵循既有信任授权规则。
- **没有可用契约**：先依据函数实现及源码中的被调用情况建立 general spec，再按模块需要派生具名 instance，并记录推导义务；继续处理 general 所需依赖。不能跳过 general，直接按当前 caller 场景写替代接口。

选中的已有契约及可由其推导的特化，作为 `reused-spec` 边界，不递归安排其内部调用的实现证明；用户明确指定的函数体证明目标仍保留。证明缺失、Admitted 或证明模型不适配单独记录，不因此把旧契约改列本轮新增或扩大函数体范围。caller 结论须说明对未证契约的依赖。确实新写且无法从既有契约推导的函数体契约属于本轮新增目标，不能因刚写入全局目录就追认为复用边界。

## 5. 补齐 predicate 并写出契约

接口不足时返回 predicate 草案补充，再继续写 spec；已批准接口的修改须记录语义变化并重新审阅受影响部分。资源展开与恢复按 [Spec 指南第 3.4 节](references/spec-writing-guide.md#34-predicate-的展开更新与恢复)，OC/IC 的资源接口选择与契约表达按[第 4 节](references/spec-writing-guide.md#4-临界区内外的契约表达)，完整结果路径按[第 5 节](references/spec-writing-guide.md#5-覆盖所有结果路径)。

正式 `With/Require/Ensure` 写入 annotated C，调用处提供所需逻辑参数。文件创建、caller 声明、具名 spec 和 OC/IC 版本统一按[工程维护指南](../os-verification-coordinator/references/project-maintenance-guide.md#32-已有-spec-的导入与语义保持)处理，不在本流程重复文件规则。

Predicate/spec 及本轮库改动共同记入长期保留的[设计说明](../verification-report/references/reporting-guide.md#设计说明)，解释资源归属、系统集成、入口限制和结果保证，突出需要审阅的内容。

### 草案迭代

- 草案迭代：完成一批 annotated C、predicate 或 callee-contract 修改后，确定改动文件及其 transitive callers，重新检查受影响的源码路径、验证范围、callee contract 和 ownership；编译变化的Rocq文件及因依赖改变需要重编译的使用处。草案本身不做中间review；若共享修改使已有通过结论失效，须标为 `invalidated` 并复查受影响部分。不得通过加强无依据Require、弱化Ensure或声明deferred来取得通过。
- 设计阶段人工核对调用闭包；QCP闭包检查、symbolic、VC生成与实现证明由用户批准后的verification-orchestrator执行。纯文档或报告修改不产生新的设计 revision。
- Spec review 遵循 [验证记录指南](../verification-report/references/reporting-guide.md)，不要求套用统一模板。
- 修改已批准 predicate/spec 时，按 [验证记录指南](../verification-report/references/reporting-guide.md)结合 C 路径和新旧规格记录语义变化，供人类专家审阅；新版本确认后再恢复受影响的证明；只有变更由真实源码缺陷触发时才链接源码错误报告。

## 6. 闭包检查与审阅准备

草案完成、准备审阅时必须从适配后的目标函数重新扫描完整可达闭包。目标函数及每个递归可达 symbol 都必须
恰好满足一项：属于 trustbase 中规定且适用的模型/API 边界，并记录条目及 contract；
属于 `reused-spec` 边界，并记录原 spec 来源、revision 及一致的导入 contract；
属于 trustbase 中经用户批准的 `trusted` 并记录条目及 contract；或者具有明确的canonical位置、唯一active body、canonical spec和一致的caller-local contracts。
模型/API 与 `reused-spec` 边界的 caller-local contracts 同样须与所采用接口一致；已按规则删除、替换或由复用 spec 覆盖的内部调用不作为实现闭包缺失。
任何缺失、裸 call、未解析 dispatch/宏调用或多重归类都是 blocker。本流程只设计和审阅 predicate/spec，
不启动 QCP verification-orchestrator。Predicate `review-passed`
前不得进入 spec review 或请求用户批准。

按步骤 4 分别检查契约适用性与证明状态；仅缺少实现证明不阻塞设计审阅，语义不适用或不一致仍须解决。

Spec review-ready 条件：引用的 predicate revision 为 `review-passed`；已按 spec writing guide 完成
scope-faithfulness 检查；完整可达闭包及目标函数全部 return/blocking path 已列出；正式 contract 与
annotated C `With/Require/Ensure` 已写出且直接可读；每个 load/store 能追溯到 reviewed predicate；
Rocq predicate 文件通过 compile/typecheck，annotated C 已完成人工结构和源码等价性检查；没有影响
路径、effect、ownership、frame 或依赖结论的已知未解决问题，才达到 review-ready。

## 7. 审阅与交接

审阅是对照当前配置下的项目 C 源码，检查 predicate/spec 是否准确描述了验证对象和行为。默认只读，只检查用户指定的文件和版本；除非用户同时要求修改，不实施修复或代替用户批准。Predicate 和 spec 分别给出结论；设计审阅通过不表示 C 实现已经得到证明。

审阅时读取对应正式文件、源码证据、修改差异和检查结果，以及相应设计指南。Predicate 审阅同时查看带注释的 `.v` 和设计记录。

### 审阅内容与通过条件

- **Predicate**：检查是否准确描述源码中的对象、内存归属及生命周期，是否存在资源遗漏、重复归属或无依据假设。检查方法见 [Predicate 指南第 11 节](references/predicate-lemma-design-guide.md#11-检查并审阅-predicates)。
- **Spec**：检查验证范围是否符合目标，每条真实路径的参数、返回值、状态变化、资源转移及未修改资源是否与 C 一致；`Require` 是否足以执行且没有无依据地加强调用条件，`Ensure` 是否准确表达应保证的行为；临界区及调用者资源是否在出口正确返还；被调用函数是否被错误标成已验证。不得有无依据假设或阻塞问题。详细检查项见 [Spec 指南第 6 节](references/spec-writing-guide.md#6-spec-审阅)。

- **最终完整性检查**：确认 QCP controller 已返回 `done`，复用其 `final-check` 结果，不重复执行证明检查。同时确认切片与原始 CRTOS 源码的一致性结论仍然有效：源码、配置及切片相关内容未变时复用 Spec 审阅结论，有变化则重新核对受影响部分。QCP 的完成状态不能替代这项源码一致性确认；还须确认[收尾流程](../verification-report/SKILL.md#全局一致性检查与收尾)中的全局编译、引用检查及记录安置已完成，才能给出最终完整性通过结论。

最终结论区分已证明结论和信任假设；对依赖信任假设的源码适配说明适用配置及结论限制，不将其表述为无条件的源码等价。信任授权、适配假设或实际依赖发生变化时，只复查受影响结论，不把新条目自动追认为旧证明的依据。

具体检查按目标代码及设计选择适用项，不要求逐项写报告；适用的编译、类型或证明检查须通过，影响正确性的未解决问题仍阻塞审阅通过。

Spec 审阅使用明确的、已通过审阅的 predicate 版本。两者分别 `review-passed` 后，提交更新后的[设计说明](../verification-report/references/reporting-guide.md#设计说明)及注明两份 revision 的审阅记录。只做设计或审阅的任务在此结束。继续实现证明时遵循[总流程](../os-verification-coordinator/SKILL.md#总流程)的 Stage 2 授权条件。Controller 返回 `done`（含 `final-check`）后，按[全局一致性检查与收尾](../verification-report/SKILL.md#全局一致性检查与收尾)执行收尾。

### 审阅与复查

Predicate/spec 草案（`draft`）可以共同修改，不做中间审阅。满足设计阶段的准备条件后标为 `review-ready`，首次做完整审阅；需要修复时标为 `needs-fix`，满足上述通过条件后才标为 `review-passed`。

写 spec 时发现现有 predicate 无法描述某个对象或操作过程，应先补充 predicate，再继续写 spec。草案直接修改；涉及已通过审阅的 predicate 时，重新审阅受影响部分后再继续 spec 审阅。

修复后只检查已报告的问题、修改处及直接或间接受影响的内容。格式、报告或不影响设计结论的证明步骤修改不触发设计重审；同一版本和依据不重复审阅。同一阻塞问题没有新修改或证据时，停止重复检查并向用户说明。

修改使原来的通过结论不再适用时，将该结论标为 `invalidated`，重新审阅受影响的部分；不影响结论的变化无需重审。

审阅记录的写法见 [验证记录指南](../verification-report/references/reporting-guide.md)。
