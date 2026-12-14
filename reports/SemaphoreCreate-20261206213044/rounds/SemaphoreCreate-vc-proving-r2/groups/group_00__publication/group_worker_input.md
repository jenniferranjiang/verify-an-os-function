# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `publication`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_00__publication/SemaphoreCreate_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreCreate_entail_wit_6`, `proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial`, `proof_of__SemaphoreCreate_entail_wit_7`, `proof_of__SemaphoreCreate_entail_wit_7_split_goal_1`, `proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial`, `proof_of__SemaphoreCreate_partial_solve_wit_8_pure`, `proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_00__publication/SemaphoreCreate_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreCreate_lib.v`
- Every new/adapted helper uses suffix `__publication`. Preserve the seed.

### `proof_of__SemaphoreCreate_entail_wit_6` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial`: Apply new_object_payload__list_prepare to the self-linked pending sentinel, value field, padding and zero management link. Discharge its alignment and nonzero premises from PreH; frame the linked ID manager, DLL and unaffected global resources.
### `proof_of__SemaphoreCreate_entail_wit_7` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_entail_wit_7_split_goal_1`: Unfold Crtos_GTrans and show the Semaphore publication transition, instantiating the resulting state with replace_semaphores (semaphore_publish sem id val (os_semaphores st_lock)) st_lock.

- Split `proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial`: Rewrite dll_insert_after_dispatch at its head to cons the new Semaphore node. Rewrite the new manager using published_manager__publish with hoffset=16 from semaphore_context. Update world well-formedness with published_world_wf__publish, task_inv using task_inv_replace__publish and queue references using dataqueue_inv_publish__publish. Reassemble os_inv in the published state while framing all other resources.
### `proof_of__SemaphoreCreate_partial_solve_wit_8_pure` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1`: Unfold dll_insert_anchor and select the sentinel/head alternative by reflexivity; the list and detached link remain framed.

## Helpers

- None planned.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_00__publication/proof_reuse.md`.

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
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--group",
      "publication"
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
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--target-kind",
      "group-development",
      "--group",
      "publication"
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
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--target-kind",
      "group-check",
      "--group",
      "publication"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/_coq_builds/SemaphoreCreate-vc-proving-r2/group_00/src/.coq_debug/group_00_publication.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_00__publication/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_00__publication/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
