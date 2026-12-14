原名 MutexObtain 的 holder_recheck 完成 6 个父 VC 和 6 个拆分目标。登记 VC 从成功观察续延的 assertS 取得 mutex 和任务查找关系。借出 holder 槽后通过 wand 还原全局不变量。所有者不再是缓存任务时，用合法 exstatus 替换保存全局资源并走失败抽象步。所有者相等时归还原值并走成功步骤。共享 spec、C 源码、seed 和未分配 proof 保持原文件。

最终 controller exact group-check 真实退出 0，JSON status passed。native 耗时 105.91 秒，复用 65 个基础 .vo。23 次 development 调用累计 996.00 秒，末次 exact 外层日志 106.09 秒。首次开发到暂停前最后一次已完成工具的窗口为 140.49 秒，恢复后首条工具到精确通过的窗口为 1343.44 秒，暂停区间未计入。工具窗口含编译和修改间隔，且不含首稿。在至少一次调用中观测到 Make 锁等待，日志无法单列其实际时间或纯推导时间。
