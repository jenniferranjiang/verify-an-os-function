原名 `_MutexObtain` 的 rollback 五个父 VC 与五个 split 均已通过指定 exact group-check，命令 exit 0 且 JSON status passed。失败的延时操作保持原态，随后从 ID manager 借出并归还任务 ID 槽。依据 wakeup 步的任务映射更新取得 descriptor，写回失败状态后恢复全局不变量，并将该执行与冻结规格中的失败分支对应。

末次原生检查 75.81 秒，复用 65 个基础对象。工具日志记录 10 次 development 调用，累计 404.68 秒，一次 debug 57.50 秒，末次 exact 调用 75.97 秒。首个开发调用至通过结束 863.18 秒，未含初稿。首轮观察到共享 Make 锁等待，日志未单列等待、依赖刷新和实际 Coq 编译，无法从这些数值独立测得纯推导时间。
