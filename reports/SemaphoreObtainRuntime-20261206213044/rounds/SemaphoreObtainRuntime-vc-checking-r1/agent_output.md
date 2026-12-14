# Outcome

All 44 current top-level VCs have a route. Proof verification is pending.

## Structural blocker scan

Reviewed semantic branches and the whole-goal pre/post resource shapes. The live lookup hit has the found manager and its restoration wand. Null return on the nonzero branch is inconsistent and the static manager cannot be null. The current task, original semaphore, suspended descriptor, rollback task and second-lock observation have direct scalar or map witnesses in their corresponding branch contexts. The finite wait obtains its task delay pointer from the suspended descriptor. The two state transitions that need the most scrutiny are reassembling the full invariant after the delay update and taking the abstract wait transition at the actual lock observation.

## Annotation comparison review

The handoff lists no failed-VC comparisons. Independently, the finite-wait path explicitly restores the delay-window fact using the suspended state's os_inv before projecting Delay resources. The entry assertS is used only for the non-service property of the running task. Null or inactive delay originates in the LinklistSuspend relation and the pre-suspend running descriptor.

## Split-first decisions

- entail_wit_1_1: 1 provable, 2 provable, 3 provable, 4 provable.
- entail_wit_1_2: 1 provable, 2 provable, 3 provable, 4 provable.
- entail_wit_1_3: 1 provable, 2 provable, 3 provable, 4 provable.
- entail_wit_3_1: 1 provable, 2 provable, spatial provable.
- entail_wit_3_2: 1 provable, 2 provable, spatial provable.
- entail_wit_5: 1 provable, 2 provable, spatial provable.
- entail_wit_6: 1 provable, 2 provable.
- entail_wit_9: 1 provable, 2 provable, spatial provable.
- entail_wit_12_1: 1 provable, spatial provable.
- entail_wit_12_2: 1 provable, spatial provable.
- entail_wit_17: 1 provable, 2 provable, spatial provable.
- partial_solve_wit_19_pure: 1 provable, 2 provable, 3 provable.
- which_implies_wit_1: spatial provable.
- which_implies_wit_2: spatial provable.
- which_implies_wit_3: spatial provable.
- which_implies_wit_6: spatial provable.
- which_implies_wit_7: spatial provable.
- which_implies_wit_8: spatial provable.
- which_implies_wit_10: 1 not provable.
- which_implies_wit_12: spatial provable.


The pure delay-window split has no invariant premise. Its universally quantified state can contain an active delay outside the tick window. The whole VC has a full os_inv entailment route and uses os_inv_delay_window. All other parents with split goals use aggressive_pre_process. Parents without splits and the delay-window parent use LLM_pre_process.

## Proof patterns and grouping

- Recover separately-owned fields or subresources and retain a wand to reconstruct the owning invariant. Match the actual pointer, old or new field value, and state before applying the wand.
- For atomic transitions, select the actual held state from the rely relation and current-running fact. Use the corresponding normal step of the abstract program and its safeExec continuation at the concrete post-state.
- Keep the status continuation separate from the initial lock. It checks the cached task at the later lock observation and reads only the fields justified by the new invariant.
- Keep the rollback ID loan and failure transition together. The ID must identify the same task and descriptor to contradict the nonsuspended branch and to establish the successful wakeup branch.
- Put the finite-delay frame and schedule continuations first. The scheduler cases separate finite timeout from the forever sentinel. Remaining paths are grouped by their common spatial resource and program branch. The per-target strategy and the current VC differences are in group_plan.json.

## Risks

The delay-frame restoration has to account for the current scheduler, task-world, and inter-module queue predicates under an update to the delay field. Its exact frame is case-local. The rollback proof needs the current correspondence between task map and ID manager; a duplicate or unrelated task-ID witness cannot justify the step.
