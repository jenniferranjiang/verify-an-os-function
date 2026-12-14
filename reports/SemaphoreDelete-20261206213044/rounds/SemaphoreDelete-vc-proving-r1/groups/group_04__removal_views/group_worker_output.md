# SemaphoreDelete removal views

四条顶层 VC 和五条拆分 VC 已完成。复用历史证明，从 manager frame 取出列表资源并对齐摘除节点的实际地址，借助 `retired_to_raw__retired_raw` 将退役信号量转为释放所需的存储。两个调用点共用全局 manager 地址非零的既有引理。

精确分组检查通过，耗时 80.63 秒，含构建和检查。手工推导未单独计时。
