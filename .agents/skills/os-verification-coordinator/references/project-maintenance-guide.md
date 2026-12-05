# 工程组织与维护指南

本指南说明如何直接在全局lib、annotated C和VC中增量工作；工具与本机配置见 [CONFIGURATION.md](../CONFIGURATION.md)。

## 1. 工程约定与接入

### 1.1 接续已有验证成果与 AGENTS.md

用户可能已完成部分验证，只是尚未使用本 skill。开始时读取项目适用的 `AGENTS.md`、现有配置、构建入口及验证记录，确认已有 predicate、spec、证明和审阅结论所对应的版本、假设与状态。从现有进度继续，复用仍有效的检查和授权，不把已有文件或旧编译产物直接视为当前版本已证明。

沿用项目已有目录、命名、逻辑前缀和构建方式，按[环境与路径配置](../CONFIGURATION.md)映射实际路径，只补充本次需要的配置，保留无关配置及用户未提交改动。不为接入而搬迁产物、重写已有定义或重新开始证明。

- 项目没有 `AGENTS.md` 时，可以新建一个，默认写明：“验证 OS 函数时使用 `os-verification-coordinator` skill，沿用项目已有配置和验证成果。”
- 项目已有 `AGENTS.md` 时，读取并遵守其中选择的主编排和阶段规则；无需修改、追加或合并该文件。
- 用户 `AGENTS.md` 与本 skill 或参考文档冲突时，以用户 `AGENTS.md` 为准，并向用户报告冲突条款和采用的规则；系统、开发者指令及用户当前明确要求仍须遵守。

### 1.2 源码工程与验证工程的边界

CRTOS 源码可由独立的上游仓库 `https://www.gitlink.org.cn/chos/crtos` 跟踪，其他 OS 使用其实际源码。按 workspace 的[路径配置](../CONFIGURATION.md#路径配置)定位原始源码，记录源码 URL（若有）、commit、本地差异及激活配置。切片时只复制所需源码。

原始源码只读。即使 workspace 和原始源码在同一仓库，源码适配和用户批准的缺陷修复也只写入独立的 annotated C 副本。保留原始依据、差异与授权。

### 1.3 目录、命名与路径配置

lib、annotated C 和 VC 的目录、命名及文件组织分别按以下优先级确定：

1. **用户明确指定的目录、命名及文件组织方式。** 即使与本文默认示例不同，也按用户要求执行。
2. **项目已有的组织方式和配置。** 用户未另作指定时，沿用实际布局；新增文件遵循同类文件的约定。
3. **本文默认示例。** 仅在用户未指定、项目也没有对应约定时采用，按实际需要创建目录与文件。

将文中的路径、imports、构建命令和工具参数映射到实际位置，保留现有文件组织。例如 lib 平铺、annotated C 按模块、VC 按函数组织时，分别沿用各自布局。

“直接维护全局工程”指在当前工程的权威库、注解 C 及证明文件中工作。任何布局均须满足源码对应、契约一致性、依赖检查和证明完整性要求。通过项目配置和外部工具已支持的接口映射实际布局；若接口无法表达必要映射，记录受阻的具体路径和检查。

在用户 workspace 中扫描 `lib/`、解析后的 annotated C 目录、`VC/`、根 `_CoqProject`、构建文件及 imports，记录实际布局和逻辑前缀。首次使用时的路径核对见[环境与路径配置](../CONFIGURATION.md#路径配置)。

从设计阶段起就在这些全局目录读写，按实际产物创建目录，不预建空模块或设计阶段不需要的 VC 目录。

### 1.4 工作树基线与已有改动

修改前记录文件的实际工作树基线和已有未提交改动。新增文件、语义修改、必要imports适配与只需重编译的依赖分别记录；不得用HEAD覆盖未提交内容，也不能整文件替换掉无关定义或证明。

接续已有成果时，核对来源基线、当前文件及授权，逐文件整合有效差异，并检查受影响的结果。

## 2. Rocq 库的组织与维护

### 2.1 目录与模块职责

默认结构为 `lib/common/`、`lib/<module>/` 和已有索引，模块名使用稳定小写名，例如 event、mutex、semaphore、task、assign、delay。实际布局按[第 1.3 节](#13-目录命名与路径配置)确定。

- 模块目录保存state/operations、函数抽象program、专用lemmas和proof support；按职责拆分，不为凑名称创建空文件。
- common保存通用基础、系统组合、统一critical/IRQ协议、共享predicate接口。
- 函数专用抽象、view、引理放 `K<Function>.v`，不再为该函数另建State/Inv文件。模块公共能力写回所属模块。
- id、list等有独立概念的子系统使用自己的模块目录。
- 逻辑路径沿用工程前缀，例如 `CRTOS_Verify.lib.event.EventState`；不加入本轮任务名。

### 2.2 已有定义的复用和修改

全局 `lib/` 是唯一项目库来源。已有定义直接import，需要改动就在所属文件原位修改，沿用项目的逻辑前缀与模型。QCP等外部基础库直接引用配置路径。

先查已有定义。适用的直接Require Import，需要向下游公开则Require Export。接口缺少内容时在所属原文件补充，模块不存在才新增文件；定义不符合当前源码时说明差异与影响，再增量修正。

新文件审阅完整内容，已有文件审阅修改处及受影响内容。不能通过改变共享predicate偷偷改变复用spec含义；相关契约、caller和已有证明的处理遵循[第 3 节](#3-annotated-c-与契约的组织与维护)及[全局依赖规则](#52-共享修改的依赖传播与结论失效)。

### 2.3 新模块与系统状态、不变量的集成

修改遵守真实源码和系统协议，直接在现有总state和os_inv中集成模块，见[Predicate指南](../../predicate-and-spec-design/references/predicate-lemma-design-guide.md#742-构造与扩展-os_inv)。不以保留旧Assertion carrier为由创建另一套系统协议。

新增dataqueue等模块时，直接修改现有CrtosGlobState/CrtosInv等文件，补入模块状态与资源，使用同一套系统状态和协议。必要的共享接口和依赖一致性随本轮修改处理。

## 3. Annotated C 与契约的组织与维护

### 3.1 函数体、canonical 文件与公共 header

默认 canonical 位置为 `annotated_C/src/kernel/<module>/`，跨模块且不属于具体模块的 kernel helper 放 `src/kernel/common/`；公共 header 默认放 `annotated_C/src/headers/`，配置 include 放 `src/include/`。实际布局按[第 1.3 节](#13-目录命名与路径配置)确定。每个函数的权威 body 位置应明确，已有多函数文件不以单函数切片覆盖。

仅供模块 predicate 分析的函数直接读取源码，不另存函数体。已有 canonical 文件不因本轮未选中而删除，也不自动纳入本轮证明。gen/dep等工具生成临时目录不自动成为权威输入；不自行新增scenarios来替代用户已有组织方式。

类型、宏、公共声明、Coq imports和Extern Coq词汇集中在已有模块header；需要修改就在原位置增补，没有才创建。同模块不按函数机械拆成多个小header，也不把完整With/Require/Ensure集中到模块级specs.h。

同步include路径，检查受影响C的声明、ABI和注解词汇，不能改变字段布局以迁就验证工具。外部参考工程只作读取来源，不写回其header。

### 3.2 已有 spec 的导入与语义保持

按设计流程选定来源后，导入g的spec时，只提取所需声明、完整With/Require/Ensure与依赖，写在caller f.c的定义之前，记录来源及revision。不复制g的body、不新建重复g.c，也不为汇集导入spec建立新文件；来源为多函数文件时仍只提取所需contract。

已有 canonical 文件直接原位增补；除用户明确指定的实现目标外，只有本轮确实新写函数体契约的函数才新增包含真实 body 的 canonical 文件。等价适配和可推导特化不触发复制 body。本轮实现目标须有明确 canonical 位置、唯一完整 active 定义和 canonical spec；新建单函数切片默认命名为 f.c，已有多函数文件沿用。caller 中所选同名契约（含未命名默认 spec）与来源保持语义一致，核对完整 With/Require/Ensure 及引用 predicate；发现冲突先查清版本并解决。

允许调整 imports、绑定变量名字、展开 typedef 或适配 predicate 表示，但保持调用范围、返回路径、effect、ownership和frame。来源语义不适用于当前源码时明确报告，不偷偷加强Require或弱化Ensure。确需改变已有语义，按设计变更规则说明并交由用户决定；同步引用该契约的 caller 声明和受影响的审阅状态。

### 3.3 OC/IC 版本与多 spec 的文件边界

同一个函数同时维护 OC、IC 两个验证版本时，分别命名为 `<函数名>OC.c`、`<函数名>IC.c`（例如 `KSemaphoreDeleteOC.c`、`KSemaphoreDeleteIC.c`），不用宏在同一文件切换这两个版本的 body、锁操作或 spec。保留原 C symbol，以“函数 + OC/IC 版本”标识 canonical 位置；每个验证输入只选一个版本，分别映射 VC、构建目标和证明记录，避免重复 symbol 或产物覆盖。拆文件本身不授权删除锁操作，IC 源码适配仍须符合源码处理规则。

每个 OC/IC 版本都可以有多个具名 spec。已有单版本文件不因增加模块 instance 改名或复制 body；同时维护两个版本时采用上述命名，并同步引用和构建入口。

spec 的逻辑关系与文件边界分别判断：

- 派生特化与 general spec 归入同一版本，共享函数体。
- 同一 body 的多个契约不因不能互推而拆 C 文件；逻辑关系与证明义务见 [新增场景特化](#34-新增场景特化与独立契约)。
- 确实采用不同抽象模块、资源模型或独立验证输入时，按模块分别组织 spec 支持定义与证明文件，记录各自来源和覆盖范围；仅因没有蕴含关系不复制 body。OC/IC 两版本按上面的明确规则拆 C 文件。

### 3.4 新增场景特化与独立契约

General spec 的行为范围与入口判空拆分见 [Spec 指南第 5 节](../../predicate-and-spec-design/references/spec-writing-guide.md#5-覆盖所有结果路径)。本节说明特化与原契约的关系、存放位置和版本维护。

派生特化将 general spec 实例化为具体模块对象、参数和资源，用 `instance_spec <= general_spec` 表示它由 general spec 推导。设计时注明来源契约和特化内容，推导证明交由 QCP 实现证明阶段完成。不同 instance 不必互相蕴含；无法由 general spec 推导的契约按独立契约处理。

保留已有 spec，在本轮实现目标的 canonical 文件增补具名特化；复用边界的特化与原 spec 一起放在 caller 定义前，记录来源和推导义务，不复制 body。新增独立契约或修订已有契约时，记录各自版本与证明状态；不能因新增契约就宣称新的函数体证明已经完成。仅新增具名特化且原 spec 及依赖未变时，使用原 spec 的 caller 无需重新证明。

## 4. VC 与证明文件的组织与维护

### 4.1 目录、命名与产物对应

默认在 `VC/<module>/` 保存 goal、proof_auto、proof_manual、goal_check 及函数辅助文件，共享 strategy 放 `VC/common/`。实际布局按[第 1.3 节](#13-目录命名与路径配置)确定，文件名按工具与项目约定解析，完整保留各类目标和证明之间的对应关系。

### 4.2 QCP 输入范围与输出位置

Controller 的 `--main-root` 与 MCP 调用的 `workspace` 均使用用户 workspace 根目录，目标文件路径相对于该根目录。构建、依赖解析和编辑器均使用根配置。QCP 工作流入口从项目选定的 QCP 安装目录读取。

交接明确本轮函数/文件列表、冻结revisions、复用边界及VC输出位置。全局目录中存在其他函数，不表示它们全部进入本轮workflow。通过本工程配置和既有工具参数指定路径与目标，外部工具代码只读。

### 4.3 生成、修改与已有证明的保留

VC生成和更新由批准后的QCP workflow管理。只提交本轮目标，不能扫描全局VC后全部重生成。手工证明只改proof_manual，不手改goal/proof_auto/goal_check来绕过义务；旧有效证明和其他任务产物保留，版本冲突按workflow处理。

根构建纳入实际正式文件并检查依赖到goal_check。路径/import调整不改变VC陈述或假设；已有证明受共享修改影响时标记状态并处理，不能假借旧编译缓存。完成后的[收尾](../../verification-report/SKILL.md#全局一致性检查与收尾)完成一致性确认、记录整理和临时产物清理。

## 5. 构建与依赖检查

### 5.1 构建入口、逻辑路径与工具配置

只增量修改本轮必要的构建输入、路径和依赖。编辑器、QCP 与 Rocq 使用同一套路径和现有逻辑名称，不将两个物理目录映射为同一前缀来隐式替换定义。

构建从工程根目录执行，例如 `make lib/<module>/<File>.vo` 构建所需目标及依赖，`make lib -j2` 构建共享库。采用下述默认手写结构时，新增输入或修改映射编辑 `Makefile` 中的 `lib_FILES`、`VC_code_proof_FILES`、`COQ_FLAG`；构建自动更新 `_CoqProject` 和 `.depend`，不要再用 `coq_makefile` 覆盖手写入口。工具链沿用 workspace 的构建配置。默认保留.vo，其他缓存按[产物保留边界](../../verification-report/SKILL.md#临时产物与保留边界)处理。提交时确保所提交构建配置引用的输入一并提供，不提交指向未提供文件或任务临时目录的必需依赖。

### 5.2 共享修改的依赖传播与结论失效

共享接口改变时：

1. 定位定义、直接使用处和传递依赖，区分语义改变、imports适配与缓存失效。
2. 在全局原文件增量修改必要使用处，维护相关caller-local contracts、构建配置及索引。不能从一次类型错误推出全部共享库都需重设计，也不为减少文件改动数量引入桥接证明层。
3. 重编译受影响依赖并核对语义。当前文件必须使用一致的总状态和Assertion模型，不能靠绑定旧定义的.vo掩盖冲突。
4. 若原审阅或证明不再适用于当前版本，标为invalidated并记录影响。受影响的已有证明编译检查不等于扩大本轮C函数体证明目标；新VC生成/重证仍由批准范围内的QCP workflow管理。需扩大实现证明范围时说明具体原因与范围。

### 5.3 各阶段的编译与检查

新增.v加入根构建。设计完成准备审阅时检查相关lib和必要依赖；已存在的受影响证明可以做编译回归检查，但设计阶段不运行QCP或生成新VC。实现阶段按 `lib -> goal -> proof_auto -> proof_manual -> goal_check` 编译本轮目标。

共享修改后检查受影响依赖，未改变版本的成功结果可以复用；草案不必每次编辑后全量编译。完成时确认本轮新增/修改文件及受影响依赖的检查结果有效。原有失败与本轮引入的问题分别记录；不能把未检查或失效的旧证明宣称为当前已通过。

### 5.4 默认 Makefile 示例

项目没有构建约定且用户未指定时，可采用以下方案。

- 集中配置 `COQC`、`COQDEP`、`COQ_FLAG`，沿用实际工具链与逻辑路径，避免父子目录重复映射。
- `lib_FILES` 列共享库；按模块定义 <module>_code_name 并汇总到 `VC_code_FILE_NAME`，统一展开 `_goal.v`、`_proof_auto.v`、`_proof_manual.v`、`_goal_check.v`。辅助证明单列 `VC_lib_FILES`，策略证明按实际布局登记，最终汇总到 `FILES`。只登记实际正式文件，不假设所有函数都有四类文件。
- 用一条通用规则编译所有对象，不逐项追加 `.vo` 特殊规则：

```make
$(FILES:%.v=%.vo): %.vo: %.v
	$(COQC) $(COQ_FLAG) $<
```

- 用 `coqdep` 自动生成并包含 `.depend`；源码、输入清单或映射变化时更新，并在并行编译前加载。先写临时文件，成功后替换，避免失败破坏旧依赖。
- 从同一份映射与清单同步 `_CoqProject`；需要 `Makefile.coq` 兼容入口时仅转发到主 Makefile，不用 `coq_makefile` 覆盖手写入口。
- `make` / `make all` 编译已登记证明，`make lib` 编译共享库，`make depend` 更新依赖；`make clean` 只清理编译产物和依赖缓存，保留 `.v` 源码，且不触发依赖生成。清理后重建用 `make clean && make -j2 all`。
- 默认 `all` 不重新生成 C 的 VC；生成范围仍由获准的 QCP workflow 管理。已有项目入口不同则沿用并核对其实际执行范围。
