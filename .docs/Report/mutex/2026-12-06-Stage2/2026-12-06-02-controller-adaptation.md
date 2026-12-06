# QCP controller 外部工程适配

用户在本会话明确授权修改外部 QCP controller，本轮仅为兼容当前工作区修复工具，不修改底层QCP/Rocq逻辑库或数学规则。

- QCP基线：3885d836bea73ef9a4c4b1d6a3fc783ebfec36cf。
- qcp-layout.json 显式指定 annotated_C/src/kernel → VC、CRTOS_Verify.VC 及include/strategy路径。
- qcp-project.json 保留32位/little/no_crules，指定外部QCP根。preprocessor从旧的未生效gcc配置迁为明确native；新controller拒绝gcc而不是假装执行它。
- init保存有效配置，每次state验证检查漂移。无外部配置的QCP仓库保持原路径规则。
- 包含文件、输出和当前case仍限定工作区regular路径；符号链接、越界及未支持动态include被拒绝。
- Coq映射来自本工程_CoqProject；外部源/对象仅可位于配置的QCP安装根，必须已有且不旧于源码。外部库只读，不混入可编辑current-case staging。
- controller命令以本工程launch-mcp run提供同一Coq8.20环境，结构化argv及cwd保留。
- 冻结spec、owner权限、当前case依赖重编、parent、发布和final-check重放都保留。

## 检查

使用锁定Python3.12/pytest环境：146 tests passed、33 subtests passed。包含真实外部QCP生成及freshness回放、真实Coq外部库/本地case编译、路径/符号链接拒绝、配置冻结和默认QCP映射回归。另有原生Make overlay回归成功。

已单独记录的上游测试限制：test_script_regressions.py引用不存在的witness_reuse模块，无法collect；Dune原生fixture依赖本机Dune不支持的rules --makefile。没有为消除这些既有问题篡改测试或添加空兼容模块。

真实工程已成功初始化MutexCreate220、MutexAbandon220和GetKTaskDescriptor220；MutexCreate220 annotation已通过controller重新生成、lib编译与finalize接纳。run启动/annotation通过不表示函数proof已完成。

补充修复：proving context 同样按配置 formal_root 验证路径；Make 以 `.qcp-make.lock` 串行保护依赖发现与基础库构建，复用 Dune 的跨平台取消/超时机制。锁专项 5 项通过，默认 Dune 锁路径保持；不创建 `_build` 改变后端选择。getter 已成功创建两组 proving 任务。

## 工具工作树版本

以下为获准改动文件的当前SHA256；尚未提交或推送外部QCP仓库。

| 路径 | SHA256 |
| --- | --- |
| `.agents/scripts/vc-proving/coq_tooling.py` | `a807b3bde5c9ec5a745e7f1e9f821051a0dba73b592c60e3dc178884296e9333` |
| `.agents/scripts/vc-proving/coq_tooling_common.py` | `532e051cb3012417e78782b7b4c1c079350a74de9f1b425f43b053c60eaa1607` |
| `.agents/scripts/vc-proving/coq_tooling_dune.py` | `19465ca1283767dbc978c7f73062d3f5e221c62fd4844fb43ef2f006f311e1f9` |
| `.agents/scripts/vc-proving/coq_tooling_makefile.py` | `1d52702592ece426d78bdd08a005b09886e4ec6831ce6b1d3a3256125864e9f2` |
| `.agents/scripts/vc-proving/path_utils.py` | `35fee17718f15190f6d23f67a982429a6e5eb342368625a0168450207ff5b09a` |
| `.agents/scripts/vc-proving/proving.py` | `f43a667242c9e147edc7c9fefb0385728995dbb12b2ce11525896a63e7be4d4b` |
| `.agents/scripts/verification-orchestrator/controller_cli.py` | `66a5735acff6bdae49ad03269be0da2298043f5b6942dbd2b777a980e67a3af6` |
| `.agents/scripts/verification-orchestrator/controller_state.py` | `f7928f1abf60871a1d40f5f1d2007860afeedd58a75b5fd3132aea86ee49dff3` |
| `.agents/scripts/verification-orchestrator/symexec_tooling.py` | `81f1fde9724a974f165ae606b6d4a4b606137183b506b84e62ddec16e786ca4a` |
| `.agents/skills/verification-orchestrator/docs/controller-cli.md` | `582fb6232facb4495c3c95eaede93869c644ec2fbceda74961a221650ab061f3` |
| `.agents/skills/verification-orchestrator/workflows/paths-and-commands.md` | `ae40e35eb9f5cc63d3b3d3bdd6e97a83b0c8f04bcc7d527889110ba77e873413` |
| `.agents/scripts/tests/test_dependency_lock.py` | `5330c0f35468d6ff22c729c650dbc0c225ed18d24e746092b79df88cf2f92404` |
| `.agents/scripts/tests/test_external_coq_workspace.py` | `8b8bd47f694cd7ce2dae5ca970d6f35b20392b186907efaff04dbbf6fbd223fb` |
| `.agents/scripts/tests/test_external_symexec.py` | `6153023a46f420379f6dce55382d01f93ef9a63488b58254e2a6cedadc7fd0d8` |
| `.agents/scripts/tests/test_proving_workspace_layout.py` | `44c2297b3aa911757a2feb95727445a147833b4fd3af2bf68a4762c349f3e198` |
| `.agents/scripts/tests/test_workspace_config.py` | `9e20bc0ee87a7eec9c3d7d38f547334e9efdfb7cfbdbc5f68948c62f8426fc8d` |
| `.agents/scripts/vc-proving/dependency_lock.py` | `810f9893fdc36765a2fed957e5b6a29f1bb80ec78c6eea8e8d92699f5ae196b8` |
| `.agents/scripts/vc-proving/workspace_config.py` | `414630b699accf34c1f3170f1451c4a4a6b1766fbe06ec1cb5268c3a29c76e35` |
