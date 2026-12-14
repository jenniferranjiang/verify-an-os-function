# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `suspend`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_07__suspend/SemaphoreObtainRuntime_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreObtain_entail_wit_9`, `proof_of__SemaphoreObtain_entail_wit_9_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_9_split_goal_2`, `proof_of__SemaphoreObtain_entail_wit_9_split_goal_spatial`, `proof_of__SemaphoreObtain_partial_solve_wit_19_pure`, `proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1`, `proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2`, `proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3`, `proof_of__SemaphoreObtain_entail_wit_10`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_07__suspend/SemaphoreObtainRuntime_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreObtainRuntime_lib.v`
- Every new/adapted helper uses suffix `__suspend`. Preserve the seed.

### `proof_of__SemaphoreObtain_entail_wit_9` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_9_split_goal_1`: Use the known current descriptor map hit, running stat and non-service premise; clear_status changes only exstatus and preserves all suspend-admissibility projections.

- Split `proof_of__SemaphoreObtain_entail_wit_9_split_goal_2`: The selected semaphore and its waiter sequence are untouched by clear_status; use the member witness to establish the pending-head relation.

- Split `proof_of__SemaphoreObtain_entail_wit_9_split_goal_spatial`: Consume the exstatus-zero cell with its restoration wand; frame the initial lock state.
### `proof_of__SemaphoreObtain_partial_solve_wit_19_pure` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1`: Unfold semaphore_pending_head and compare the same field address.

- Split `proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2`: Clear-status leaves os_assign unchanged; use task = running.

- Split `proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3`: Use the same task and the updated map entry: the replaced descriptor changes only exstatus, so its scheduling status remains TSK_RUNNING.
### `proof_of__SemaphoreObtain_entail_wit_10` — `LLM_pre_process`

Use the actual after state as suspended and the descriptor from linklist_suspend_prio_running_post as sd, justified by the running descriptor of the clear-status state. Split the null/inactive disjunction and frame the unchanged resources.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_07__suspend/proof_reuse.md`.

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
      "suspend"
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
      "suspend"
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
      "suspend"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/_coq_builds/SemaphoreObtainRuntime-vc-proving-r1/group_07/src/.coq_debug/group_07_suspend.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_07__suspend/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_07__suspend/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
