# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `pure_calls`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_07__pure_calls/KMutexReleaseAllByHolder_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure`, `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1`, `proof_of_LinklistResume_general_ic_entail_mutex_head_ic`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_07__pure_calls/KMutexReleaseAllByHolder_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/KMutexReleaseAllByHolder_lib.v`
- Every new/adapted helper uses suffix `__pure_calls`. Preserve the seed.

### `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1`: Rewrite current equation and project replace_mutexes.
### `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1`: Rewrite current/suffix; normalize app_assoc on original singleton.
### `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1`: Rewrite current and reduce mutex projection.
### `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1`: Rewrite retval=original.addr, use valid_store_ptr on retained local mutex value to infer nonnegative base. ABI and alignment give wait-head=base+20, distinct from NULL_PTR.

- Split `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2`: Unfold mutex_pending_head.

- Split `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3`: Original.pending is target::rest, alternatively map is nonempty.
### `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1`: Rewrite post and committed equations and project replace_mutexes.
### `proof_of_LinklistResume_general_ic_entail_mutex_head_ic` — `LLM_pre_process`

Choose same sg, before and waiting for generalized precondition, preserving os_inv. Use identity continuation wand framing emp; return same after witness without needing a callee proof.

## Helpers

- None planned.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_07__pure_calls/proof_reuse.md`.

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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r2",
      "--group",
      "pure_calls"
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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r2",
      "--target-kind",
      "group-development",
      "--group",
      "pure_calls"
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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r2",
      "--target-kind",
      "group-check",
      "--group",
      "pure_calls"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/_coq_builds/KMutexReleaseAllByHolder-vc-proving-r2/group_07/src/.coq_debug/group_07_pure_calls.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_07__pure_calls/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_07__pure_calls/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
