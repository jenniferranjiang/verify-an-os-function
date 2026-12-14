仅补 ReleaseAll case library seed 的模型依赖和记号。保留已有 seed 三行，增加 VCPrelude、Mem/SeparationLogic/IntLib/CNotation、logic Interface、共享 KMutexReleaseAllByHolder 与 MutexRuntime 导入，及 DLL/KTaskCNotation 与 sac 作用域。没有添加事实、定义或公理。

prefix_commit 组的历史报错是 standalone seed 缺少项目模型环境，导致即使完全限定的 StableGlobalState 也无法 elaboration。补依赖后设计检查及生成后 standalone case library 编译已通过。两条 r1:prefix_commit 失败来源的当前新 manual 声明文字仍与历史组声明相同。C 及四个正式生成文件与 r2 的 after 快照逐字节一致，本轮处理的是依赖缺口，未改写或宣称完成这两个 entailment。

设计库检查、符号执行、生成后库检查均真实 exit 0 / JSON passed。生成后检查用时 67.421591s，看到至少 60s 共享 Make 锁等待。此轮为注解依赖修复，不计入纯证明时间。
