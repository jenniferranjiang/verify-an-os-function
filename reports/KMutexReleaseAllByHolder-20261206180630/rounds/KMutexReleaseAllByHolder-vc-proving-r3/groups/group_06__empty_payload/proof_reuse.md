# 证明复用

参考 `VC/mutex/MutexAbandon_lib.v` 的 `triple_dllseg__empty_or_recursive` 和 `triple_os_borrow__empty_or_recursive`。本组 VC 已给出管理链表的准确分段，因此证明按前缀归纳定位记录。三个字段的写回仍通过分离逻辑蕴涵恢复 `os_inv`。

`VC/mutex/MutexAbandon_proof_manual.v` 的 `proof_of__MutexAbandon_which_implies_wit_16` 提供了空等待队列及 pending DLL 恢复的证明结构。
