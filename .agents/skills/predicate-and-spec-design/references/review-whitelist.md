# 默认审阅白名单

本文件随 skill 维护，与用户 `review_whitelist` 按[用户审阅白名单](../../os-verification-coordinator/CONFIGURATION.md#用户审阅白名单)规则叠加生效。

## 001：assertS 描述临界区观察条件

本条对应历史编号 PC-001，沿用既有用户授权，统一维护该审阅例外的建模含义、使用边界及结论限制。具体函数的实现证明状态以各自报告为准。

- **适用范围**：非 SMP OS 验证沿用 `Rely=True` 的共享 critical protocol，抽象程序使用原生 `assertS` 检查随后进入临界区可能观察到的 global state 应满足的条件，并由 `safeExec` 承担该 checked 条件（形如对候选观察集合中每个 `observed`，要求 `os_inv sg observed` 蕴含目标对象存在、pending 为空等操作条件）。
- **豁免内容**：项目接受此建模妥协（宽松 rely 使候选观察集合可能成为全集，检查比实际执行轨迹更强）。Reviewer 不得仅因无法从正常调用的实际入口状态或轨迹限制建立上述全称条件，或尚未给出其在正常调用上的可满足性/非真空性依据而阻塞审阅；也不得要求仅为消除此问题而修改现有 rely/Lock 契约或把对象 witness 加回公开接口。该例外不等于证明真实调用可行。
- **使用边界**：允许使用 `assertS` 不表示可把所有证明所需假设都塞进 entry：
  - entry 只保留必要的入口运行条件；若能由已有运行上下文推出，则连该 `assertS` 一并去掉。
  - 已有 predicate、不变量和运行上下文能推出的事实，以及函数内部设置状态、调用 suspend 等操作应建立的条件，须通过推导或 callee 效果获得，不能改成调用者对所有后继状态承担的假设；缺少引理或上下文表达时应补齐依据与证明义务。
  - 本条仅针对候选临界区观察 `observed` 的全称量化，不授权预先要求所有内部执行后态满足条件。
- **与任务入口 Lock 保证的衔接**：任务执行上下文中的 Lock 入口保证见[Predicate 指南第 5.2 节](predicate-lemma-design-guide.md#52-asserts-条件的来源与检查时点)。适用的可信 Lock 契约优先于上述“不要求修改 Lock”的默认约定；Lock 已提供的入口事实不再重复作为调用者的 `assertS` 义务。
