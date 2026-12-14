# SemaphoreDelete lookup views

四条顶层 VC 和五条拆分 VC 已完成。复用历史的 ID manager 和查找分支证明，按当前的范围及临界区观察补足 lookup miss 的 `safeExec` 延续。Lookup hit 从实际 bucket 视图取得命中的信号量并归还全局不变量。等待链清空后重新定位保留原 ID、地址和值的信号量，从当前列表成员关系推出查找命中并借出 manager 资源。

精确分组检查通过，耗时 85.82 秒，含构建和检查。手工推导未单独计时。
