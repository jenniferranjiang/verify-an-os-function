---
name: vc-proof
description: 在 OS predicate/spec revisions 已审阅、用户确认 Stage 1 完成并指定进入 Stage 2 后，交接 QCP 工作流完成 annotation、VC、manual proof 与 final-check。
---

# VC Proof

沿用主编排的[共用约束](../os-verification-coordinator/SKILL.md#通用验证约束)与[环境配置](../os-verification-coordinator/CONFIGURATION.md)，复用已有上下文及有效授权。

库、示例及已有证明的查找与复用遵循主编排的[库与证明参考](../os-verification-coordinator/SKILL.md#库与证明参考)。

## `implement`

用户确认 Stage 1 完成并指定进入 Stage 2 后，按 [实现与验证指南](references/implementation-and-validation-guide.md)完成交接，从项目选定的 QCP `AGENTS.md` 指定的 `verification-orchestrator` 启动工作流。

交接要点：

- 已批准的 predicate/spec 及共享定义版本、本轮函数体证明目标、复用契约和 VC 输出位置。
- 实际采用的 trustbase 条目、审阅白名单例外及结论限制。
- OS 注解适配、VC 文件修改边界及 strategy 检查要求。
- 依赖证明顺序和每个目标函数累计 150 分钟的 VC 证明预算。

按指南核对工具就绪条件，复用同环境的成功结果。执行由 QCP controller 管理；规格语义变化按设计变更要求复审，完成后进入[报告与收尾](../verification-report/SKILL.md#全局一致性检查与收尾)。
