# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `allocation`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r1/groups/group_03__allocation/SemaphoreCreate_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreCreate_entail_wit_1`, `proof_of__SemaphoreCreate_entail_wit_1_split_goal_1`, `proof_of__SemaphoreCreate_entail_wit_1_split_goal_2`, `proof_of__SemaphoreCreate_entail_wit_2`, `proof_of__SemaphoreCreate_entail_wit_2_split_goal_1`, `proof_of__SemaphoreCreate_entail_wit_2_split_goal_2`, `proof_of__SemaphoreCreate_entail_wit_2_split_goal_3`, `proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r1/groups/group_03__allocation/SemaphoreCreate_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreCreate_lib.v`
- Every new/adapted helper uses suffix `__allocation`. Preserve the seed.

### `proof_of__SemaphoreCreate_entail_wit_1` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_entail_wit_1_split_goal_1`: Expose the input range assertion in abs_semaphore_create; use safeExec under LastSeen to obtain the upper bound for val.

- Split `proof_of__SemaphoreCreate_entail_wit_1_split_goal_2`: Expose the same checked input range assertion in abs_semaphore_create; project the lower bound for val.
### `proof_of__SemaphoreCreate_entail_wit_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_entail_wit_2_split_goal_1`: Substitute allocated with retval; use valid_malloc_addr for the 32-byte allocation and the Semaphore layout to prove that the link field address is nonzero.

- Split `proof_of__SemaphoreCreate_entail_wit_2_split_goal_2`: Substitute allocated with retval; use valid_malloc_addr for the 32-byte allocation and the Semaphore layout to prove that the pend_list field address is nonzero.

- Split `proof_of__SemaphoreCreate_entail_wit_2_split_goal_3`: Substitute allocated with retval; extract four-byte alignment from valid_malloc_addr.

- Split `proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial`: Frame OutsideCritical sg before. Change the zero-filled 32-byte array into SemaphoreZero retval using the concrete Semaphore layout equivalence.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r1/groups/group_03__allocation/proof_reuse.md`.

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
      "SemaphoreCreate-vc-proving-r1",
      "--group",
      "allocation"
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
      "SemaphoreCreate-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "allocation"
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
      "SemaphoreCreate-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "allocation"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/_coq_builds/SemaphoreCreate-vc-proving-r1/group_03/src/.coq_debug/group_03_allocation.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r1/groups/group_03__allocation/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r1/groups/group_03__allocation/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
