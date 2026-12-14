# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `pending_and_id`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_03__pending_and_id/SemaphoreDelete_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreDelete_which_implies_wit_4`, `proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial`, `proof_of__SemaphoreDelete_which_implies_wit_5`, `proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1`, `proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial`, `proof_of__SemaphoreDelete_which_implies_wit_6`, `proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial`, `proof_of__SemaphoreDelete_which_implies_wit_7`, `proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial`, `proof_of__SemaphoreDelete_partial_solve_wit_11_pure`, `proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_03__pending_and_id/SemaphoreDelete_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreDelete_lib.v`
- Every new/adapted helper uses suffix `__pending_and_id`. Preserve the seed.

### `proof_of__SemaphoreDelete_which_implies_wit_4` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial`: Rewrite sem = semaphore_addr original. Apply pending_dll_focus__pending_views using original membership and the address equality to extract the actual pending DLL with the expected mapped nodes and its restoring wand.
### `proof_of__SemaphoreDelete_which_implies_wit_5` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1`: Use original as the semaphore_pending_nodes existential witness, with antecedent membership, sem/address equality and reflexivity for the mapped pending list. This assertion is pure; the borrowed DLL and wand need no modification.

- Split `proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial`: Unfold delete_pending_restore and apply wand elimination to the exact borrowed pending DLL (with its unchanged map). Recover os_inv sg st_lock.
### `proof_of__SemaphoreDelete_which_implies_wit_6` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial`: Apply resume_id_cell_focus__id_read_views with original membership, sem/base equality and semaphore_resume_all_effect. It identifies the corresponding current drained member with the same ID; return the nested UShort cell plus its delete_id_restore wand.
### `proof_of__SemaphoreDelete_which_implies_wit_7` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial`: Unfold delete_id_restore and consume the unchanged nested semaphore-ID UShort cell paired with the wand to recover os_inv sg drained.
### `proof_of__SemaphoreDelete_partial_solve_wit_11_pure` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1`: Unfold semaphore_pending_head at retval_3. The lvalue matches the generated pend_list field address definitionally; discharge the pure equality and frame the unchanged heap.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_03__pending_and_id/proof_reuse.md`.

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
      "pending_and_id"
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
      "pending_and_id"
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
      "pending_and_id"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/_coq_builds/SemaphoreDelete-vc-proving-r1/group_03/src/.coq_debug/group_03_pending_and_id.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_03__pending_and_id/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_03__pending_and_id/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
