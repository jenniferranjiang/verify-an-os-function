修复 ReleaseAll 公共分支合流及循环回边的局部槽保留。循环不变量和循环头使用存在值绑定维持已初始化的 mutex 与 waiter。WHICH IMPLIES 借出优先级字段并归还全局不变量时同时保留 waiter==target，空队列字段写回保留 mutex==original.mutex_addr。合流记录当前真实值，QCP 在生成的合流义务中把对应的栈槽作为匹配 frame 消去。

旧 entail_wit_5_1_live 两个备选缺 waiter，旧 entail_wit_5_2_live 两个备选缺 mutex。新同名义务在相同分支保留原 prefix effect 和 os_inv 重组，前后两侧均不再出现单独的局部槽。相邻 entail_wit_6_1_live 到 6_4_live 对正常及 continue 边同样不要求额外局部槽，仍要求归还 next 槽和推进前缀。库 seed、函数声明与冻结规格、C 执行 token 均未变。

早期试验中仅去掉合流权限会将缺口推到回边。直接去掉循环头权限会触发 QCP 的 cannot find program variable mutex。最终改为可保留并匹配的局部值绑定，设计库检查、符号执行和生成后库检查均 exit 0 / JSON passed。此轮只涉及注解，不计入手工证明时间。
