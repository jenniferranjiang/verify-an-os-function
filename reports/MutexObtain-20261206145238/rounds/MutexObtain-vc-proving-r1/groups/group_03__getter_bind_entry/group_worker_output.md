原名 `MutexObtain` 的 `getter_bind_entry` 组已完成。getter 调用前用 `wp_bind` 和 `wp_conseq` 将取得操作拆为 getter 与指定续延。getter 返回后用 `wp_ret` 和状态集合等式恢复续延。进入临界区时用 `wp_assertS` 取出已锁定状态的入口条件，再从 `os_inv` 得到已发布 mutex 和缓存任务的查找见证。仅修改四个分配的 proof spans，没有增加辅助库声明。

精确 group-check 实际退出 0，JSON status 为 passed。四次精确调用累计 134.82 秒，含三次开发修正所用的失败检查。首次工具调用至最后完成实历 177.41 秒，未含首稿。末次 native 检查 38.47 秒。本组未观察到 Make 锁或基础库重建提示，日志未独立计量手工推导和编写、工具内依赖刷新与 Coq 进程耗时。
