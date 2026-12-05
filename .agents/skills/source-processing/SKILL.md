---
name: source-processing
description: 将 CRTOS 等非 SMP OS 原始源码按配置和用户规则处理为 QCP 验证切片，并记录源码对应、适配依据及调用边界。
---

# 源码处理

沿用主编排的[共用约束](../os-verification-coordinator/SKILL.md#通用验证约束)与[环境配置](../os-verification-coordinator/CONFIGURATION.md)，复用已有上下文及有效授权。

## 确认验证上下文

按[路径配置](../os-verification-coordinator/CONFIGURATION.md#路径配置)解析并核对源码、QCP 和 Rocq 的实际路径；首次配置或迁移机器时核对构建启动链。已有有效上下文直接复用，目录沿用[工程组织约定](../os-verification-coordinator/references/project-maintenance-guide.md#13-目录命名与路径配置)。

按[源代码处理指南](references/source-processing-guide.md)生成验证切片，结合当前配置核对适用条件。有用户补充规则时，按[用户源码处理规则](../os-verification-coordinator/CONFIGURATION.md#用户源码处理规则)一同应用。

开始时读取配置 `trust_base` 指向的统一 trustbase，按其中条目核对可信契约、模型边界及工具假设，再按[QCP 工具适配](references/qcp-tool-guide.md#c-输入与工具适配)实施。配置解析及缺失处理见[信任基础](../os-verification-coordinator/CONFIGURATION.md#信任基础)。用户批准的新增 trusted 函数及具体 contract 同步记入 trustbase 后采用；agent 不自行扩大信任范围。

### C 源码分析

Agent 对原始 OS 源码只有读权限。源码适配和经用户批准的缺陷修复只能修改 workspace 的 annotated C 副本。修复后的验证结论须注明对应的副本版本，具体记录与门禁见下述指南。

读取并按 [Predicate 指南第 1 节](../predicate-and-spec-design/references/predicate-lemma-design-guide.md#1-确认源码与范围)完成源码分析，后续设计复用分析结果；本阶段无需加载其余设计章节。源码问题的说明与处理见[源码错误报告](../verification-report/references/reporting-guide.md#源码错误报告)。
