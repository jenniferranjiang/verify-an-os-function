# `empty_payload` 组证明结果

`KMutexReleaseAllByHolder_which_implies_wit_18` 及其两个拆分目标 `split_goal_1`、`split_goal_spatial` 已用 `Qed` 完成，最终 `group-check` 退出码为 0，JSON 状态为 `passed`。

- `split_goal_1` 从等待节点映射为空推出原等待队列为空。
- `split_goal_spatial` 恢复 pending DLL 的 `os_inv`，取出 `val`、`holder` 和 `origin_prio`，并证明写入 16 位截断的加一值、空持有者和优先级 255 后能恢复指定的全局不变量。管理序列中记录的位置、地址、ID 和等待节点归属保持一致。
- 顶层用 `aggressive_pre_process` 和两个对应的 `Goal_apply` 合并子目标。

计时来自本组 `tool_calls.jsonl`。6 次开发检查共 337.60 秒，首次通过的组检查耗时 95.88 秒，最终稿的组检查耗时 79.53 秒。从首个开发检查启动到最终检查结束经过 642.09 秒，包含等待及证明修改时间。人工推导没有独立计时。
