# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `entry_checks`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_00__entry_checks/MutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of__MutexAbandon_entail_wit_1_nonnull_oc`, `proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1`, `proof_of__MutexAbandon_entail_wit_2_null`, `proof_of__MutexAbandon_entail_wit_2_null_split_goal_1`, `proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure`, `proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1`, `proof_of__MutexAbandon_entail_wit_3_nonnull_oc`, `proof_of__MutexAbandon_entail_wit_4_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_00__entry_checks/MutexAbandon_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexAbandon_lib.v`
- Every new/adapted helper uses suffix `__entry_checks`. Preserve the seed.

### `proof_of__MutexAbandon_entail_wit_1_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1`: Unfold NULL_PTR for the pure constant equality. The previous int bounds and nonnull guard need no spatial resources.
### `proof_of__MutexAbandon_entail_wit_2_null` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_entail_wit_2_null_split_goal_1`: Unfold NULL_PTR. The null version has the same constant equality.
### `proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1`: Unfold abs_mutex_abandon as a bind from the getter to mutex_abandon_after_get. Use the safeExec bind-prefix rule with continuation mutex_abandon_get_post, which encodes the continuation at exactly the intermediate state-set. Frame the local variables and OC resource.
### `proof_of__MutexAbandon_entail_wit_3_nonnull_oc` — `LLM_pre_process`

Use the first disjunct with seen=after. Unfold safeExec for return, noting that LastSeen after is equality at its rely set. Apply mutex_abandon_get_post at that same state-set, then frame OutsideCritical.
### `proof_of__MutexAbandon_entail_wit_4_nonnull_oc` — `LLM_pre_process`

Choose held=current. From safeExec through the initial assertS, recover mutex_runtime_entry on LastSeen seen. Apply to current using RTrans, running and os_inv. The mutex_present witness yields first find_addr success and matching address. Preserve the lock and invariant.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_00__entry_checks/proof_reuse.md`.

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
      "entry_checks"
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
      "entry_checks"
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
      "entry_checks"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/_coq_builds/MutexAbandon-vc-proving-r1/group_00/src/.coq_debug/group_00_entry_checks.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_00__entry_checks/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_00__entry_checks/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
