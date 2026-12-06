# QCP 2.2.0 annotated C 迁移记录

本轮完成当前 annotated C 的前端兼容迁移和 MCP 重连；状态为 `frontend-compatible`，函数实现证明状态为 `not-verified`。没有运行正式 VC 生成、manual proof 或 final-check。

## 基线与范围

- 修改前工程提交：`8455adb6`，已推送 `origin/main`。该提交保存上一轮工具链路径迁移。
- QCP：`/home/xinra/QualifiedCProgramming`，提交 `3885d836`，配套 2.2.0 Linux binary；Coq 工具链沿用 `pv-bench-8.20.1`。
- 输入：`annotated_C/src` 中全部 45 个包含 QCP annotation 的 C 编译单元，以及 `annotated_C/strategy` 中 37 个策略文件。
- `memory/byte_manage.c` 无 QCP annotation，仍为未适配代码；前端检查在 `xs_mutex.h` 的 `TaskDescriptor` 前置声明处失败。本轮没有改变 allocator 行为或新建其规格。
- trustbase SHA256：`71ece245e0b1dfbb51b3cdba661b94163430a50c8fde356102f002a0c0d81f74`。本轮不改变 TB-API、PC-002、TB-MODEL、TB-TOOL，不增加可信契约或公理。

## 迁移内容与审阅

1. 5 处多态调用将尾部 `; A = T` 改为 `where (spec) {A = T}`，保留原值实参。
2. ID/list 的 9 个实现文件引用头文件已声明的同名契约，消除新版拒绝的重复规格。原契约与公共声明逐块比对相同；`NULL_PTR` 与 `0` 等价。`IdRemoveObj` 保留 high/low 两个实现选择。
3. 4 个 Monad 声明头为相同 printing alias 增加逐别名 include guard；目标仍为 `MonadErr.M`、`monadesafe_lib.safeExec`、`MonadErr.ret`。`semaphore_create_logic.h` 的逻辑 `ALIGN_SIZE` 仅在没有 C 宏时声明。
4. 4 处调用保留原具名 callee spec，移除 `sg = sg` 的显式赋值。调用者的 null 规格没有 `sg`，新版会检查该作用域；非空路径中 callee 的 `sg` 由原 Require/Ensure 匹配实例化。实例化效果仍需后续符号执行验证。
5. `_MutexDelete.c` 与 `_SemaphoreDeleteOC.c` 的 IdNode 退出资源改用显式 `field_addr`/`store`，避免 `IdNode.id` 与 `TaskDescriptor.id` 同名字段被解析为错误 record 类型。uint16 对应 unsigned short；两个 link 指针仍指向同一自环地址。
6. 13 个策略文件的 80 处 `PTR(T)` 改为 `PTR`，其余规则文本不变。没有把项目自定义 uchar/string 规则替换为未经核对的 builtin 规则。

主 agent 自检及独立 AI 只读复核均未发现本轮兼容改写削弱契约。17 个变更 `.c` 去除注释后的 C token 序列与基线完全一致。此结论只覆盖迁移差异，不等同于完整 predicate/spec 或实现正确性审阅。

## 检查结果

- 45/45 个 annotated C 通过 `symexec --syntax-only`（解析、elaboration、类型检查）；初始为 25/45。
- `dll.strategies`、`node_self_linked.strategies`、`uchar_array.strategies` 共 3 个通过 `StrategyCheck --syntax-only`。这是前端检查，未生成或证明策略 soundness。
- 其余 34 个策略缺少所 include 的项目头文件；当前 C 仅显式加载两个链表文件使用的 `node_self_linked.strategies`。缺失清单见下表。
- Codex 两个 MCP 配置保留 `launch-mcp` 启动器，并显式绑定新仓库的 `PYTHONPATH` / `QCP_MCP_BIN`。通过本机 `config/mcpServer/reload` 重载后，当前会话 `rocq_diag` 实际返回服务版本 `0.3.0`；QCP 诊断样例加载、符号执行（schema_version 1，status proved）和关闭成功。诊断样例不是 CRTOS 证明。
- 未修改 `lib/`、策略 soundness 手工证明或函数 VC manual proof；三类有效 Rocq 代码行新增/删除/净变化均为 0。正式 VC 和已有证明未刷新，不应沿用旧结果宣称新版已验证。

复现前端检查（在工程根运行；`FILE` 为当前源文件或策略文件）：

```sh
../QualifiedCProgramming/bin/linux/symexec --syntax-only \
  --no-coq-gen --no-lean-gen --no-strategy-gen \
  -Iannotated_C/src/include -Iannotated_C/src/headers -Iannotated_C/src "$FILE"
# 对 .strategies 使用相同参数，将 symexec 替换为 StrategyCheck。
```

检查工具有时在 fatal error 后返回 0，验收同时检查退出码、诊断文本；策略还须出现 `Finish Strategies Parsing`。

## 未接入策略的缺失输入

| 策略 | 缺失头文件 |
| --- | --- |
| `access_exstatus_oc_views.strategies` | `access_exstatus_oc_views.h` |
| `access_exstatus_view.strategies` | `access_exstatus_view.h` |
| `bitmap_views.strategies` | `bitmap_views_strategy.h` |
| `critical_task_view.strategies` | `critical_task_view.h` |
| `critical_views.strategies` | `critical_views_strategy.h` |
| `delay_set_views.strategies` | `delay_set_views.h` |
| `delay_views.strategies` | `delay_views_strategy.h` |
| `isr_count_view.strategies` | `isr_count_view_strategy.h` |
| `ktask_delay_views.strategies` | `ktask_delay_views.h` |
| `ready_cache.strategies` | `ready_cache_strategy.h` |
| `ready_init.strategies` | `ready_init_strategy.h` |
| `ready_views.strategies` | `ready_views_strategy.h` |
| `sched_source_views.strategies` | `sched_source_views.h` |
| `startup_views.strategies` | `startup_views_strategy.h` |
| `string_literal_view.strategies` | `string_literal_view.h` |
| `suspend_sched_views.strategies` | `suspend_sched_views.h` |
| `suspend_views.strategies` | `suspend_views.h` |
| `task_base_info.strategies` | `task_base_info_strategy.h` |
| `task_create.strategies` | `task_create_strategy.h` |
| `task_delete_views.strategies` | `task_delete_views.h` |
| `task_descriptor_status.strategies` | `task_descriptor_status.h` |
| `task_exstatus_view.strategies` | `task_exstatus_view.h` |
| `task_id_view.strategies` | `task_id_view.h` |
| `task_list_read.strategies` | `task_list_read.h` |
| `task_name_view.strategies` | `task_name_view.h` |
| `task_registered_id.strategies` | `task_registered_id.h` |
| `task_sched_member.strategies` | `task_sched_member_strategy.h` |
| `task_sched_view.strategies` | `task_sched_view.h` |
| `task_stat_view.strategies` | `task_stat_view.h` |
| `task_status.strategies` | `ktask_set_status.h` |
| `task_status_oc_views.strategies` | `task_status_oc_views.h` |
| `timeout_views.strategies` | `timeout_views.h` |
| `wakeup_views.strategies` | `wakeup_views.h` |
| `zombie_views.strategies` | `zombie_views.h` |

以上输入闭包缺失属于既有状态。未伪造声明、未声称全部策略可用。后续恢复这些策略时需找回实际定义并验证 soundness；本轮停在前端迁移阶段。
