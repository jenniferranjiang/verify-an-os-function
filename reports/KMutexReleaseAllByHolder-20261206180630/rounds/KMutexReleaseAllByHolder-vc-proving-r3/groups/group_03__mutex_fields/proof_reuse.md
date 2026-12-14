# 证明复用

从已验证的 `VC/mutex/MutexAbandon_lib.v` 改写了 DLL 字段借还、holder 字段、计数更新、mutex ID 管理器、world well-formedness 和 task frame 引理。以当前 ReleaseAllByHolder 的 VC 和列表前缀为参数，用本组独有的 `__mutex_fields` 后缀重新验证。检查了上一轮与 annotation 快照，本组的 VC 没有可直接移植的已完成证明。
