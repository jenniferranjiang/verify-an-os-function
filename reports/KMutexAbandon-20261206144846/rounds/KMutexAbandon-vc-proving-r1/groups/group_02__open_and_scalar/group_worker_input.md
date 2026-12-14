# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `open_and_scalar`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/KMutexAbandon-vc-proving-r1/groups/group_02__open_and_scalar/KMutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexAbandon_entail_wit_1`, `proof_of_KMutexAbandon_entail_wit_1_split_goal_1`, `proof_of_KMutexAbandon_partial_solve_wit_3_pure`, `proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1`, `proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2`, `proof_of_KMutexAbandon_which_implies_wit_1`, `proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1`, `proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexAbandon_entail_wit_1` — `aggressive_pre_process`

- Split `proof_of_KMutexAbandon_entail_wit_1_split_goal_1`: Use the concrete NULL_PTR definition (=0).
### `proof_of_KMutexAbandon_partial_solve_wit_3_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1`: Use unsigned_Lastnbits_range id 16 with 16 > 0 and expose its lower bound.

- Split `proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2`: Use unsigned_Lastnbits_range id 16, compute 2^16=65536 and expose the strict upper bound.
### `proof_of_KMutexAbandon_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1`: Apply CNotation.addr_of_LE_var_not_zero to the concrete global LE_var k_mutex_id_manager; no ownership premises are needed.

- Split `proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial`: Unfold os_inv and mutex_inv enough to extract the manager resource and the mutex_context pointer equality. Rewrite the abstract manager pointer to the global address. Keep remaining resources and pure facts as a frame, introduce the restoration wand, supply the matching manager, and reassemble exact os_inv.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_02__open_and_scalar/proof_reuse.md`.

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
      "KMutexAbandon-20261206144846",
      "--round",
      "KMutexAbandon-vc-proving-r1",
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
      "KMutexAbandon-20261206144846",
      "--round",
      "KMutexAbandon-vc-proving-r1",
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
      "KMutexAbandon-20261206144846",
      "--round",
      "KMutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "open_and_scalar"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/_coq_builds/KMutexAbandon-vc-proving-r1/group_02/src/.coq_debug/group_02_open_and_scalar.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_02__open_and_scalar/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_02__open_and_scalar/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
