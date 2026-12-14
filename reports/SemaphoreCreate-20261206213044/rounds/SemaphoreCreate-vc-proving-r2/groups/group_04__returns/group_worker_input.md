# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `returns`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_04__returns/SemaphoreCreate_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreCreate_return_wit_1`, `proof_of__SemaphoreCreate_return_wit_2`, `proof_of__SemaphoreCreate_return_wit_3`, `proof_of__SemaphoreCreate_return_wit_4`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_04__returns/SemaphoreCreate_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreCreate_lib.v`
- Every new/adapted helper uses suffix `__returns`. Preserve the seed.

### `proof_of__SemaphoreCreate_return_wit_1` — `LLM_pre_process`

Choose the successful nonnegative ID branch, with after_2 the published replace_semaphores state already owned under OutsideCritical. Derive the successful locked create step from the min-free-ID and fresh-address facts, then apply atomic_normal_return__returns with Crtos_RTrans and current_task_running.
### `proof_of__SemaphoreCreate_return_wit_2` — `LLM_pre_process`

Handle both framed and pure-only return conjuncts in the generated branch disjunction. Choose after = st_lock; use the full-ID-manager locked-create normal outcome returning -NOMEMORY with no semaphore change. Feed the observed rely and running facts to atomic_normal_return__returns and retain OutsideCritical if required.
### `proof_of__SemaphoreCreate_return_wit_3` — `LLM_pre_process`

Use retval=0, retval=allocated and the nonnull consequence of valid_malloc_addr allocated 32 to dispose of either impossible return shape.
### `proof_of__SemaphoreCreate_return_wit_4` — `LLM_pre_process`

Use the allocation-failure branch of abs_semaphore_create to derive safeExec of ret (-NOMEMORY), with before unchanged. Choose after=before when OutsideCritical is requested; discharge -5 = -NOMEMORY in the configured constants and cancel the original frame.

## Helpers

- None planned.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_04__returns/proof_reuse.md`.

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
      "returns"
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
      "returns"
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
      "returns"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/_coq_builds/SemaphoreCreate-vc-proving-r2/group_04/src/.coq_debug/group_04_returns.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_04__returns/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_04__returns/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
