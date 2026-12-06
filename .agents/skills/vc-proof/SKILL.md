---
name: vc-proof
description: 在 OS predicate/spec revisions 已审阅、用户确认 Stage 1 完成并指定进入 Stage 2 后，交接 QCP 工作流完成 annotation、VC、manual proof 与 final-check。
---

# VC Proof（Stage 2）

遵守主编排的[通用规则](../os-verification-coordinator/SKILL.md#通用规则)与[库与证明参考](../os-verification-coordinator/SKILL.md#库与证明参考)，沿用现有全局工程（`lib/`、annotated C、`VC/`、根 `_CoqProject`/`Makefile` 与逻辑前缀）。

## 1. 启动前提与工具就绪

1. **授权门禁**：仅在用户确认 Stage 1 完成并明确指定进入 Stage 2 后启动。
2. **工具与配置就绪**：确认 QCP、Rocq MCP 与项目依赖可用（同环境复用已有成功结果，环境错误先修复）；确认 QCP controller 支持本工程 `annotated_C/` → `VC/<module>/` 布局，且实际读取生效了根目录 `qcp-project.json`（如 `arch`、`endian`、`no_crules`、`preprocessor`）与 `qcp-layout.json`。若新版 controller 拒绝本工程布局或漏读配置，先按[新版 QCP controller 适配](../os-verification-coordinator/references/troubleshooting.md#4-新版-qcp-controller-的工程布局与配置适配)处理，不得搬迁本工程目录或漏参生成 VC。
3. **启动入口**：完整读取已配置 QCP 根目录的 `AGENTS.md`，将 controller 的 `--main-root` 与 MCP 的 `workspace` 均指向验证工程根目录，从 `verification-orchestrator` 启动工作流。之后严格按 controller 返回的 action 执行，直到报告 `done`、明确 blocker 或达到时间预算，不另建验证流程。

## 2. QCP 交接清单

启动或交接工作流时明确以下输入与规则：

- **冻结输入与目标范围**：本轮 canonical 文件、批准的 predicate/spec 及共享定义 revision、本轮函数体证明目标列表和 VC 输出位置（只提交本轮目标，不扫描全局目录全量提交）。
- **信任基础与审阅白名单**：
  - `trust_base` 文件路径、版本及本轮采用的可信契约、模型边界、工具假设与结论限制。
  - 默认与用户 `review_whitelist` 文件路径、版本、冲突处理结果、本轮适用条目及 formal symbols/revisions。QCP annotation owner 及后续设计检查沿用这些例外，不因已豁免项要求重新设计；实际生成的 VC 仍须证明。
- **`reused-spec` 边界**：与函数体证明目标分开列出，附来源、revision、caller-local contract 位置及已知证明状态。导入 spec 仅放在 caller 定义前，不新建函数文件、不生成函数体 VC 或重证（闭包检查须识别此类边界）。依赖契约未证时，报告 caller 结论相对于该契约成立；`trusted` 与 `reused-spec` 不计入本轮新完成的函数体证明；用户明确指定的函数体目标保留。
- **具名特化推导**：本轮采用的具名特化若尚无有效推导证明，由 QCP 工作流完成原契约到特化契约的推导证明（前提、后置条件与资源对应），与函数体证明分别记录；即使复用原契约作为边界，仍须完成本轮特化的推导证明。
- **文件与策略检查**：手工证明只修改 `*_proof_manual.v`；采用本轮新增或修改（含 Stage 1 已写、Stage 2 采用）的 strategy 时，按[资源展开与恢复](../predicate-and-spec-design/references/spec-writing-guide.md#34-predicate-的展开更新与恢复)核对同版本 StrategyCheck 结果与 soundness 证明。
- **自动证明验收口径**：向 QCP owner 明确传达主编排的自动证明文件例外：原生生成的 `*_proof_auto.v` 可含 `Admitted`，保留原文件并按生成一致性和编译验收，不纳入 manual 分组或据此提出工具阻塞。`*_proof_manual.v`、strategy soundness 证明及本轮新增/修改的 `lib/` 引理仍须完成实际证明（无 `Admitted` / `Abort` 或未授权 `Axiom` / `Parameter`）。

## 3. OS Annotation 阶段适配

交接 annotation 任务时须明确传达：本流程允许在函数体中按需新增或修正 `by local`、call `where`、branch-control、普通 `Inv`、multi-inv 等合法 QCP 注解，不要求在 spec 编写阶段全部填完。

- 例如：用 `by local` 从前提或存储资源推导 `value` 范围；用 call `where` 显式实例化 `With` 逻辑参数、类型参数或选择具名 spec。
- 范围事实及调用前置条件仍须证明；分支与循环注解须覆盖真实可达路径并保留相应证明义务。
- 若修正需要改变已批准规格的语义，立即按主编排的**已批准设计变更门禁**暂停受影响证明并提交设计变更报告。

## 4. 证明顺序与时间预算

- **依赖顺序**：在本轮实现证明范围内自底向上推进——先完成所需 lib 引理及本轮 callee 的 VC 证明，再证明上层 caller（由 controller 安排，复用已有有效证明，不扩大范围）。
- **时间预算**：每个目标函数的 VC 证明累计上限 **150 分钟**（含证明尝试和相关编译；重试与恢复沿用已用时间，等待用户及环境故障修复不计入）。交接时落实计时与暂停；到时保存可恢复状态，汇报已用时间、剩余义务与主要卡点，等待用户决定是否追加时间。

## 5. 完成后交接

实际产生 VC 与证明后，更新长期保留的[设计说明](../verification-report/references/reporting-guide.md#设计说明)（补充本轮证明目标对应的 C 路径、资源操作及关键义务如何借助 lib/spec 完成），然后进入[报告与收尾](../verification-report/SKILL.md)。
