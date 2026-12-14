# 历史证明复用

两条定时等待 VC 沿用迁移前证明的状态选择和资源恢复方法。以 `st_after` 作为 delay 安装成功后的状态，再用生成前提中的重组蕴含恢复 `os_inv`。

旧 `semaphore_obtain_effect` 和调度后包装已换成 `ObtainWait` 转移与显式 checked continuation。现在使用 `semaphore_obtain_wait`、`task_atomic_cmd_intro` 和 `semaphore_obtain_status_continuation` 证明该路径。
