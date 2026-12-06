# OS 验证 Skills 索引

本目录将 OS 函数验证拆分为一个主编排和四个阶段 skill，具体执行规则与约束以各 `SKILL.md` 及对应参考文档为准。项目根目录的 [AGENTS.md](../../AGENTS.md) 指定主入口。

```text
os-verification-coordinator（总流程、通用规则、库与证明参考）
  ├── 1. source-processing         原始源码与配置 → 验证切片
  ├── 2. predicate-and-spec-design 谓词与规格设计 → 联合设计审阅
  ├── 3. vc-proof                  交接 QCP：annotation → VC → manual proof
  └── 4. verification-report       一致性检查、报告整理与阶段收尾
```

## 文件地图

### os-verification-coordinator
| 文件 | 用途 |
|---|---|
| [SKILL.md](os-verification-coordinator/SKILL.md) | 主编排入口：阶段路由、通用规则、总流程与库/证明参考。 |
| [CONFIGURATION.md](os-verification-coordinator/CONFIGURATION.md) | 路径配置、规则叠加原则、`trust_base`、`review_whitelist` 及 Rocq/MCP 入口。 |
| [config.example.json](os-verification-coordinator/config.example.json) | 可选项目配置示例，对应 `.agents/verify-os.config.json`。 |
| [project-maintenance-guide.md](os-verification-coordinator/references/project-maintenance-guide.md) | 全局 `lib/`、annotated C、`VC/` 维护、`reused-spec` 导入、OC/IC 拆分与共享依赖传播。 |
| [troubleshooting.md](os-verification-coordinator/references/troubleshooting.md) | 首次配置/迁移机器本机绑定、常见 Rocq 报错及 VsRocq 编辑器适配（按需查阅）。 |

### source-processing
| 文件 | 用途 |
|---|---|
| [SKILL.md](source-processing/SKILL.md) | 源码上下文核对、C 源码分析与验证切片生成步骤。 |
| [source-processing-guide.md](source-processing/references/source-processing-guide.md) | OS 源码切片处理规则、等价转换边界及 QCP C 输入适配（预处理、布局/位域/布尔/位宽、静态函数指针、同名静态全局变量）。 |

### predicate-and-spec-design
| 文件 | 用途 |
|---|---|
| [SKILL.md](predicate-and-spec-design/SKILL.md) | 调用闭包分析、callee spec 选择、predicate/spec 编写、联合审阅与复查流程。 |
| [predicate-lemma-design-guide.md](predicate-and-spec-design/references/predicate-lemma-design-guide.md) | 从 C 对象、资源归属和生命周期设计 state、predicate、抽象 program、lemma 及 `os_inv` 集成。 |
| [predicate-experience.md](predicate-and-spec-design/references/predicate-experience.md) | Predicate 设计经验案例库（按主题索引查阅）。 |
| [spec-writing-guide.md](predicate-and-spec-design/references/spec-writing-guide.md) | 函数规格的参数、effect、资源交接、临界区内外表达、路径覆盖及审阅要点。 |
| [spec-experience.md](predicate-and-spec-design/references/spec-experience.md) | Spec 编写经验案例库（按主题索引查阅）。 |
| [qcp-definition-guide.md](predicate-and-spec-design/references/qcp-definition-guide.md) | 公共定义与记法复用（`Zlength`、Record 点号、ID manager、monad/`IF`/`if_else`）。 |
| [review-whitelist.md](predicate-and-spec-design/references/review-whitelist.md) | 默认设计审阅白名单例外。 |
| `references/doc/` | LOS 类比参考示例（`glob_vars_and_defs.v`、`Los_Verify_State_def.v`、`List_Add.c`、`OsSchedPriQueue.c`、`OsSchedTaskQueue.c`、`LOS_TaskCreate.c`），仅作写法参考。 |

### vc-proof
| 文件 | 用途 |
|---|---|
| [SKILL.md](vc-proof/SKILL.md) | Stage 2 QCP 交接清单、工具就绪条件、OS annotation 适配、范围/特化/策略检查、证明顺序与 150 分钟预算。 |

### verification-report
| 文件 | 用途 |
|---|---|
| [SKILL.md](verification-report/SKILL.md) | 阶段收尾与全局一致性检查执行清单。 |
| [reporting-guide.md](verification-report/references/reporting-guide.md) | 报告存放、保留边界、各类报告（设计说明/审阅/源码错误/设计变更/最终报告）写法及增量统计口径。 |
