# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `registered_id`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_06__registered_id/LinklistResumeAll_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResumeAll_which_implies_wit_13`, `proof_of_LinklistResumeAll_which_implies_wit_14`, `proof_of_LinklistResumeAll_which_implies_wit_17`, `proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial`, `proof_of_LinklistResumeAll_which_implies_wit_18`, `proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_06__registered_id/LinklistResumeAll_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/LinklistResumeAll_lib.v`
- Every new/adapted helper uses suffix `__registered_id`. Preserve the seed.

### `proof_of_LinklistResumeAll_which_implies_wit_13` — `LLM_pre_process`

Use the preserved TSK_SUSPEND fact, plus the before lookup to compute the marked descriptor lookup and unchanged status. Open task registration from os_inv of the marked state, find the matching ID bucket occurrence with the embedded task ID address and join manager query plus membership into get_task_with_idnode_success. Borrow the exact UShort slot, derive its 16-bit bounds, and preserve a wand to restore the marked invariant.
### `proof_of_LinklistResumeAll_which_implies_wit_14` — `LLM_pre_process`

Use the preserved TSK_SUSPEND fact, plus the before lookup to compute the marked descriptor lookup and unchanged status. Open task registration from os_inv of the marked state, find the matching ID bucket occurrence with the embedded task ID address and join manager query plus membership into get_task_with_idnode_success. Borrow the exact UShort slot, derive its 16-bit bounds, and preserve a wand to restore the marked invariant.
### `proof_of_LinklistResumeAll_which_implies_wit_17` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial`: Unfold mutex_resume_id_restore and eliminate the wand with the supplied UShort cell.
### `proof_of_LinklistResumeAll_which_implies_wit_18` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial`: Unfold mutex_resume_id_restore and eliminate the wand with the supplied UShort cell.

## Helpers

- `borrow_registered_task_id__registered_id` (local): Within os_inv, combine task world registration and ID manager membership to expose the target ID slot with valid ushort value, registered lookup and a wand to restore the precise OS invariant. Inputs are the marked descriptor lookup and common frame.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_06__registered_id/proof_reuse.md`.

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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "registered_id"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/_coq_builds/LinklistResumeAll-vc-proving-r1/group_06/src/.coq_debug/group_06_registered_id.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_06__registered_id/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_06__registered_id/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
