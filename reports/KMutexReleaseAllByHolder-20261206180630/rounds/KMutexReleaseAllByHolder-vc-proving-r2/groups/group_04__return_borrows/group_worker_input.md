# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `return_borrows`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_04__return_borrows/KMutexReleaseAllByHolder_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexReleaseAllByHolder_which_implies_wit_4`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_7`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_9`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_13`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_16`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_20`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_04__return_borrows/KMutexReleaseAllByHolder_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/KMutexReleaseAllByHolder_lib.v`
- Every new/adapted helper uses suffix `__return_borrows`. Preserve the seed.

### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_4` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial`: Cancel identity facts, apply the recorded recovery wand to the specified matching field tuple, and return the same os_inv.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_7` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial`: Cancel identity facts, apply the recorded recovery wand to the specified matching field tuple, and return the same os_inv.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_9` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial`: Cancel identity facts, apply the recorded recovery wand to the specified matching field tuple, and return the same os_inv.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_13` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial`: Cancel identity facts, apply the recorded recovery wand to the specified matching field tuple, and return the same os_inv.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_16` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial`: Cancel identity facts, apply the recorded recovery wand to the specified matching field tuple, and return the same os_inv.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_20` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial`: Cancel identity facts, apply the recorded recovery wand to the specified matching field tuple, and return the same os_inv.

## Helpers

- None planned.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_04__return_borrows/proof_reuse.md`.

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
      "return_borrows"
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
      "return_borrows"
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
      "return_borrows"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/_coq_builds/KMutexReleaseAllByHolder-vc-proving-r2/group_04/src/.coq_debug/group_04_return_borrows.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_04__return_borrows/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_04__return_borrows/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
