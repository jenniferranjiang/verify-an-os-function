# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `manager_failure`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_01__manager_failure/SemaphoreCreate_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreCreate_entail_wit_4_1`, `proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1`, `proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial`, `proof_of__SemaphoreCreate_entail_wit_4_2`, `proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1`, `proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2`, `proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial`, `proof_of__SemaphoreCreate_entail_wit_5_1`, `proof_of__SemaphoreCreate_partial_solve_wit_6_pure`, `proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_01__manager_failure/SemaphoreCreate_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreCreate_lib.v`
- Every new/adapted helper uses suffix `__manager_failure`. Preserve the seed.

### `proof_of__SemaphoreCreate_entail_wit_4_1` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1`: Use idmanager_first_free_id = None and the manager-full/no-free-ID characterization; unrelated memory need not be unfolded.

- Split `proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial`: Recombine the old semaphore manager/list and other frame chunks into os_inv sg st_lock, using the supplied world and semaphore context facts. Combine insertion-ready ID fields, zero value and nodes, and padding into SemaphoreRaw. Keep the lock token.
### `proof_of__SemaphoreCreate_entail_wit_4_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1`: Use idmanager_min_free_id to derive 0 <= retval, contradicting retval < 0.

- Split `proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2`: Use idmanager_min_free_id to derive 0 <= retval, contradicting retval < 0; derive the requested error equality by ex falso.

- Split `proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial`: Use idmanager_min_free_id to derive 0 <= retval, contradicting retval < 0; no old manager needs to be recovered on this branch.
### `proof_of__SemaphoreCreate_entail_wit_5_1` — `LLM_pre_process`

Select the feasible IdInsert result alternative; both local assertion shapes have retval >= 0 and retval = -KERROR, which contradict positivity of KERROR. Eliminate both entailments using those scalar facts.
### `proof_of__SemaphoreCreate_partial_solve_wit_6_pure` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1`: Unfold Crtos_GTrans and establish the identity transition from st_lock to st_lock.

## Helpers

- None planned.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_01__manager_failure/proof_reuse.md`.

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
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--group",
      "manager_failure"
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
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--target-kind",
      "group-development",
      "--group",
      "manager_failure"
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
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--target-kind",
      "group-check",
      "--group",
      "manager_failure"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/_coq_builds/SemaphoreCreate-vc-proving-r2/group_01/src/.coq_debug/group_01_manager_failure.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_01__manager_failure/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_01__manager_failure/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
