新增一条 Import Coq 注解，将本 case 的正式辅助库纳入生成证明的 prelude。上轮局部前缀组合 helper 已在组库独立编译，当前生成的手工证明文件会导入此库，可由新证明组复用。

目标 C 相对 r3 只增加该导入注解，冻结规格、执行语句、其他已有导入及库 seed 未变。生成的 goal、auto、manual 均只多一条 library Require Import，goal_check 逐字节不变。两条 prefix_commit VC 的声明与历史组相同，补齐的是可见性依赖。

设计库检查、符号执行及生成后库检查均真实 exit 0 / JSON passed。本轮仅处理注解依赖，不计纯证明时间。
