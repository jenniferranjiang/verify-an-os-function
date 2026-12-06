# 环境、构建与编辑器故障排查

仅在首次配置、迁移机器、更换工具链，或遇到构建/编辑器报错时查阅本文件。

## 1. 构建入口中的本机路径绑定

首次配置或迁移机器时，沿 `Makefile → 启动脚本 → 工具链配置` 检查实际调用链。`which coqc` 只说明当前 shell 的选择，不能证明构建使用了同一编译器。重点核对 `OPAM_EXEC`、`COQBIN`、`SL_DIR`、QCP 路径、opam root/switch 以及脚本重设的 `PATH`（例如 `tools/rocq/toolchain.json` 可能仍指向原机器用户目录）。

- Agent 可增量修改 workspace 内的 `CONFIGURE`、`Makefile`、启动脚本及工具链配置使其使用已确认的实际路径（优先复用已有配置入口，不强制改格式；若启动脚本写死原机器路径须改脚本或生效配置，而非只在 `CONFIGURE` 填未被读取的值；用户明确要求不动的本地配置保持原样并说明仍需配置的位置）。
- 修改后，通过实际构建入口核对 `coqc`、`coqdep` 的路径和版本，并编译本轮所需的最小目标及依赖；完成后报告修改过的配置文件、实际工具路径与检查结果。
- 普通编译若被启动脚本中无关的 MCP 后端检查阻塞，可将工具检查按用途拆分（构建检查编译工具，服务启动检查后端），保留真实依赖检查。
- 更换工具链后核对 QCP 库及已有 `.vo` 的二进制兼容性，按需重编译受影响依赖，不因版本号相同就认定兼容。

## 2. 常见 Rocq / QCP 编译错误

- `makes inconsistent assumptions`：混用了新旧 `.vo`。核对依赖并按依赖顺序重编译失效目标，保留重建后的 `.vo`，不无差别清缓存。
- `Cannot find a physical path`：多由 `_CoqProject`/编辑器映射不一致或依赖 `.vo` 缺失导致，先核对逻辑路径与编译产物。
- **QCP 接口变更**：当前 QCP 使用 `valid_object` 等新接口，不再使用 `isvalidptr_*`、`store_2byte`/`store_4byte` 和 `sizeof_front_end_type_of_ptr_size`。
- **临时文件**：`rocq_mcp_cache_*.v` 是临时文件，不加入构建。

## 3. 编辑器（VsRocq）适配

编辑器应使用根 `_CoqProject` 的同一组映射。项目已有 Coq 8.18–8.20 / VsRocq 未自动采用工程映射的情况：

- 遇到该环境时，将根配置中的全局 `lib`、`VC` 与外部库映射同步到根 `.vscode/settings.json` 的 `vsrocq.args`，并确保 `"*.v": "rocq"`，不为单个任务另建项目配置。
- 使用已解析并确认存在的绝对路径，不依赖 `vsrocq.args` 对 `${workspaceFolder}` 的展开。修改根配置时同步受影响的编辑器映射，不把多个物理目录映射到同一逻辑前缀来隐式替换定义。
- Coq/VsRocq 升级后实测局部项目和路径变量是否生效，再决定是否继续使用此适配；不要仅凭版本号推断编辑器行为。

## 4. 新版 QCP controller 的工程布局与配置适配

升级或切换外部 QCP 仓库后，其外围 `.agents/scripts/`（`controller.py` 等）可能默认写死 `QCP_examples/<collection>/...` 路径限制，而拒绝本工程的 `annotated_C/` 与 `VC/<module>/` 布局，或调用 `symexec` 时未读取 workspace 根目录的 `qcp-project.json`（如 `arch: 32`、`endian: "little"`、`no_crules: true`、`preprocessor: "gcc"`）与 `qcp-layout.json`（如 `module_vc_layout: true`）。

遇到此类不兼容时按以下原则处理：
- **禁止绕过或污染工程**：不得为迁就 controller 而在本工程新建假的 `QCP_examples/` 目录、搬迁 `annotated_C/` 或 `VC/` 文件，也不得在缺失 `little-endian`、`no_crules` 或目标位宽参数的情况下直接生成 VC。
- **核心与编排分层**：QCP 的符号执行器二进制（`symexec`/`mcp`）与 `Rocq/` 分离逻辑库保持只读，不修改验证可信基；经用户确认后，可对 `<qcp_root>/.agents/scripts/` 中的路径校验、模块化 VC 目录映射（读取 `qcp-layout.json` / `annotated_c_dir`）及 `symexec` 编译选项透传（读取 `qcp-project.json`）做最小兼容适配。
- **最小验证**：适配后用最小 smoke 目标检查 `init-run`、`symexec` 生成的 VC（确认无多余 CRules、符合 32 位小端配置且落入预期路径）及 `coqc` 编译通过，记录修改过的脚本与检查结果后再启动正式验证。
