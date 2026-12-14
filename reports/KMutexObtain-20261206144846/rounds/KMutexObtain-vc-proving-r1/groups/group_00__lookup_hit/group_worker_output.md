# KMutexObtain · lookup_hit

完成 `proof_of_KMutexObtain_entail_wit_3`、`proof_of_KMutexObtain_entail_wit_4` 及后者的三个 split goals。ID manager 查询命中后定位唯一的 mutex，恢复全局不变式，并从链表资源导出地址对齐。成功查询的精化通过 weakest precondition 的 bind 规则保留了 `msec`、后置条件 `X` 和当前状态。顶层预处理已消解 guarantee 自反目标，余下两个分支使用各自的 split lemma。

本组 exact group-check 退出码为 0，JSON 为 `passed`。证明编写和诊断的可分辨墙钟约 34 秒（20:30:59 至 20:32:19，扣除预检命令用时，未计先导阅读）。初次结构检查、初次 Rocq 检查和最终复查分别为 0.32 秒、45.59 秒和 50.35 秒。最终复查包含 Make 依赖锁等待，锁等待和 Rocq 内核耗时未单独计量。
