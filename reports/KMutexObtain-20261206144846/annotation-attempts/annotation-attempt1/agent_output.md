# KMutexObtain annotation r1

采用 KMutexAbandon 的已验收 ID 查询资源切分。进入临界区后从 os_inv 借出 mutex ID manager，保留恢复 wand。查询未命中时，恢复全局资源并保留 -ERROR 的抽象结果。命中时，将返回的 IdNode 与当前对象、地址对齐和现有抽象查询结果关联，再把同一 msec 与 _MutexObtain 续延交给已选择的非空规格。未新增模型定义或专用库，原冻结契约保持逐字不变，去掉注释和空白后的 C 字符流与开始时一致。

依交接运行 formal-case-lib-design（absent，exit 0 / JSON passed / skipped）和原名 symexec（exit 0 / JSON passed）。原名 goal、proof_auto、proof_manual 和 goal_check 已由 controller 发布，包含 7 个手工主义务、11 个拆分及 22 个自动声明。case lib absent 无后续库检查。本交付是注解与生成阶段，未计入纯证明时间。
