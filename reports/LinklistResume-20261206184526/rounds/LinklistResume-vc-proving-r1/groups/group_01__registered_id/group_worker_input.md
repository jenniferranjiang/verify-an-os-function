# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `registered_id`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_01__registered_id/LinklistResume_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResume_which_implies_wit_11`, `proof_of_LinklistResume_which_implies_wit_12`, `proof_of_LinklistResume_which_implies_wit_13`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_01__registered_id/LinklistResume_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/LinklistResume_lib.v`
- Every new/adapted helper uses suffix `__registered_id`. Preserve the seed.

### `proof_of_LinklistResume_which_implies_wit_11` — `LLM_pre_process`

Open task_inv from os_inv. task_wf_map_present gives task in task_ptr_list; use task_wf_id_nodes permutation to find the ID-node record at the actual embedded address in flattened manager buckets. Select its concrete task_id and use manager link/bucket/range invariants plus idmax context and stored UShort validity for get_task_with_idnode_success and 0 <= id < 65536. Borrow only the nested TaskDescriptor.id.id UShort slot by decomposing its original bucket chain, preserving the rest in a wand that rebuilds the same manager and os_inv. The descriptor lookup and SUSPEND premise retained by this VC are for the same target.
### `proof_of_LinklistResume_which_implies_wit_12` — `LLM_pre_process`

Open task_inv from os_inv. task_wf_map_present gives task in task_ptr_list; use task_wf_id_nodes permutation to find the ID-node record at the actual embedded address in flattened manager buckets. Select its concrete task_id and use manager link/bucket/range invariants plus idmax context and stored UShort validity for get_task_with_idnode_success and 0 <= id < 65536. Borrow only the nested TaskDescriptor.id.id UShort slot by decomposing its original bucket chain, preserving the rest in a wand that rebuilds the same manager and os_inv. The descriptor lookup and SUSPEND premise retained by this VC are for the same target.
### `proof_of_LinklistResume_which_implies_wit_13` — `LLM_pre_process`

Open task_inv from os_inv. task_wf_map_present gives task in task_ptr_list; use task_wf_id_nodes permutation to find the ID-node record at the actual embedded address in flattened manager buckets. Select its concrete task_id and use manager link/bucket/range invariants plus idmax context and stored UShort validity for get_task_with_idnode_success and 0 <= id < 65536. Borrow only the nested TaskDescriptor.id.id UShort slot by decomposing its original bucket chain, preserving the rest in a wand that rebuilds the same manager and os_inv. The descriptor lookup and SUSPEND premise retained by this VC are for the same target.

## Helpers

- `borrow_registered_task_id__registered_id` (local): Derive existence, validity, lookup and slot-restoring wand for a task present in the descriptor map. Obtain task list membership/ID-node existence from task_world_wf, then use store_idmanager validity plus actual bucket/store_ushort to supply range and heap ownership.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_01__registered_id/proof_reuse.md`.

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
      "LinklistResume-20261206184526",
      "--round",
      "LinklistResume-vc-proving-r1",
      "--group",
      "registered_id"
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
      "LinklistResume-20261206184526",
      "--round",
      "LinklistResume-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "registered_id"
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
      "LinklistResume-20261206184526",
      "--round",
      "LinklistResume-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "registered_id"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/_coq_builds/LinklistResume-vc-proving-r1/group_01/src/.coq_debug/group_01_registered_id.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_01__registered_id/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_01__registered_id/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
