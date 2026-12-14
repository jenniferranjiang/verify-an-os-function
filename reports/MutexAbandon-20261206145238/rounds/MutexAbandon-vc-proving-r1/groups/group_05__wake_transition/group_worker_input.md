# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `wake_transition`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_05__wake_transition/MutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure`, `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1`, `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2`, `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3`, `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4`, `proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc`, `proof_of_LinklistResume_general_ic_entail_mutex_head_ic`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_05__wake_transition/MutexAbandon_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexAbandon_lib.v`
- Every new/adapted helper uses suffix `__wake_transition`. Preserve the seed.

### `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1`: Use original.addr = mutex and the matching updated mutex object in the invariant. Non-null field address follows from store_mutex alignment, representable base address from store_ptr, and the pend_list offset. Frame all other resources.

- Split `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2`: Unfold mutex_pending_head and normalize the identical generated field address expression.

- Split `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3`: Rewrite pending_addrs using its cons equation and discriminate.

- Split `proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4`: Use the mutex disjunct of linklist_pending_nodes. Exhibit the updated original MutexAbs from the first-match mutex_runtime_update; prove membership using the find_addr equation by induction over the input list, and use the unchanged address and pending-list projections.
### `proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc` — `LLM_pre_process`

Take released=after. Normalize the field head to mutex_pending_head. Build mutex_abandon_step with original, waiter, rest and desc, using the observed wakeup effect; the write changes the same found object and count wraps to zero. Consume checked state-set/atomic transition with (KOK,true). Select scheduling branch, extract assign prefix with mutex_abandon_schedule_post. Frame os_inv after and the lock, rewriting original address to mutex. GTrans is trivial.
### `proof_of_LinklistResume_general_ic_entail_mutex_head_ic` — `LLM_pre_process`

Instantiate sg_2=sg, before_2=before and waiting_2=waiting. Drop only the extra specialized head-equality fact from the precondition. Use wand adjunction and the same after witness to transfer the general result unchanged to the specialized result.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_05__wake_transition/proof_reuse.md`.

Search relevant historical blocks when useful. The controller does not search, copy, or rename historical proofs. Decide whether to adapt them and recheck against current inputs.

## Commands

Use these exact argv/cwd objects. Shell-only tools may quote each argument for the actual shell; PowerShell uses `&` with single-quoted arguments and doubled embedded apostrophes. Follow the skill for proof modes, safety, and checks.

```json
{
  "debug": {
    "argv": [
      "/home/xinra/QualifiedCProgramming/.venv/bin/python",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-debug",
      "--run",
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--group",
      "wake_transition"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "development": {
    "argv": [
      "/home/xinra/QualifiedCProgramming/.venv/bin/python",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "wake_transition"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "check": {
    "argv": [
      "/home/xinra/QualifiedCProgramming/.venv/bin/python",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "wake_transition"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/_coq_builds/MutexAbandon-vc-proving-r1/group_05/src/.coq_debug/group_05_wake_transition.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_05__wake_transition/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_05__wake_transition/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
