# next_read 交付

四个指定 `which_implies_wit_1/2/7/8` 均已证明。Mutex、Semaphore、Event 三类队列的管理 DLL 都提供所选对象及地址唯一性。将队列头的 next 槽借出时，空链读取哨兵，非空链根据 task map 和 DLL 槽排他证明首节点是注册、对齐且挂起的任务。把该槽归还后，经三个 wand 恢复全局 `os_inv`。保留 canonical 文件、seed、规格及其他 proof spans，只修改组内分配的证明并追加后缀 helper。

精确组检查真实退出码 0，JSON `status: passed`，native 63.19 秒，复用 57 个基础 .vo。自首次工具调用至末次成功结束可核对窗口 686.86 秒，不包含最初分析。group-development 共 19 次，累计 318.66 秒。精确检查共 2 次（含失败尝试），累计 86.31 秒。曾观察到 Make 共享锁等待提示，但日志未单列精确等待或依赖刷新时间。工具窗口含证明推导、脚本编辑与检查等待，纯推导未单独计量。
