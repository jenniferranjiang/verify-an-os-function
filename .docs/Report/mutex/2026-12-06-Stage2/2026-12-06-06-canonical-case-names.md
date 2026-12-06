# Mutex 原名输出

使用原有 case 名称直接生成 `VC/mutex/` 的文件。`MutexCreate`、`MutexDelete`、`MutexObtain`、`MutexAbandon` 的原名注解均已由 controller 接纳。四组生成文件与相应 `220` 版本对齐模块名后逐字一致。迁移前的 Create 文件备份在 `/tmp/crtos-mutex-case-backup-vs1uqcho`，此前分组证明留在原有 run 的工作目录，可供原名任务复用并复检。

`MutexCreate_lib.v` 目前只有三行初始化导入。当前生成文件使用 `lib/mutex/KMutexCreate.v` 中的契约以及 `lib/common/CrtosInv.v` 中的 frame、发布和 manager 引理。Delete、Obtain、Abandon 的 case 库保存各自注解需要的专用定义，并由对应的 C 切片导入原名模块。

`MutexCreate-20261206144844` 与 `KMutexCreate-20261206144845` 已分别通过独立 final-check，均为 `done`。底层 Create 的四个手工组覆盖 13 个主目标及 23 个拆分目标，涉及分配布局、打开不变量、发布对象和失败返回。wrapper 使用已核对的底层契约，原生生成三条自动 VC。两者按项目口径保留原生 auto 文件。剩余 mutex 目标仍需完成证明。

`VC/` 已清理所有 `220` 文件。当前 C 导入、Makefile 和 _CoqProject 均使用原名。迁出文件仍在 `/tmp/crtos-mutex-case-backup-vs1uqcho`，旧 run 的报告与独立分组证明保留用于追溯。

`MutexDelete-20261206145237` 的 12 个手工义务已通过 final-check，状态为 `done`。结果依赖 `LinklistResumeAll` 的具名契约，后者的函数体验证仍单独进行。删除证明覆盖锁后提取空等待链、借用并归还 ID 槽、摘下 manager 与全局链表中的对象、最后把私有对象交给释放接口。

`KMutexDelete-20261206144845` 的 7 个手工义务及 11 个子目标也通过 final-check，状态为 `done`。证明覆盖负 ID 提前返回、查询未命中和命中后用对象指针调用 `_MutexDelete`。对应的新原名 case 不需要专用 lib。

`MutexAbandon-20261206145238` 与 `KMutexAbandon-20261206144846` 分别以 27、7 个手工主义务通过 final-check，均为 `done`。底层证明覆盖非持有者错误、递归释放、空等待释放、队首交接与调度。队首交接路径使用共享 `LinklistResume` 的契约，后者的实现证明单独进行。`LinklistResumeAll-20261206154952` 的 32 个手工主义务已通过 final-check，覆盖通用已发布等待队列及 mutex 具名特化。其结果补上 `_MutexDelete` 所用的批量唤醒接口验证。

共享依赖 `LinklistResume-20261206184526` 的 24 个手工义务和 12 个拆分目标也已通过 final-check，状态为 `done`。证明覆盖队首槽和已注册 ID 槽的借还、唤醒返回，以及从通用契约到 mutex 和 semaphore 队首特化的推导。由此补上 Abandon 调用的共享函数体与具名接口义务。
