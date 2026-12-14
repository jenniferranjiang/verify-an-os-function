# KMutexAbandon annotation r1

借出并恢复 mutex ID manager。命中时补出当前列表找到的对象、地址对齐和抽象操作的后续，解锁后直接转发底层返回值。未命中分支在恢复全局资源的同时保留 -ERROR 的抽象结果。类型和字段引用复用现有共享库，无新增 case lib。与同项目 KMutexDelete 查询桥对应，abandon 的整数结果依据现有抽象程序保留。C 执行语句与 frozen contracts 和快照一致。

依 handoff 实际执行 formal-case-lib-design（absent，exit 0，JSON passed）与原名 symexec（exit 0，JSON passed），发布四个原名生成文件。生成 7 个手工父义务、11 个拆分目标和 22 个自动声明。纯证明时间不计入本注解工作。
