原名 `MutexDelete` 的 `resume_then_lock` 组完成四条手工 VC。

- 用现有 abstract execution 的 bind 弱前置条件给批量唤醒选择后续条件，返回后保留同一观察状态集合和删除续延。
- 第二次加锁后从 `assertS` 安全性取得 detach entry，在原有 `os_inv` 上抽出空 pending 证据，并按查找结果拆分 mutex 列表。
- 具名 `LinklistResumeAll` 特化选择 `ResumeMutex p`，前置保留同一个锁外资源，后置 wand 两侧取同一个状态 witness。

没有新增 helper，只编辑分配的 proof spans。Controller exact group-check 退出码 0 且 JSON 状态为 passed。

`group-development` 的 3 次工具调用实测合计 119.60 秒（包含该检查的依赖/编译）。
`group-check` 的 1 次工具调用实测合计 36.27 秒（包含该检查的依赖/编译）。此次工具 stdout 未报告共享锁等待或共享依赖重建，无单独计时。没有独立测量人工证明推导时间。
