# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `running_slot`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/GetKTaskDescriptor220-vc-proving-r1/groups/group_01__running_slot/GetKTaskDescriptor220_proof_manual.v`.
- Editable proof spans: `proof_of_GetKTaskDescriptor_which_implies_wit_1`, `proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial`, `proof_of_GetKTaskDescriptor_which_implies_wit_2`, `proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/GetKTaskDescriptor220-vc-proving-r1/groups/group_01__running_slot/GetKTaskDescriptor220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/task/GetKTaskDescriptor220_lib.v`
- Every new/adapted helper uses suffix `__running_slot`. Preserve the seed.

### `proof_of_GetKTaskDescriptor_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial`: Unfold os_inv enough to extract its os_world_wf pure fact and assign_inv spatial component. From os_wf_context and os_global_context obtain assign_context, hence sg.(os_assign_stable).(assign_ptr) = &("Assign"). Unfold assign_inv, rewrite this address equality, and expose exactly the os_running_task Ptr cell with value current.(os_assign).(assignRunningTask). Keep every other heap resource and pure well-formedness fact as the frame. Introduce the wand for this same cell by wand adjunction: assuming its return, cancel the cell with the retained frame and fold assign_inv and os_inv back. The state remains current throughout and the borrowed cell is not duplicated.
### `proof_of_GetKTaskDescriptor_which_implies_wit_2` — `aggressive_pre_process`

- Split `proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial`: The antecedent consists exactly of the running Ptr cell P and wand P (os_inv sg current). Normalize store_ptr/Ptr notation if necessary, then apply separating-implication elimination (wand modus ponens) to obtain os_inv sg current. There are no existential witnesses, pure premises, or state changes.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-proving-r1/groups/group_01__running_slot/proof_reuse.md`.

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
      "GetKTaskDescriptor220-20261206133730",
      "--round",
      "GetKTaskDescriptor220-vc-proving-r1",
      "--group",
      "running_slot"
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
      "GetKTaskDescriptor220-20261206133730",
      "--round",
      "GetKTaskDescriptor220-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "running_slot"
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
      "GetKTaskDescriptor220-20261206133730",
      "--round",
      "GetKTaskDescriptor220-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "running_slot"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/_coq_builds/GetKTaskDescriptor220-vc-proving-r1/group_01/src/.coq_debug/group_01_running_slot.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-proving-r1/groups/group_01__running_slot/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-proving-r1/groups/group_01__running_slot/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
