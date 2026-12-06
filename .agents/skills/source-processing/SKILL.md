---
name: source-processing
description: 将 CRTOS 等非 SMP OS 原始源码按配置和用户规则处理为 QCP 验证切片，并记录源码对应、适配依据及调用边界。
---

# 源码处理

遵守主编排的[通用规则](../os-verification-coordinator/SKILL.md#通用规则)与[环境配置](../os-verification-coordinator/CONFIGURATION.md)，复用已有有效上下文与授权。

## 1. 确认上下文与信任边界

1. 按[路径配置](../os-verification-coordinator/CONFIGURATION.md#路径配置)核对 OS 原始源码、QCP 与 Rocq 的实际路径（首次配置或迁移机器时按[故障排查](../os-verification-coordinator/references/troubleshooting.md)核对启动链）；目录与命名沿用[工程维护指南第 1.3 节](../os-verification-coordinator/references/project-maintenance-guide.md#13-目录命名与路径配置)。
2. 读取 `trust_base` 指向的统一 trustbase，核对本轮适用的可信契约、模型边界及工具假设。
3. 若配置了 `source_processing`，按[规则叠加原则](../os-verification-coordinator/CONFIGURATION.md#通用规则叠加原则)将用户规则与默认规则共同生效。

## 2. C 源码分析

从用户指定的目标函数/模块出发，结合当前激活配置分析真实 C 行为（已有同版本模块分析可直接复用，源码、配置或资源模型变化时补查）：

- 读取该模块在当前配置下的实现函数、相关类型、全局对象与条件编译分支；结合初始化、查询、修改、删除和回收代码，查明实际访问的 C 对象及生命周期。
- 为模块函数记录控制流与返回路径、内存读写、访问的指针与字段、函数调用、副作用、循环不变式及必要假设。
- 为理解跨模块资源使用，读取必要的外部调用者或被调用者（仅供资源分析的上下文函数直接读源码，不复制函数体，也不归入目标模块）。
- 所有分析以目标项目真实 C 源码与配置为准，不凭类型名、函数名或参考项目猜测。
- 发现 C 源码缺陷时，按[源码错误报告](../verification-report/references/reporting-guide.md#源码错误报告)主动向用户说明；经批准的修复只写入 annotated C 副本并保留原出错代码注释。

## 3. 生成验证切片与工具适配

按[源代码处理与 QCP 适配指南](references/source-processing-guide.md)在 workspace 的 annotated C 副本中完成源码切片、等价转换与 QCP 输入适配，记录原源码位置、激活配置、转换依据及适用限制。不清楚如何转换时，先参考已验证函数的转换方式，仍无先例时停止并咨询人类专家。
