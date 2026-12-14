三个主 VC 均已通过 exact group-check（exit 0 / JSON passed，复用 62 个基础对象）。先以资源选中 semaphore/mutex/event 的真实队列头，借用头的 next 槽，并保留挂起描述符、对齐和完整 os_inv 恢复 wand。所有新增引理使用本组后缀；C、规格和原辅助库初始内容不变。

8 次开发检查累计 139.97 秒；最终精确检查日志 58.03 秒（native 57.99 秒，为同一次）。上述为工具时间，未单独计量纯推导或依赖刷新。
