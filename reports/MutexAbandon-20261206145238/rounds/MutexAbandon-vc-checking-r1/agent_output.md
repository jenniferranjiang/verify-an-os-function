# Outcome

Plan for all 27 current manual witnesses.

## Structural Blocker Scan

All parent declarations checked. No definite countermodel. The queued reconstruction uses waiter for both holder and the task priority cell, and the else/return paths keep the appropriate lock, result, and address bridge. Getter and scheduler continuations pick the state observed by the matching critical resource.

## Annotation Comparison Review

Current handoff contains no comparison entries. In the current wit_15 both sides use the same waiter address and the wand consumes exactly the four fields.

## Proof-Mode Decisions

- `proof_of__MutexAbandon_entail_wit_1_nonnull_oc`: `proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_entail_wit_2_null`: `proof_of__MutexAbandon_entail_wit_2_null_split_goal_1` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_entail_wit_3_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_entail_wit_4_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_entail_wit_5_nonnull_oc`: `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1` provable, `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2` provable, `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_return_wit_1_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_return_wit_2_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_return_wit_3_nonnull_oc`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_return_wit_4_null`: `proof_of__MutexAbandon_return_wit_4_null_split_goal_1` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure`: `proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure`: `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1` provable, `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2` provable, `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3` provable, `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_1`: `proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_3`: `proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_4`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_5`: `proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_6`: `proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_8`: `proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_9`: `proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_10`: no splits; whole goal LLM_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_12`: `proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_13`: `proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_15`: `proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of__MutexAbandon_which_implies_wit_16`: `proof_of__MutexAbandon_which_implies_wit_16_split_goal_1` provable, `proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial` provable; aggressive_pre_process.

- `proof_of_LinklistResume_general_ic_entail_mutex_head_ic`: no splits; whole goal LLM_pre_process.

## Common Proof Patterns

For borrowed fields, restore the protected state with the explicit wand. For first-match field updates, split the global mutex DLL once and preserve identity, ID-manager inputs, and pending address projections. For lock transitions use the checked observation and the corresponding constructor of mutex_abandon_step.

## VC Deltas

The group plan records strategies only for selected targets. Queued waiting requires a nonempty DLL linked to a registered task and a separate update of mutex fields; the empty and recursive branches retain their own concrete truncated values.

## Grouping Decisions

Entry, owner reads, failed-owner exstatus, pending-resource handoff, non-waking releases, waking release, and final return are separate. The multi-field reconstruction and branch refinement have the highest risk.

## Risks or Blockers

Case-specific invariant reconstruction and safeExec sequencing may require additional local proof factoring. No confirmed semantic blocker.
