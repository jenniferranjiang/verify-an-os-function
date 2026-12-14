# KMutexObtain 查找失败与负 ID 路径

- 完成 `proof_of_KMutexObtain_entail_wit_2` 及其三个 split goals。由 ID 管理器的查询结果证明抽象查找返回 `None`，在 `current` 上执行查找，保留原后置条件，并恢复 `os_inv sg current`。
- 完成 `proof_of_KMutexObtain_return_wit_3`。负 ID 分支在 `before` 返回 `-1`，保留 `OutsideCritical sg before` 和原后置条件。
- 对照已通过检查的 `KMutexAbandon` 对应 VC，按当前 `abs_kmutex_obtain sg id msec` 与前提编号适配证明。当前 QCP `group-check` 退出码为 0，JSON 状态为 `passed`。
- 本次一次通过的检查中，外部计时记录 42.65 秒墙钟、35.15 秒用户态 CPU、7.38 秒系统态 CPU。控制器 JSON 记录 42.947873 秒。检查时间包含编译与环境开销，纯证明编写时间未单独测得。
