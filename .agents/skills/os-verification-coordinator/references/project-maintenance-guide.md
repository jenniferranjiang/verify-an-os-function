# 工程组织与维护指南

本指南说明如何在全局 `lib/`、annotated C 和 `VC/` 中增量维护验证工程，以及 `reused-spec` 导入、OC/IC 文件边界、共享依赖传播与构建规则。环境与路径配置见 [CONFIGURATION.md](../CONFIGURATION.md)。

## 1. 工程约定与接入

### 1.1 接续已有验证成果与 `AGENTS.md`

开始时读取项目 `AGENTS.md`、现有配置、构建入口及验证记录，确认已有 predicate、spec、证明和审阅结论对应的 revision、假设与状态；复用仍有效的检查和授权，沿用已有目录、命名、逻辑前缀和构建方式，不为接入而搬迁产物、重写已有定义或重头证明。

- 项目已有 `AGENTS.md` 时，读取并遵守其中选择的主编排和阶段规则，无需修改或合并；与本 skill 冲突时以用户 `AGENTS.md` 为准并报告冲突条款（系统/开发者指令及用户当前明确要求仍须遵守）。
- 项目没有 `AGENTS.md` 时，可新建并写明：“验证 OS 函数时使用 `os-verification-coordinator` skill，沿用项目已有配置和验证成果。”

### 1.2 源码工程与验证工程的边界

CRTOS 源码可由上游仓库 `https://www.gitlink.org.cn/chos/crtos` 跟踪，其他 OS 使用其实际源码。定位原始源码后记录源码 URL（若有）、commit、本地差异及激活配置；切片时只复制所需源码。即使 workspace 与原始源码在同一仓库，适配与授权修复也只写入独立的 annotated C 副本并保留原始依据与差异。

### 1.3 目录、命名与路径配置

`lib/`、annotated C 和 `VC/` 的目录、命名及文件组织分别按以下优先级确定：

1. **用户明确指定的组织方式**（即使与默认示例不同也优先遵守）。
2. **项目已有的组织方式和配置**（新增文件遵循同类文件约定，如 `lib` 平铺、annotated C 按模块、`VC` 按函数时各自沿用）。
3. **本文默认示例**（仅在用户未指定且项目无对应约定时采用）。

在 workspace 中扫描 `lib/`、annotated C 目录、`VC/`、根 `_CoqProject`、构建文件及 imports，记录实际布局与逻辑前缀。从设计阶段起即在全局目录按需读写，不预建空模块或设计阶段不需要的 VC 目录。通过项目配置与工具已有参数映射实际布局；若接口无法表达必要映射，记录受阻路径与检查。

### 1.4 工作树基线与已有改动

修改前记录实际工作树基线和未提交改动。新增文件、语义修改、必要 imports 适配与仅需重编译的依赖分别记录；接续已有成果时核对来源基线、当前文件及授权，逐文件整合有效差异，不覆盖未提交内容或整文件替换无关定义与证明。

## 2. Rocq 库的组织与维护

### 2.1 目录与模块职责

默认结构为 `lib/common/` 与 `lib/<module>/`（模块名用稳定小写名，如 `event`、`mutex`、`semaphore`、`task`、`assign`、`delay`），实际布局按第 1.3 节确定：

- 模块目录保存 state/operations、函数抽象 program、专用 lemmas 和 proof support，按职责拆分，不为凑名称建空文件。
- `common/` 保存通用基础、系统组合、统一 critical/IRQ 协议及共享 predicate 接口。
- 函数专用抽象、view、引理放 `K<Function>.v`，不另建该函数专属的 State/Inv 文件；模块公共能力写回所属模块。
- `id`、`list` 等独立概念子系统使用各自模块目录。
- 逻辑路径沿用工程前缀（如 `CRTOS_Verify.lib.event.EventState`），不加入任务名。

### 2.2 已有定义的复用与修改

全局 `lib/` 是唯一项目库来源，外部基础库按配置直接引用。先查已有定义：适用的直接 `Require Import`（需向下游公开用 `Require Export`）；接口缺少内容在所属原文件原位补充，模块不存在才新建文件；定义不符合当前源码时说明差异与影响再增量修正。新文件审阅完整内容，已有文件审阅修改处及受影响内容；修改共享定义须按第 5.2 节同步受影响契约、caller 与审阅状态。

### 2.3 新模块与系统状态、不变量的集成

新增模块（如 `dataqueue`）时，直接在现有总 state（如 `CrtosGlobState`）和 `os_inv`（如 `CrtosInv`）中补入模块状态与资源，使用同一套系统状态与协议（见 [Predicate 指南第 7.4.2 节](../../predicate-and-spec-design/references/predicate-lemma-design-guide.md#742-构造与扩展-os_inv)），不以保留旧 Assertion carrier 为由另建系统协议。

## 3. Annotated C 与契约的组织与维护

### 3.1 函数体、canonical 文件与公共 header

- 默认 canonical 位置为 `annotated_C/src/kernel/<module>/`（跨模块公共 kernel helper 放 `src/kernel/common/`），公共 header 放 `annotated_C/src/headers/`，配置 include 放 `src/include/`。每个函数的权威 body 位置须明确，已有多函数文件不以单函数切片覆盖；同源密切相关的小函数群（如状态读写/判断组）优先保留在同一 `.c` 文件中，不必机械拆成大量极小单函数文件。
- 仅供模块 predicate 分析的函数直接读源码，不另存函数体。已有 canonical 文件不因本轮未选中而删除；`gen`/`dep` 等工具生成的临时目录不自动成为权威输入；不自行新增 `scenarios` 替代已有组织方式。
- 类型、宏、公共声明、Coq imports 和 `Extern Coq` 词汇集中在已有模块 header（缺失再创建），不按函数机械拆小 header。对于被多处复用的稳定函数或小模块，允许通过独立 spec header（如 `ktask_set_status.h`、`ktask_unset_delay.h`）作为 canonical spec 单一真源，由 canonical `.c` 用 `/*@ spec_name */` 绑定实现、caller 直接 `#include`，避免长调用链中反复手抄造成漂移；但不要把整模块所有无关函数的完整 spec 堆进一个庞大的 `*_specs.h`。
- 同步 include 路径，检查受影响 C 的声明、ABI 和注解词汇，清理未使用的 `Extern Coq` 符号，不改变字段布局迁就工具；外部参考工程只读不写回。

### 3.2 已有 spec 的导入与语义保持

- 导入 callee `g` 的已有 spec 时，若 `g` 已有独立的 canonical spec header 且依赖轻量，caller 优先直接 `#include` 以保持单一真源；否则只提取所需声明、完整 `With/Require/Ensure` 与依赖，写在 caller `f.c` 的定义之前，记录来源与 revision。不复制 `g` 的 body、不新建重复 `g.c`，也不为汇集无关导入 spec 另建汇总文件；来源为多函数文件且不适合整头引入时仍只提取所需 contract。
- 已有 canonical 文件直接原位增补；除用户明确指定的函数体证明目标外，只有本轮确实新写且无法从既有契约推导的函数体契约才新增包含真实 body 的 canonical 文件（单函数默认 `f.c`，多函数文件沿用），不能因刚写入全局目录就追认为复用边界。等价适配和可推导特化不触发复制 body。
- 本轮实现目标须有明确 canonical 位置、唯一完整 active 定义和 canonical spec。caller 中所选同名契约（含未命名默认 spec）须与来源保持语义一致（核对完整 `With/Require/Ensure` 及引用 predicate），冲突时先查清版本并解决。
- 导入时允许调整 imports、绑定变量名、展开 typedef 或适配 predicate 表示，但须保持调用范围、返回路径、effect、ownership 和 frame。来源语义不适用于当前源码时明确报告，按设计变更流程由用户决定并同步 caller 与审阅状态。

### 3.3 OC/IC 版本与多 spec 的文件边界

- 同一函数同时维护 OC、IC 两个验证版本时，分别命名为 `<函数名>OC.c`、`<函数名>IC.c`（如 `KSemaphoreDeleteOC.c`、`KSemaphoreDeleteIC.c`），不用宏在同一文件切换两个版本的 body、锁操作或 spec。保留原 C symbol，以“函数 + OC/IC 版本”标识 canonical 位置，分别映射 VC、构建目标与证明记录，避免重复 symbol 或产物覆盖。拆文件本身不授权删除锁操作，IC 适配仍须符合源码处理规则。
- 每个 OC/IC 版本可包含多个具名 spec。已有单版本文件不因增加模块 instance 改名或复制 body；同时维护两版本时采用上述命名并同步引用和构建入口。
- 逻辑关系与文件边界分别判断：派生特化与 general spec 归入同一版本共享 body；同一 body 的多个契约不因不能互推而拆 C 文件；仅在采用不同抽象模块、资源模型或独立验证输入时按模块分文件组织支持定义与证明，不因无蕴含关系复制 body。

### 3.4 新增场景特化与独立契约

- 派生特化将 general spec 实例化为具体模块对象、参数和资源，记为 `instance_spec <= general_spec`。设计时注明来源契约与特化内容，推导证明由 Stage 2 QCP 工作流完成。不同 instance 不必互相蕴含；无法由 general spec 推导的契约按独立契约处理，单独承担函数体证明义务。
- 保留已有 spec：在本轮实现目标的 canonical 文件中增补具名特化；复用边界的特化与原 spec 一起放在 caller 定义前，记录来源与推导义务，不复制 body。
- 仅新增具名特化且原 spec 及依赖未变时，使用原 spec 的 caller 无需重新证明。

## 4. VC 与证明文件的组织与维护

### 4.1 目录、命名与产物对应

默认在 `VC/<module>/` 保存 `goal`、`proof_auto`、`proof_manual`、`goal_check` 及函数辅助文件，共享 strategy 放 `VC/common/`；实际布局按第 1.3 节和工具约定解析，完整保留目标与证明的对应关系。

### 4.2 QCP 输入范围与输出位置

Controller 的 `--main-root` 与 MCP 的 `workspace` 均使用验证工程根目录，目标路径相对该根目录，QCP 工作流入口从项目选定的 QCP 安装目录读取。交接时明确本轮函数/文件列表、冻结 revision、复用边界及 VC 输出位置；只提交本轮目标，不扫描全局 VC 全量重生成。

### 4.3 已有证明的保留与回归

VC 生成和更新由获准的 QCP workflow 管理，保留其他函数的有效证明与任务产物。根构建纳入实际正式文件并检查依赖到 `goal_check`；路径/import 调整不改变 VC 陈述或假设。

## 5. 构建与依赖检查

### 5.1 构建入口与逻辑路径

只增量修改本轮必要的构建输入、路径与依赖；编辑器、QCP 与 Rocq 使用同一套路径映射和逻辑前缀，不把两个物理目录映射到同一前缀隐式替换定义。

构建从工程根目录执行（如 `make lib/<module>/<File>.vo`、`make lib -j2`）。采用下述手写结构时，新增输入或修改映射编辑 `Makefile` 中的 `lib_FILES`、`VC_code_proof_FILES`、`COQ_FLAG`，由构建自动更新 `_CoqProject` 与 `.depend`，不再用 `coq_makefile` 覆盖手写入口。提交时确保所引用的必需构建输入一并提供，不引用未提供文件或临时目录。

### 5.2 共享修改的依赖传播与结论失效

共享接口改变时：
1. 定位定义、直接使用处和传递依赖，区分语义改变、imports 适配与缓存失效。
2. 在全局原文件增量修改必要使用处，同步 caller-local contracts 与构建配置；不因一次类型错误重设计全部共享库，也不引入桥接证明层减少改动文件数。
3. 重编译受影响依赖并核对语义，确保使用一致的总状态与 Assertion 模型，不靠绑定旧定义的 `.vo` 掩盖冲突。
4. 原审阅或证明不再适用于当前版本时标为 `invalidated` 并记录影响。对受影响已有证明做编译回归检查不等于扩大本轮 C 函数体证明目标；需扩大实现证明范围时明确原因与范围。

### 5.3 各阶段的编译与检查

新增 `.v` 加入根构建。设计完成准备审阅时编译相关 `lib` 及必要依赖（可对受影响已有证明做编译回归检查）；实现阶段按 `lib -> goal -> proof_auto -> proof_manual -> goal_check` 编译本轮目标。未改变版本的成功结果可复用，草案不必每次编辑后全量编译；原有失败与本轮引入的问题分别记录。

### 5.4 默认 Makefile 示例

项目无构建约定且用户未指定时可采用：

- 集中配置 `COQC`、`COQDEP`、`COQ_FLAG`，沿用实际工具链与逻辑路径，避免父子目录重复映射。
- `lib_FILES` 列共享库；按模块定义 `<module>_code_name` 并汇总到 `VC_code_FILE_NAME`，统一展开 `_goal.v`、`_proof_auto.v`、`_proof_manual.v`、`_goal_check.v`；辅助证明单列 `VC_lib_FILES`，策略证明按实际布局登记，汇总到 `FILES`（只登记实际正式文件，不假设所有函数都有四类文件）。
- 用一条通用规则编译所有对象：

```make
$(FILES:%.v=%.vo): %.vo: %.v
	$(COQC) $(COQ_FLAG) $<
```

- 用 `coqdep` 自动生成 `.depend`（先写临时文件成功后替换）并在并行编译前加载；从同一份映射与清单同步 `_CoqProject`；需 `Makefile.coq` 兼容入口时仅转发到主 `Makefile`。
- `make` / `make all` 编译已登记证明，`make lib` 编译共享库，`make depend` 更新依赖，`make clean` 仅清理编译产物和依赖缓存且不触发依赖生成；重建用 `make clean && make -j2 all`。默认 `all` 不重新生成 C 的 VC。
