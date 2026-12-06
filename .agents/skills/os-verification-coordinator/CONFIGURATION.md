# 环境与路径配置

## 通用规则叠加原则

适用于 `source_processing` 和 `review_whitelist` 两类“默认 + 用户补充”规则文件：
- 默认文件随 skill 维护，用户补充文件由 `.agents/verify-os.config.json` 指定；省略或为空时仅用默认文件，填写后必须可读。
- 两份文件分别保留、同时读取；**冲突条目以用户规则为准，其余共同生效**。
- Agent 不自行新增、修改或扩大默认或用户规则；用户明确要求修改时按指定范围执行。

## 路径配置

**workspace** 指放置本 skill、维护验证成果的项目根目录；即使从子目录启动也直接使用根目录。

1. **QCP 和 Rocq**：读取 workspace 根目录已有的 `CONFIGURE`、`Makefile` 及其实际引用的工具链配置，按构建时生效的变量（如 `SymExec_DIR`、`SL_DIR`、`COQBIN`、opam 启动器）分别核对 QCP 安装目录和实际使用的 Rocq 编译器。缺失时提醒用户在 workspace 根目录创建或补全 `CONFIGURE`。首次配置、迁移机器或遇到环境/编辑器问题时，见[环境与编辑器故障排查](references/troubleshooting.md)。
2. **OS 原始源码**：优先读取 workspace 的 `CONFIGURE` 中已指定的源码目录，核对目标源码与构建配置（路径失效或指向错误源码时请用户纠正）。未指定时由 agent 查找并记录：
   - 根据项目说明、构建引用、已有验证记录或 `.agents/verify-os.config.json` 查找，优先检查 workspace 上层目录及同级项目，用目标函数原始定义、头文件和配置核对候选，排除带注释的验证副本。
   - 能唯一确定时，沿用已有变量名和格式写入 workspace 的 `CONFIGURE`（无对应变量可用如 `OS_SOURCE_ROOT = ../my-os`；`CONFIGURE` 不存在则新建，Makefile 中已生效的工具设置无需抄入）；找不到或有多个可信候选时请用户指定后再写入。
3. **首次汇报与复用**：首次建立验证上下文时，汇报 OS 原始源码、QCP 和 Rocq 的实际绝对路径及依据并记入验证记录；用户已明确指定、已有有效记录或项目生效配置能唯一确定时，核对后直接使用，后续任务复用仍有效的记录。写入验证副本前确认其与原始源码确实分离（包括符号链接指向的实际位置）。

## 可选项目设置

自定义设置保存在 `.agents/verify-os.config.json`（示例见 [config.example.json](config.example.json)），所有字段均可省略，相对路径以 workspace 根目录为基准按字面解析。

| 配置项 | 约定 |
|---|---|
| `trust_base` | 项目统一信任基础文件（如 `.agents/trustbase.md`），配置后必须可读；未配置时不得从 skill 或旧报告隐式继承。 |
| `source_processing` | 可选，用户补充的源码处理规则文件（如 `.agents/source-processing.md`），只需写补充规则及适用对象/条件。 |
| `review_whitelist` | 可选，用户补充的 predicate/spec 审阅白名单文件（如 `.agents/review-whitelist.md`）。 |
| `annotated_c_dir` | 可选，annotated C 目录；为空时扫描根 `annotatedc/`、`annotated_C/`（都有且用途不明时询问；都没有时新建 `annotatedc/`）。 |
| `qcp_root`、`source_root`、`coq_bin`、`symexec_bin` | 可选路径线索；工具路径以实际生效的构建配置为准，源码路径优先读取 `CONFIGURE`，缺失时可参考这些字段并核对。 |
| `references.vrtos`、`references.crtos_verify`、`references.los_verify` | 可选外部参考根目录，未填写或不可用时说明并跳过；若实际导入成为构建依赖须确认可用。 |

## 信任基础

可信契约、模型/API 边界和工具建模假设集中维护于 `trust_base` 指向的文件（通常为 `.agents/trustbase.md`），源码处理、设计审阅及证明交接均读取此文件。

- 未配置时先查找项目现有 trustbase；能唯一确定则补上配置，否则向用户确认。确定前可继续不依赖信任项的分析，不得将其他文档描述自动当作信任授权。
- 用户批准的新增信任项同步记入该文件，保留具体 contract、适用条件及结论限制。已有 spec 复用与审阅白名单分别维护，不自动转为 `trusted`。

## 用户审阅白名单

默认白名单位于 [review-whitelist.md](../predicate-and-spec-design/references/review-whitelist.md)，按顶部“通用规则叠加原则”与用户补充文件共同生效。

- 用户可按条目 ID 覆盖、收窄或明确禁用默认条目，无需复制整份默认文件。
- 每条规则应包含：稳定 ID、适用的建模方式或定义、豁免的审阅要求、保留的检查。
- 命中有效条目时，在审阅记录中注明文件版本（如内容哈希）、条目 ID、适用 formal symbols/revisions 及结论限制，不把被豁免的性质写成已证明结论。白名单变化后只复查受影响的审阅结论，不自动将旧 `needs-fix` 改为通过。

## Rocq 编译与工具入口

- 根 `_CoqProject` 与根 `Makefile` 统一管理全局 `lib/` 和 `VC/` 输入，设计、实现、QCP 和编辑器（`vsrocqtop` 须选用同一工具链）使用同一套路径映射与逻辑前缀。
- QCP 的 `--main-root` / `workspace` 均指向验证工程根目录，外部 QCP 基础库按配置直接引用；workspace 根目录的 `qcp-project.json`（如 `arch`、`endian`、`no_crules`、`preprocessor`）与 `qcp-layout.json`（如 `module_vc_layout`）定义本工程 QCP 编译语义与 `annotated_C/` → `VC/<module>/` 目录映射，controller 调用 `symexec` 时必须实际生效。
- 路径配置不能替代 QCP 与 Rocq MCP 的安装和连接；按 `agents/openai.yaml` 核对服务可用性，缺失或不兼容时报告具体依赖及受阻检查。
- 遇到本机工具链绑定、`.vo` 缓存不一致、VsRocq 路径映射，或新版 QCP controller 拒绝本工程布局/未读取 `qcp-project.json` 等问题时，按[故障排查](references/troubleshooting.md)处理。
