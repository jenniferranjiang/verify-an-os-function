# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `removal_views`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_04__removal_views/SemaphoreDelete_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreDelete_which_implies_wit_9`, `proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1`, `proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial`, `proof_of__SemaphoreDelete_which_implies_wit_10`, `proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial`, `proof_of__SemaphoreDelete_partial_solve_wit_18_pure`, `proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1`, `proof_of__SemaphoreDelete_partial_solve_wit_19_pure`, `proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_04__removal_views/SemaphoreDelete_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreDelete_lib.v`
- Every new/adapted helper uses suffix `__removal_views`. Preserve the seed.

### `proof_of__SemaphoreDelete_which_implies_wit_9` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1`: Unfold delete_manager_frame, extract its pure semaphore_context and discard the spatial DLL/frame for this projection.

- Split `proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial`: Unfold delete_manager_frame and rewrite the list decomposition through map_app. The current node reduces to Build_DL_Node current &(sem->link) by current's address equality. Rewrite the list-head pointer to &(k_sem_list) using semaphore_context, then cancel the unchanged DLL plus delete_global_frame.
### `proof_of__SemaphoreDelete_which_implies_wit_10` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial`: Apply retired_to_raw__retired_raw at sem and original.semaphore_value; the retired object owns every local field needed to reassemble SemaphoreRaw.
### `proof_of__SemaphoreDelete_partial_solve_wit_18_pure` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1`: Introduce the binders, use the existing addr_of_LE_var_not_zero fact for k_sem_id_manager, and prove the pure spatial implication without consuming the manager or local cells.
### `proof_of__SemaphoreDelete_partial_solve_wit_19_pure` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1`: The same global named-address fact is independent of resched. Use addr_of_LE_var_not_zero for k_sem_id_manager and frame the resources.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_04__removal_views/proof_reuse.md`.

Search relevant historical blocks when useful. The controller does not search, copy, or rename historical proofs. Decide whether to adapt them and recheck against current inputs.

## Commands

Use these exact argv/cwd objects. Shell-only tools may quote each argument for the actual shell; PowerShell uses `&` with single-quoted arguments and doubled embedded apostrophes. Follow the skill for proof modes, safety, and checks.

```json
{
  "debug": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-debug",
      "--run",
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--group",
      "removal_views"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "development": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "removal_views"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "check": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "removal_views"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/_coq_builds/SemaphoreDelete-vc-proving-r1/group_04/src/.coq_debug/group_04_removal_views.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_04__removal_views/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_04__removal_views/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
