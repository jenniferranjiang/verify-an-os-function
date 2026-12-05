# QCP / Rocq MCP 运行环境

根目录使用参考 `vrtos` 编写的手写 Makefile，直接调用 `coqdep` / `coqc`，
不再用 `coq_makefile` 生成构建规则。修改文件清单或逻辑路径时编辑根 `Makefile`
中的 `lib_FILES`、`VC_code_proof_FILES` 和 `COQ_FLAG`；构建会同步生成编辑器和
MCP 使用的 `_CoqProject`，并自动更新 `.depend`，支持并行和单文件依赖构建。

```sh
make lib -j2                  # 编译共享库
make VC/dataqueue/InitDataqueue_goal.vo  # 编译指定目标及其依赖
make -j2                      # 编译全部已登记的库和 VC
make depend                   # 更新依赖
make print-env                # 检查工具链
make coq_clean                # 清理编译产物，保留证明源码
```

`make -f Makefile.coq` 兼容旧命令，统一使用根 Makefile 的规则。
默认通过 `tools/rocq/launch-mcp run` 使用 `toolchain.json` 中的环境。
全量构建包含归档 VC；它们的既有兼容错误仍需单独处理，编译通过也不表示
含有占位证明的文件已经完成验证。

`launch-mcp rocq` 和 `launch-mcp qcp` 都启动
`/home/xinra/QualifiedCProgramming/mcp/` 中的服务。`toolchain.json` 是唯一的环境选择入口；
`coqc` 适配器读取当前工程的 `_RocqProject` / `_CoqProject`，不固定到某个 trial。

QCP 已迁移到 `QualifiedCProgramming` 的 2.2.0 版本。启动器通过
`QCP_MCP_BIN` 直接指定新仓库的 `bin/linux/mcp`；符号执行预检使用
`bin/linux/symexec`。首次安装或更新新库后，用同一工具链构建源目录旁的产物，
以匹配本工程的 `SL_DIR` 和编辑器映射：

```sh
tools/rocq/launch-mcp run make -C ../QualifiedCProgramming/Rocq -j4 core
```

已有 CRTOS `.vo` 需要按依赖重新编译；路径迁移和工具检查不代表旧 VC 已通过新版验证。

2026-12-05 迁移检查：上游提交 `3885d836`，Linux binary SHA256
`43b6b1048120838b898530634190eaa8fad148609c91c469079f2b7ec7ce4106`。
核心库 `make core`、QCP MCP 加载/符号执行/关闭、生成的 smoke VC 编译、
Rocq MCP `Check Nat.add.` 查询及本工程 `StructFieldOffsetAxiom.vo` 构建均通过。
本次未重跑全部 CRTOS 证明。已连接的客户端需重新连接 MCP 才会使用新服务。

迁移前已有 QCP/CRTOS `.vo` 对应 `pv-bench-8.20.1` 中的 **确切 Coq core/stdlib 构建**。
这个 switch 的名称是历史遗留，不表示使用 pvbench 的 MCP 服务。
新建的 `qcp-rocq-8.20.1` 虽然同为 Coq 8.20.1 / OCaml 4.14.2，仍不能加载这些对象，
因此没有用于当前证明。不能仅凭版本相同换掉工具链。

当前 `pet/coq-lsp` 从 coq-lsp 0.2.5+8.20 release 源码构建到 `.local/bin/`，
与现有 Coq core 链接；没有覆盖 default switch 或原有证明库。
构建使用上游支持的 Coq interruption 后端，未安装可触发 Coq 重建的可选 `memprof-limits`。
`.local/build.json` 记录来源、构建命令和源码/二进制哈希；`.local/build.log` 保存构建输出。

重建前先审查依赖安装计划，确认不会重建 Coq/OCaml 或替换已有库：

```sh
opam install --switch=pv-bench-8.20.1 cmdliner yojson uri dune-build-info tyxml menhir \
  ppx_inline_test ppx_deriving ppx_deriving_yojson ppx_import sexplib \
  ppx_sexp_conv ppx_compare ppx_hash --show-actions
```

确认仅补齐所需依赖后安装，再将解包的对应 release 源码交给
`python3 tools/rocq/build-backend.py --source <source-directory>`。
脚本拒绝覆盖现有 `.local/source`；需先检查并归档旧构建。构建成功仍不等于工具验收通过。

使用 QCP 目录中 rocq-mcp 的 venv Python 执行预检，输出必须是新的工作区目录：

```sh
PYTHON=/home/xinra/QualifiedCProgramming/mcp/rocq-mcp/.venv/bin/python
$PYTHON tools/rocq/check-qcp.py \
  --project ksemaphoredelete-trial-261025-1/_CoqProject \
  --output .docs/checks/qcp-smoke-<run>
$PYTHON tools/rocq/check-interactive.py \
  --trial ksemaphoredelete-trial-261025-1 --case SemaphoreDelete \
  --output .docs/checks/rocq-interactive-<run>
```

`check-interactive.py` 当前代表性 lemma 使用 CRTOS 的 `os_inv`，适用于本工程；
换项目需选择对应 predicate。检查真实 case lib/goal 的构建、项目 symbol 查询、
`rocq_start → rocq_check → rocq_step_multi → rocq_check → Qed` 和完整文件编译。
候选中故意包含一个错误 tactic，验证后端确实在检查当前目标。
`check-qcp.py` 检查 QCP parser/symbolic 以及生成 goal 文件编译；生成 proof 模板不算已证明。

两个预检启动独立 MCP 服务，成功不代表 IDE 已有连接已经切换。
Codex 配置中的两个服务分别使用 `launch-mcp` 加 `rocq` / `qcp` 参数，修改后须重启客户端连接。
本环境的执行沙箱曾使 stdio 握手停滞，正常本地进程测试可通过；若复现，应记录运输层失败，
在允许的正常本地执行环境测试，不把停滞误报为证明通过或继续目标证明。

正式门禁见 [实现证明的工具就绪条件](../../.agents/skills/vc-proof/references/implementation-and-validation-guide.md#证明前的工具就绪条件)。
预检失败时先修环境；配置、工具或依赖变化后须重新验收。
