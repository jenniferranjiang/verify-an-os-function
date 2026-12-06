# Delete 参数读取的等价切片适配

原始源码 `crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/mutex.c:72`（531ac18e2）在临界区调用 `IdRemoveObj(&k_mutex_id_manager, mutex->id.id)`。本工程为单函数验证切片，依据 source-processing 指南第 2 节进行参数求值拆分，原始源码保持只读。

在 annotated_C/src/kernel/mutex/_MutexDelete.c 中，先执行 `uint16 delete_mutex_id = mutex->id.id;`，紧接着调用 `IdRemoveObj(&k_mutex_id_manager, delete_mutex_id)`。`IdNode.id` 为非 volatile 的 uint16；读取次数、字段、值及临界区位置不变。另一实参只是稳定全局对象取址，无副作用，两句之间仅添加不执行的验证注解。局部变量地址不逃逸，没有新增外部可观察写入；不改变路径、释放顺序、返回值或函数契约。

理由：ID 字段属于 store_idmanager。验证需先借出字段读取，随后用 wand 归还完整 manager，再调用原 callee。直接实参读取时 QCP 不能自动完成这个中间资源恢复。不是修改算法或修复 OS 源码缺陷。

适配由主编排在 source-processing 阶段完成；annotation owner 只负责两句之间的资源恢复注解。冻结 spec、共享 predicate 和信任基础均未改变。自检核对类型和原始调用位置；后续仍须 controller 重新生成并证明全部 VC。
