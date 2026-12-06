# 自动证明文件验收口径更正

用户明确说明：`proof_auto` 中允许保留 `Admitted`，要求将此写入 skill。此前将这些原生生成内容视为整个任务的 blocker、要求扩展 controller 的判断已撤回，不执行该扩展方案。

已同步 OS coordinator、vc-proof、verification-report 及本轮 handoff：原生自动文件按生成一致性和编译检查验收；manual 和新增辅助引理仍须完成证明，不允许把 manual 未证义务移到 auto。

此前统计 Create/Delete/Abandon/getter 的 auto 分别含 37/18/59/10 个 Admitted，只说明生成文件的形式，不作为阻塞项，不统计为本轮新增手工证明。现有 controller 对 auto 检查 freshness 和编译，符合用户指定的验收口径；这不等于声称整个依赖闭包无公理。

本轮函数尚未 verified 的原因是 manual、parent 与 final-check 尚未全部完成，而不是 auto 中存在 Admitted。

## 当前恢复位置

- `GetKTaskDescriptor220-20261206133730`：两个 manual 证明组（read_result、running_slot）均已 controller accepted，6 个主要义务已有组内证明；下一动作为 vc-proving-verify，尚未 parent/final-apply/final-check。auto 文件按用户明确的例外口径保留。
- `MutexCreate220-20261206133521`：annotation、依赖构建与 VC checking 已接纳，13 个 manual 主要义务的四组 plan 已准备；下一动作为 vc-proving-preparing。
- `MutexAbandon220-20261206133637`：annotation 已接纳、依赖构建通过，27 个 manual 主要义务待 VC checking。
- `MutexDelete220-20261206134357`：annotation 已接纳，12 个 manual 主要义务；下一动作为 dune-build。
- 其余 mutex 目标尚未初始化正式 run；不会将已设计或旧版本证明算作本轮 verified。

所有 owner 已停止写入，run/state/分组证明保留，未伪造暂停或done。全量工具回归146通过、33个子测试通过（2项既有fixture限制排除），工作区git diff --check通过；这些工具检查不是函数证明。用户已明确无需扩展 controller，按现有 manual 证明流程继续；此前等待不计入函数证明预算。
