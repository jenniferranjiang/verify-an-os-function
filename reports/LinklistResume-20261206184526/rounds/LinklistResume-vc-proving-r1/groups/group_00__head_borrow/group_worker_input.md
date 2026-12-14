# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `head_borrow`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_00__head_borrow/LinklistResume_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResume_which_implies_wit_2`, `proof_of_LinklistResume_which_implies_wit_3`, `proof_of_LinklistResume_which_implies_wit_4`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_00__head_borrow/LinklistResume_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/LinklistResume_lib.v`
- Every new/adapted helper uses suffix `__head_borrow`. Preserve the seed.

### `proof_of_LinklistResume_which_implies_wit_2` — `LLM_pre_process`

Take the spatial alternative and destruct nonempty waiting as target :: rest. Unfold linklist_pending_nodes to select the actual semaphore, mutex, or event object via In and its head equality. Extract task_world_wf and os_world_wf from os_inv. In the selected module DLL cut at the owned object's list node; within its waiting DLL expose exactly sentinel node_next and the first payload pure_suspend_sched_link. Use the payload for descriptor lookup/SUSPEND and task_wf_aligned for address alignment. Existentials are target, rest, and that descriptor. Return the borrowed next slot with a wand built by reconstructing inner DLL, outer object and module DLL, then assembling the original os_inv frame. Resource stays at the very same list_2 address.
### `proof_of_LinklistResume_which_implies_wit_3` — `LLM_pre_process`

Take the spatial alternative and destruct nonempty waiting as target :: rest. Unfold linklist_pending_nodes to select the actual semaphore, mutex, or event object via In and its head equality. Extract task_world_wf and os_world_wf from os_inv. In the selected module DLL cut at the owned object's list node; within its waiting DLL expose exactly sentinel node_next and the first payload pure_suspend_sched_link. Use the payload for descriptor lookup/SUSPEND and task_wf_aligned for address alignment. Existentials are target, rest, and that descriptor. Return the borrowed next slot with a wand built by reconstructing inner DLL, outer object and module DLL, then assembling the original os_inv frame. Resource stays at the very same list_2 address.
### `proof_of_LinklistResume_which_implies_wit_4` — `LLM_pre_process`

Take the spatial alternative and destruct nonempty waiting as target :: rest. Unfold linklist_pending_nodes to select the actual semaphore, mutex, or event object via In and its head equality. Extract task_world_wf and os_world_wf from os_inv. In the selected module DLL cut at the owned object's list node; within its waiting DLL expose exactly sentinel node_next and the first payload pure_suspend_sched_link. Use the payload for descriptor lookup/SUSPEND and task_wf_aligned for address alignment. Existentials are target, rest, and that descriptor. Return the borrowed next slot with a wand built by reconstructing inner DLL, outer object and module DLL, then assembling the original os_inv frame. Resource stays at the very same list_2 address.

## Helpers

- `borrow_selected_head__head_borrow` (local): For sg,before,head,target,rest and linklist_pending_nodes head before (target::rest), derive the owned head-next slot, descriptor lookup/SUSPEND/alignment, and its restoration wand from os_inv. Factor sentinel borrowing over generic waiting DLL, then cut the chosen member of each outer IPC DLL and frame untouched modules.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_00__head_borrow/proof_reuse.md`.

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
      "head_borrow"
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
      "head_borrow"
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
      "head_borrow"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/_coq_builds/LinklistResume-vc-proving-r1/group_00/src/.coq_debug/group_00_head_borrow.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_00__head_borrow/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_00__head_borrow/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
