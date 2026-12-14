# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `initial_running`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_06__initial_running/SemaphoreObtainRuntime_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreObtain_entail_wit_7`, `proof_of__SemaphoreObtain_which_implies_wit_7`, `proof_of__SemaphoreObtain_which_implies_wit_7_split_goal_spatial`, `proof_of__SemaphoreObtain_which_implies_wit_8`, `proof_of__SemaphoreObtain_which_implies_wit_8_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_8`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_06__initial_running/SemaphoreObtainRuntime_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreObtainRuntime_lib.v`
- Every new/adapted helper uses suffix `__initial_running`. Preserve the seed.

### `proof_of__SemaphoreObtain_entail_wit_7` — `LLM_pre_process`

Choose the full entailment. Destruct current_task_running, instantiate running_desc with the map hit, and specialize the checked condition from the original safeExec at the running held state. Apply the resulting entailment to os_inv and use member, ID, zero value and nonzero ticks to obtain ktask_not_os_service; retain the frame.
### `proof_of__SemaphoreObtain_which_implies_wit_7` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_which_implies_wit_7_split_goal_spatial`: Borrow the running-task pointer from assign_inv, apply its restoration wand inside the full os_inv frame, and use the projected address of Assign.os_running_task.
### `proof_of__SemaphoreObtain_which_implies_wit_8` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_which_implies_wit_8_split_goal_spatial`: Use the post-call pointer equality to apply the getter restoration wand, returning os_inv unchanged.
### `proof_of__SemaphoreObtain_entail_wit_8` — `LLM_pre_process`

Choose the full entailment and use running_desc as desc by the exact map hit. Borrow the task exstatus cell from os_inv and supply a wand for storing zero. Preserve task-world and resource predicates under a descriptor update at the same key changing only exstatus; preserve the unchanged critical token.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_06__initial_running/proof_reuse.md`.

Search relevant historical blocks when useful. The controller does not search, copy, or rename historical proofs. Decide whether to adapt them and recheck against current inputs.

## Commands

Use these exact argv/cwd objects. Shell-only tools may quote each argument for the actual shell; PowerShell uses `&` with single-quoted arguments and doubled embedded apostrophes. Follow the skill for proof modes, safety, and checks.

```json
{
  "debug": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-debug",
      "--run",
      "SemaphoreObtainRuntime-20261206213044",
      "--round",
      "SemaphoreObtainRuntime-vc-proving-r1",
      "--group",
      "initial_running"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "development": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreObtainRuntime-20261206213044",
      "--round",
      "SemaphoreObtainRuntime-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "initial_running"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "check": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreObtainRuntime-20261206213044",
      "--round",
      "SemaphoreObtainRuntime-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "initial_running"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/_coq_builds/SemaphoreObtainRuntime-vc-proving-r1/group_06/src/.coq_debug/group_06_initial_running.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_06__initial_running/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_06__initial_running/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
