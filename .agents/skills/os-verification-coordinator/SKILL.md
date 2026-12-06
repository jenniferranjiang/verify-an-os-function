---
name: os-verification-coordinator
description: 编排 CRTOS 等非 SMP OS 函数验证：按项目 AGENTS.md 串联源码切片、predicate/spec 设计与审阅、QCP 实现证明和报告，或从已有阶段继续。
---

# OS 验证主编排

本 skill 由项目 `AGENTS.md` 指定为主入口，使用 QCP、Rocq/Coq、分离逻辑与符号执行为 CRTOS 等非 SMP 内核 C 代码建立可机器检查的功能正确性证明。默认处理当前配置实际编译的非 SMP 代码，按当前任务范围读取对应子 skill，不自动扩大验证范围。

| 阶段 | 工作环节 | Skill |
|---|---|---|
| Stage 1 | 1. 源码处理 | [source-processing](../source-processing/SKILL.md) |
| Stage 1 | 2. Predicate / spec 设计与审阅 | [predicate-and-spec-design](../predicate-and-spec-design/SKILL.md) |
| Stage 2 | 3. Annotation → VC → manual proof | [vc-proof](../vc-proof/SKILL.md) |
| 任意阶段 / 收尾 | 4. Report 与一致性收尾 | [verification-report](../verification-report/SKILL.md) |

## 通用规则

以下规则在所有阶段通用，各子 skill 直接遵守，不再重复展开：

1. **阶段门禁**：Stage 1 只做源码适配、predicate/spec 设计、Rocq 编译/类型检查与人工设计审阅，**不启动 QCP verification-orchestrator、不生成 VC**。向用户提交 Stage 1 结果并列明通过审阅的 predicate/spec revision 后，须**用户确认 Stage 1 完成并明确指定进入 Stage 2**（可在同一条指令中表达；仅确认设计完成时停在 Stage 1）才能启动实现证明。
2. **状态定义与边界**：所有产物状态按实标注，不得越级宣称：
   - `draft`：设计草案，可联合修改，不做中间审阅。
   - `review-ready`：满足审阅准备条件，等待联合设计审阅。
   - `needs-fix`：存在阻塞问题，待修复。
   - `review-passed`：predicate、spec 及二者一致性通过联合设计审阅（不表示 C 实现已证）。
   - `verified`：仅在 QCP `final-check` 与全局一致性检查通过后成立。
   - `invalidated`：因共享定义、源码、信任项或依赖变化导致原审阅/证明结论失效，须复查受影响部分。
   - 补充：编译/类型检查只确认语法与类型；文件在全局目录、复用已有 spec 或参考外部目录，均不自动表示已审阅、已证明或 `trusted`。
3. **只读与修改红线**：
   - 原始 OS 源码**始终只读**（源码适配与经用户批准的缺陷修复只写入 workspace 的 annotated C 副本）。外部 QCP 的符号执行器二进制与 `Rocq/` 核心库始终不修改；允许在 workspace 内完成本机路径与环境适配，若升级 QCP 后其外围 `.agents/scripts/`（controller）拒绝本工程布局或未读取 `qcp-project.json` / `qcp-layout.json`，经用户确认可按[故障排查](references/troubleshooting.md#4-新版-qcp-controller-的工程布局与配置适配)对 controller 做最小布局与参数透传适配（不得为迁就 controller 搬迁本工程 `annotated_C/`、`VC/` 目录，也不得在漏掉 `little-endian`/`no_crules` 等工程配置时生成 VC）。
   - 手工证明只修改 `*_proof_manual.v`，不手改 `*_goal.v`、`*_proof_auto.v`、`*_goal_check.v`。
   - **自动证明文件例外**：QCP 原生生成的 `*_proof_auto.v` 允许保留 `Admitted`，不因此阻塞验证、要求补手工证明或扩展 controller。禁止 `Admitted` / `Abort` 及未授权 `Axiom` / `Parameter` 的要求适用于 `*_proof_manual.v`、strategy soundness 证明及本轮新增/修改的 `lib/` 引理；不得把 manual 的未证义务移入 auto 来规避检查。auto 仍须通过生成一致性和编译检查，报告不得将此验收口径描述成整个依赖闭包无公理。
   - Agent 不自行新增、修改或扩大 `trust_base` 或 `review_whitelist`；白名单仅豁免设计审阅条件，不免除 VC 证明或新增公理/信任契约。
4. **Revision 口径**：凡要求记录 revision 处，已提交文件记 git short hash，存在未提交改动时记工作树基线 commit + 改动文件摘要（如 sha256 前 8 位或明确差异范围），不得用 `HEAD` 覆盖未提交内容。纯文档/报告调整不产生新设计 revision。
5. **已批准设计变更门禁**：已批准的 predicate/spec 发生语义变化时，暂停受影响的证明，按[设计变更报告](../verification-report/references/reporting-guide.md#设计变更报告)提交新版本供人类专家审阅，确认后再恢复。

## 总流程与职责

- **范围确定**：单函数验证需结合所属模块各函数和对象生命周期理解资源归属，复用已有定义，在任务范围内补齐所需的模块状态、predicate、共享接口及 `os_inv` 集成（见 [Predicate 指南第 7.4.2 节](../predicate-and-spec-design/references/predicate-lemma-design-guide.md#742-构造与扩展-os_inv)）；函数规格和实现证明按目标及其调用闭包确定。独立验证整个模块且用户未进一步限定范围时，可检查并统一修正模块内同类问题。仅审阅时按指定文件和版本只读检查。
- **角色分工**：简单任务可由同一 agent 完成分析、设计与审阅（自检时注明）；复杂任务可将可独立完成的源码分析、设计或审阅交给不同角色，主 agent 核对范围与授权并汇总。Predicate 与 spec 共同接受设计审阅，对同一组版本给出结论。
- **Stage 1（设计与审阅）**：按 [CONFIGURATION.md](CONFIGURATION.md) 核对环境、读取 `trust_base` 与 `review_whitelist` → 执行 [source-processing](../source-processing/SKILL.md) 确认配置、真实 C 行为与验证切片 → 执行 [predicate-and-spec-design](../predicate-and-spec-design/SKILL.md) 设计并编译/类型检查 Rocq 定义、人工核对切片与调用闭包、完成联合审阅并记录版本与结论。仅请求设计或审阅时止步于此。
- **Stage 2（实现证明与收尾）**：获得用户 Stage 2 授权后，以冻结版本为输入执行 [vc-proof](../vc-proof/SKILL.md)，交由 QCP `verification-orchestrator` 完成注解、符号执行、VC 生成、证明与 `final-check`，完成后进入 [verification-report](../verification-report/SKILL.md) 核对全局一致性并整理报告。

## 全局工程与记录约定

- **直接维护全局工程**：设计、审阅和实现证明直接在验证工程的全局 `lib/`、annotated C 目录和 `VC/` 中增量修改，沿用已有布局、根构建入口和逻辑前缀；修改共享接口时同步必要的使用处、构建配置与受影响审阅状态，不等待实现完成才集成。接续已有工作、处理 `AGENTS.md` 冲突及依赖传播规则见[工程维护指南](references/project-maintenance-guide.md)。
- **验证记录**：默认保存在 `.docs/Report/<module>/<YYYY-MM-DD>-<目标函数>/`，命名 `YYYY-MM-DD-N-title.md`。设计说明长期保留，源码缺陷独立保留，验证结果整理为最终报告；详见[验证记录指南](../verification-report/references/reporting-guide.md)。

## 库与证明参考

编写或修改 predicate、abstract program 和 spec 前，阅读[QCP 公共定义与记法](../predicate-and-spec-design/references/qcp-definition-guide.md#公共定义与记法复用)。

写新定义、strategy 或断言前，**按顺序查找实际定义和用法，不猜测 QCP 语法**：先查当前工程全局库及 annotated C，再查 QCP 基础库与示例，需要借鉴设计或证明方法时再看已配置且可用的外部参考（未配置直接跳过）。跨模块调用复用全局 `lib/` 已有定义，接口缺少内容时在所属模块原文件增补。

| 来源 | 位置提示（以实际扫描为准） | 用途 |
|---|---|---|
| 当前工程全局库 | `lib/<module>/`、`lib/common/` | 复用模块定义、predicate 和已证明引理 |
| 当前工程 annotated C | `annotated_C/src/kernel/<module>/`、`common/` | 查找函数 spec、注解、断言和 strategy 用法 |
| QCP 基础库 | QCP `Rocq/SeparationLogic/`、`MonadLib/`、`StrategyLib/`、`auxlibs/` | 复用分离逻辑、抽象 program、strategy、tactic 及通用引理 |
| QCP 示例 | QCP `Rocq/examples/`、`QCP_examples/` 及教程 | 参考注解、assertion、`which implies` 和证明写法 |
| `references.crtos_verify`（可选） | `lib/`、`annotated_C/`、`VC/` | 参考 CRTOS 模块定义、predicate、spec 和 VC 证明 |
| `references.los_verify`（可选） | `lib/`、`annotated_C/`、`VC/code_proof/` | 参考 OS 模块、spec 和证明（如 `lib/sem.v`、`lib/task.v`） |
| `references.vrtos`（可选） | `lib/`、`annotated_C/`、`VC/code_proof/` | 参考 CRTOS 对象表示、spec 和证明 |

复用定义或已证明结论时，确认其适用性、证明状态、依赖假设和当前工程兼容性；已有 spec 的复用与 `reused-spec` 边界按[工程维护指南第 3.2 节](references/project-maintenance-guide.md#32-已有-spec-的导入与语义保持)执行。
