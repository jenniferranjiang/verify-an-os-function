# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `specs_and_constants`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_01__specs_and_constants/LinklistResumeAll_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc`, `proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1`, `proof_of_LinklistResumeAll_entail_wit_2_null_oc`, `proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1`, `proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc`, `proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1`, `proof_of_LinklistResumeAll_return_wit_3_null_oc`, `proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1`, `proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc`, `proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_01__specs_and_constants/LinklistResumeAll_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/LinklistResumeAll_lib.v`
- Every new/adapted helper uses suffix `__specs_and_constants`. Preserve the seed.

### `proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1`: Discharge NULL_PTR = 0 by the project constant definition.
### `proof_of_LinklistResumeAll_entail_wit_2_null_oc` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1`: Discharge NULL_PTR = 0 by the project constant definition.
### `proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1`: Discharge NULL_PTR = 0 by the project constant definition.
### `proof_of_LinklistResumeAll_return_wit_3_null_oc` — `aggressive_pre_process`

- Split `proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1`: Reduce the INVALID constant and match -10, preserving emp.
### `proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc` — `LLM_pre_process`

Choose sg, before, ResumeMutex p and X. The head and the abstract computation reduce to their mutex counterparts (unfold the entry, locked and wrapper definitions). Frame a universally quantified identity postcondition wand, preserving the witness after and the caller continuation.
### `proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic` — `LLM_pre_process`

Instantiate sg and before identically. Extract from os_inv the task part of os_world_wf and the ID manager uniqueness/association at the input state. In each of the general post disjuncts invert get_task_with_idnode_success at the same id: the same bucket permits only one node for that id, and the embedded id addresses determine task via field address injection. Then the descriptor map lookups equate descs, excluding the non-suspended result. Choose the successful after and preserve os_inv. No input-state spatial frame may be retained across this call except the wand capturing pure lookup uniqueness.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_01__specs_and_constants/proof_reuse.md`.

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
      "specs_and_constants"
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
      "specs_and_constants"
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
      "specs_and_constants"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/_coq_builds/LinklistResumeAll-vc-proving-r1/group_01/src/.coq_debug/group_01_specs_and_constants.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_01__specs_and_constants/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_01__specs_and_constants/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
