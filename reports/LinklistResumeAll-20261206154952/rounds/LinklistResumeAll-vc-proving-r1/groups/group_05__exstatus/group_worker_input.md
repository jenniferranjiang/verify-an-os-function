# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `exstatus`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_05__exstatus/LinklistResumeAll_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResumeAll_which_implies_wit_9`, `proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial`, `proof_of_LinklistResumeAll_which_implies_wit_10`, `proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial`, `proof_of_LinklistResumeAll_which_implies_wit_11`, `proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial`, `proof_of_LinklistResumeAll_which_implies_wit_12`, `proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial`, `proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure`, `proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1`, `proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure`, `proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_05__exstatus/LinklistResumeAll_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/LinklistResumeAll_lib.v`
- Every new/adapted helper uses suffix `__exstatus`. Preserve the seed.

### `proof_of_LinklistResumeAll_which_implies_wit_9` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial`: With exact descriptor map lookup, split the exstatus owner and borrow the concrete Int slot. Frame everything else, showing replace_task_desc_map at target changes only tdExstatus=-KERROR and leaves scheduler, delay, all queue predicates and global consistency unchanged. The returned wand consumes the new value to reconstruct os_inv at mutex_delete_set_exstatus.
### `proof_of_LinklistResumeAll_which_implies_wit_10` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial`: With exact descriptor map lookup, split the exstatus owner and borrow the concrete Int slot. Frame everything else, showing replace_task_desc_map at target changes only tdExstatus=-KERROR and leaves scheduler, delay, all queue predicates and global consistency unchanged. The returned wand consumes the new value to reconstruct os_inv at mutex_delete_set_exstatus.
### `proof_of_LinklistResumeAll_which_implies_wit_11` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial`: Unfold mutex_resume_exstatus_restore and apply wand elimination to the new Int cell. The exact target and value agree syntactically.
### `proof_of_LinklistResumeAll_which_implies_wit_12` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial`: Unfold mutex_resume_exstatus_restore and apply wand elimination to the new Int cell. The exact target and value agree syntactically.
### `proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1`: Normalize KERROR to 1 to equate the concrete -1 store with the modeled -KERROR.
### `proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1`: Normalize KERROR to 1, keeping the field address and frame unchanged.

## Helpers

- `borrow_exstatus_for_error__exstatus` (local): From os_inv and exact target lookup expose its exstatus cell and a restore wand for the marked state. Prove field-only map update stability of the remaining os_inv components using their projections.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_05__exstatus/proof_reuse.md`.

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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
      "--group",
      "exstatus"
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "exstatus"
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "exstatus"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/_coq_builds/LinklistResumeAll-vc-proving-r1/group_05/src/.coq_debug/group_05_exstatus.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_05__exstatus/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_05__exstatus/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
