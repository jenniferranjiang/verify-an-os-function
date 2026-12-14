# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `open_and_scalar`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/KMutexObtain-vc-proving-r1/groups/group_02__open_and_scalar/KMutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexObtain_entail_wit_1`, `proof_of_KMutexObtain_entail_wit_1_split_goal_1`, `proof_of_KMutexObtain_partial_solve_wit_3_pure`, `proof_of_KMutexObtain_partial_solve_wit_3_pure_split_goal_1`, `proof_of_KMutexObtain_partial_solve_wit_3_pure_split_goal_2`, `proof_of_KMutexObtain_which_implies_wit_1`, `proof_of_KMutexObtain_which_implies_wit_1_split_goal_1`, `proof_of_KMutexObtain_which_implies_wit_1_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexObtain_entail_wit_1` — `aggressive_pre_process`

- Split `proof_of_KMutexObtain_entail_wit_1_split_goal_1`: Reduce NULL_PTR to 0; no spatial resource is needed.
### `proof_of_KMutexObtain_partial_solve_wit_3_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexObtain_partial_solve_wit_3_pure_split_goal_1`: Use unsigned_last_nbits range with width 16 and project the lower bound.

- Split `proof_of_KMutexObtain_partial_solve_wit_3_pure_split_goal_2`: Use unsigned_last_nbits range with width 16 and normalize 2^16 to 65536 for the upper bound.
### `proof_of_KMutexObtain_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of_KMutexObtain_which_implies_wit_1_split_goal_1`: Extract the stable global mutex context from os_inv/os_world_wf and obtain the nonzero concrete manager address.

- Split `proof_of_KMutexObtain_which_implies_wit_1_split_goal_spatial`: Open os_inv, isolate mutex_inv, and split out its unchanged manager component. Move all other resources including global and mutex pure contexts into the residual frame. Use wand introduction to reinsert the same manager resource and reassemble mutex_inv and os_inv.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_02__open_and_scalar/proof_reuse.md`.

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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
      "--group",
      "open_and_scalar"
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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "open_and_scalar"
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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "open_and_scalar"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/_coq_builds/KMutexObtain-vc-proving-r1/group_02/src/.coq_debug/group_02_open_and_scalar.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_02__open_and_scalar/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_02__open_and_scalar/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
