# Mutex Stage 2 启动检查与工具阻塞

> 后续状态：用户已授权最小 controller 适配；本文记录的启动阻塞已解决，见 [适配记录](2026-12-06-02-controller-adaptation.md)。已有正式 run 进入 VC checking。以下保留当时的失败证据，不代表当前状态；函数是否 verified 仍以各 run 的 final-check 为准。

用户已在本轮明确要求证明所有 mutex 函数，作为对已提交 Stage 1 结果的实现证明授权。当前结果为 `blocked-before-init` / `not-verified`；不是 controller 已接纳的 run，也没有完成任何本轮函数证明。

## 目标与冻结输入

覆盖 mutex.c 的九个函数。mutex 目录中的 LinklistResumeAll，以及 Getter、Mutex挂起接口等按既有设计中的调用边界处理；具名特化仍须核对推导义务，不把依赖契约当成已证函数体。原正式布局为 annotated_C/src、lib 和 VC/mutex。

| 函数 | Canonical C | SHA256前12位 |
| --- | --- | --- |
| `_MutexCreate` | `annotated_C/src/kernel/mutex/_MutexCreate.c` | `63a2137f549f` |
| `KMutexCreate` | `annotated_C/src/kernel/mutex/KMutexCreate.c` | `434207283f51` |
| `_MutexDelete` | `annotated_C/src/kernel/mutex/_MutexDelete.c` | `0b137d019d1a` |
| `KMutexDelete` | `annotated_C/src/kernel/mutex/KMutexDelete.c` | `f0cecdb94b31` |
| `_MutexObtain` | `annotated_C/src/kernel/mutex/_MutexObtain.c` | `7a18a73db835` |
| `KMutexObtain` | `annotated_C/src/kernel/mutex/KMutexObtain.c` | `b7f557f1bdbb` |
| `_MutexAbandon` | `annotated_C/src/kernel/mutex/_MutexAbandon.c` | `4b14d929ffe4` |
| `KMutexAbandon` | `annotated_C/src/kernel/mutex/KMutexAbandon.c` | `7311ae0fcb2f` |
| `KMutexReleaseAllByHolder` | `annotated_C/src/kernel/mutex/KMutexReleaseAllByHolder.c` | `33980bdcea0a` |

新运行应冻结现有函数spec和导入契约，保留body annotation修改权限；不得修改已审阅契约语义以规避VC。当前lib构建检查 `make -q lib` 返回0，证明基线包含既有工作树修改，不仅是HEAD。旧MutexCreate/KMutexCreate VC存在，但尚未重新接纳为当前2.2.0及全局模型的结果。

## 实际失败

QCP源码：`/home/xinra/QualifiedCProgramming`，commit `3885d836bea73ef9a4c4b1d6a3fc783ebfec36cf`，工作树干净。已完整读取它的AGENTS、verification-orchestrator skill及四份指定workflow/CLI文档。

执行：

```sh
/home/xinra/QualifiedCProgramming/mcp/rocq-mcp/.venv/bin/python \
  /home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py \
  --main-root /home/xinra/crtos-verify init-run \
  --case MutexCreate \
  --target-c-file annotated_C/src/kernel/mutex/_MutexCreate.c \
  --target-function _MutexCreate --freeze-spec _MutexCreate \
  --formal-case-lib-policy present --max-parallel-group-workers 3
```

退出码1，错误：

```text
 target C file must exist under main-root/QCP_examples: /home/xinra/crtos-verify/annotated_C/src/kernel/mutex/_MutexCreate.c
```

初始化在创建run之前失败。未产生正式VC、未修改annotation/manual、未启动owner，不消耗函数VC证明预算；已有输入和历史运行记录保持。

## 已确认的接口不兼容

1. `controller_state.py:init_run` 固定要求 C 位于 main-root/QCP_examples，拒绝当前canonical路径。CLI未提供其他输入根参数。
2. `vc-proving/path_utils.py:target_files_for_c` 固定将目标映射到 Rocq/examples/...，逻辑前缀固定为 SimpleC.EE；不能使用本工程已有 VC/mutex 与 CRTOS_Verify.VC.mutex。
3. `symexec_tooling.py:build_symexec_plan` 要求main root同时包含QCP_examples和Rocq；`_driver_for_platform` 固定使用main-root/bin/linux/symexec，没有读取本工程toolchain中的外部QCP路径。
4. 新版controller不读取本工程 qcp-layout.json/qcp-project.json。现有后者要求arch32、little、no_crules=true和gcc预处理，但当前公共接口没有传递这些配置的参数。不能以默认规则/字节序生成文件后当作当前OS模型的VC。
5. include及strategy路径解析同样限定QCP_examples内部。仅创建一个目录别名不足以完成输入、输出、命名空间和生成参数适配；安全路径检查还明确拒绝symlink路径逃逸。

## 所需修复与恢复点

需要让controller支持外部workspace的可配置输入根、formal输出映射/逻辑前缀、外部binary和arch/endian/CRules/include/preprocessor参数，并在init、symexec、acceptance、parent与final-check全程使用同一配置；必须保留冻结spec、路径检查和实际编译门禁。

当前项目skill规定外部QCP工具/脚本只读，因此本轮没有自行修补外部controller，也没有手工改state、绕过controller或把复制到另一个目录的测试冒充canonical证明。此限制不是需要再次批准Stage 2；Stage 2授权已经收到。

工具适配完成后，从上面的init-run恢复，按controller动作先claim owner，再交handoff。依赖自底向上，每个函数证明累计150分钟上限；同一输入可复用成功工具就绪检查。

既有全局Delay窗口交接限制以及动态对象生命周期条件仍按设计/迁移报告保留，不因修好工具路径便视为证明已闭合。
