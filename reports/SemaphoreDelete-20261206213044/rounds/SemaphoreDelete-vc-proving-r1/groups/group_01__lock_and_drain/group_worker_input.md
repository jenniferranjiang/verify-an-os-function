# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lock_and_drain`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_01__lock_and_drain/SemaphoreDelete_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreDelete_which_implies_wit_1`, `proof_of__SemaphoreDelete_entail_wit_4_1`, `proof_of__SemaphoreDelete_entail_wit_4_2`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): `proof_of__SemaphoreDelete_which_implies_wit_1_split_goal_1`.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_01__lock_and_drain/SemaphoreDelete_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreDelete_lib.v`
- Every new/adapted helper uses suffix `__lock_and_drain`. Preserve the seed.

### `proof_of__SemaphoreDelete_which_implies_wit_1` — `LLM_pre_process`

Choose the first whole-entailment arm with os_inv present. From the branch range, actual Crtos_RTrans before st_lock, current_task_running st_lock and safeExec of the approved checked operation, apply delete_unreferenced_at_lock as a pure-producing spatial entailment. Preserve the same os_inv via pure extraction and framing. The pure split and emp arm lack os_inv and cannot justify this observation.
### `proof_of__SemaphoreDelete_entail_wit_4_1` — `LLM_pre_process`

Choose the callee's after state for drained and preserve os_inv sg after and the InsideCritical token. Obtain original.pending <> nil from map sched_link_node original.pending <> nil by rewriting an assumed nil list. Keep original membership/ID and pending-clear effect. Derive semaphore_delete_unreferenced id after by semaphore_resume_all_preserves_unreferenced from the st_lock fact and this call's effect.
### `proof_of__SemaphoreDelete_entail_wit_4_2` — `LLM_pre_process`

Choose st_lock as drained. The map of the original pending list is nil, so destruct the list to show it is nil; then semaphore_resume_all_effect is reflexive. The original object supplies the nil semaphore_pending_nodes witness. Return the borrowed pending DLL via the delete_pending_restore wand, keep InsideCritical and reuse the checked unreferenced fact at st_lock.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_01__lock_and_drain/proof_reuse.md`.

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
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--group",
      "lock_and_drain"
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
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "lock_and_drain"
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
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "lock_and_drain"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/_coq_builds/SemaphoreDelete-vc-proving-r1/group_01/src/.coq_debug/group_01_lock_and_drain.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_01__lock_and_drain/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_01__lock_and_drain/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
