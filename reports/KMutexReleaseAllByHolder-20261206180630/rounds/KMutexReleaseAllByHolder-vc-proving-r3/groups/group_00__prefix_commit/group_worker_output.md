# prefix_commit

两条 VC 均已证明。Rocq 的精确检查 `group-check` 通过，退出码为 0。

- `proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live` 用被唤醒链表的队首、后状态中的全局不变量以及对象与队列的唯一性，将当前 mutex 的结果接到循环前缀。证明了 mutex 列表、ready vector、任务描述符和 delay list 的同步变化。
- `proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live` 证明无等待者的目标 mutex 更新可以接到循环前缀。

22 次 `group-development` 累计运行 379.725 秒，最终 `group-check` 运行 38.622 秒。从第一次开发检查开始到最终检查完成约 15 分 20 秒。检查耗时包含失败重试与依赖构建，手工构思和编辑没有独立计时。
