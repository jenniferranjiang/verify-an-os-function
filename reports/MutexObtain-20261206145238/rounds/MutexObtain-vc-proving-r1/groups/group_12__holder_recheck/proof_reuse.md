从已通过终检的原名 `VC/mutex/LinklistResumeAll_lib.v` 改写 DLL payload 借取、按地址查找成员及 `exstatus` 借出和恢复证明。当前组不导入其他 case，改写后的证明均带 `__holder_recheck` 后缀，用显式 C 地址与断言 scope 适配当前 seed。其他三条抽象执行和登记引理由当前 MutexObtain 契约推导。
