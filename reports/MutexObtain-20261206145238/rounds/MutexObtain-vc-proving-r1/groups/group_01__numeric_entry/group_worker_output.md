原名 `MutexObtain` 的 `numeric_entry` 共 6 个主 VC 与 6 个 split，精确 group-check 退出 0、JSON passed。各 split 用原生常量定义化简 `NULL_PTR`、`KOK`、`INVALID`；各父目标仅分派至相应 split。未新增 helper，未改 case lib 或规格。

两次精确检查累计 54.79 秒（初次因多余 tactic 失败，末次外层工具记录 31.69 秒，native JSON 报告 31.64 秒并复用 65 个基础 .vo）。未观察到 Make 锁等待或基础依赖重建心跳。首次工具启动至末次退出是 61.61 秒，含两次检查及修正间隔，未含首轮脚本推导与编写。控制器未单列依赖刷新与 Coq 内部用时，无法以这些窗口直接给出纯推导时间。
