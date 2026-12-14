# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `initial_status_holder`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_04__initial_status_holder/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_which_implies_wit_1`, `proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_2`, `proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_3`, `proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_5`, `proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_12`, `proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_13`, `proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_04__initial_status_holder/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__initial_status_holder`. Preserve the seed.

### `proof_of__MutexObtain_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial`: Use task_inv map lookup to expose the cached descriptor exstatus slot. Wand-intro the replacement slot, rewrite the same-key descriptor update and close os_inv with all non-exstatus fields preserved. Initial slot contains desc.tdExstatus and replacement is KOK.
### `proof_of__MutexObtain_which_implies_wit_2` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial`: Apply the restore wand to the exact KOK exstatus resource and frame any unrelated memory to recover cleared os_inv.
### `proof_of__MutexObtain_which_implies_wit_3` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial`: Project unchanged mutex list through status update, split mutex invariant by address, borrow holder and restore unchanged object and frame.
### `proof_of__MutexObtain_which_implies_wit_5` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial`: Apply the restore wand to the exact unchanged holder resource and frame any unrelated memory to recover cleared os_inv.
### `proof_of__MutexObtain_which_implies_wit_12` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial`: Apply the restore wand to the exact unchanged holder resource and frame any unrelated memory to recover cleared os_inv in the other-holder path.
### `proof_of__MutexObtain_which_implies_wit_13` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial`: Expose val from the matching mutex, leaving unchanged restoration frame; close with the same UShort value.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_04__initial_status_holder/proof_reuse.md`.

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
      "initial_status_holder"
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
      "initial_status_holder"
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
      "initial_status_holder"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_04/src/.coq_debug/group_04_initial_status_holder.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_04__initial_status_holder/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_04__initial_status_holder/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
