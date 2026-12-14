# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `recursive_acquire`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_05__recursive_acquire/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_which_implies_wit_6`, `proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_8`, `proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_10`, `proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_11`, `proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_9_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_05__recursive_acquire/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__recursive_acquire`. Preserve the seed.

### `proof_of__MutexObtain_which_implies_wit_6` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial`: Expose recursive_cnt from the selected mutex and build unchanged restore wand.
### `proof_of__MutexObtain_which_implies_wit_8` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial`: Apply the restore wand to the exact recursive_cnt resource and frame any unrelated memory to recover cleared os_inv at saturation.
### `proof_of__MutexObtain_which_implies_wit_10` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial`: Apply the restore wand to the exact old recursive_cnt resource and frame any unrelated memory to recover cleared os_inv before borrowing for increment.
### `proof_of__MutexObtain_which_implies_wit_11` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial`: Borrow the old count with a restore wand expecting the modular 8-bit increment. Rebuild only that field of the first matched object, with its manager/list/pending identity and the global frame unchanged.
### `proof_of__MutexObtain_entail_wit_9_nonnull_oc` — `LLM_pre_process`

Choose held/final from supplied recursive-count update. Consume count restore wand and preserve local pointer bridge. Select recursive successful atomic step from held by holder=cached, count≠255, then ret KOK continuation and configured GTrans.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_05__recursive_acquire/proof_reuse.md`.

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
      "recursive_acquire"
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
      "recursive_acquire"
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
      "recursive_acquire"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_05/src/.coq_debug/group_05_recursive_acquire.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_05__recursive_acquire/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_05__recursive_acquire/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
