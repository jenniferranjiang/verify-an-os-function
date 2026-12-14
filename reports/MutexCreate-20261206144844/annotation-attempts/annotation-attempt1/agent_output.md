# 原名 MutexCreate 注解交付

保留已冻结的函数契约和既有 body annotation。规格使用 abs_mutex_create，覆盖分配失败、ID 获取失败和初始 mutex 成功发布，不增加状态假设。函数没有循环。共享定义直接由 CRTOS_Verify.lib.mutex.KMutexCreate 及其依赖提供，当前 case 库只有已初始化的三行导入。

按控制器依次执行 formal-case-lib-design、symexec、formal-case-lib，退出码均为 0，JSON status 均为 passed。生成器覆盖原名的四个文件。将历史 220 生成文件的模块名规范化为原名后，四个文件各自字节一致。13 个 manual 主 VC 待证明，原生 auto 有 37 个 Admitted，按 handoff 验收。未手改生成文件，无失败 VC 比较。
