# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `numeric_entry`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_01__numeric_entry/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_1_nonnull_oc`, `proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_2_null`, `proof_of__MutexObtain_entail_wit_2_null_split_goal_1`, `proof_of__MutexObtain_entail_wit_3_nonnull_oc`, `proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_4_null`, `proof_of__MutexObtain_entail_wit_4_null_split_goal_1`, `proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure`, `proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1`, `proof_of__MutexObtain_return_wit_9_null`, `proof_of__MutexObtain_return_wit_9_null_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_01__numeric_entry/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__numeric_entry`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_1_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1`: Unfold NULL_PTR; reflexivity.
### `proof_of__MutexObtain_entail_wit_2_null` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_2_null_split_goal_1`: Unfold NULL_PTR; reflexivity.
### `proof_of__MutexObtain_entail_wit_3_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1`: Unfold KOK; reflexivity.
### `proof_of__MutexObtain_entail_wit_4_null` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_4_null_split_goal_1`: Unfold KOK; reflexivity.
### `proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1`: Unfold KOK and prove equality independent of frame.
### `proof_of__MutexObtain_return_wit_9_null` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_return_wit_9_null_split_goal_1`: Unfold INVALID to 10.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_01__numeric_entry/proof_reuse.md`.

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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--group",
      "numeric_entry"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "numeric_entry"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "numeric_entry"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_01/src/.coq_debug/group_01_numeric_entry.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_01__numeric_entry/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_01__numeric_entry/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
