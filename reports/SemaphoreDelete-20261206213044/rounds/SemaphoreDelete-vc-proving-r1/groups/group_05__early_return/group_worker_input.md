# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `early_return`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_05__early_return/SemaphoreDelete_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreDelete_entail_wit_2`, `proof_of__SemaphoreDelete_entail_wit_2_split_goal_1`, `proof_of__SemaphoreDelete_return_wit_2`, `proof_of__SemaphoreDelete_return_wit_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_05__early_return/SemaphoreDelete_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreDelete_lib.v`
- Every new/adapted helper uses suffix `__early_return`. Preserve the seed.

### `proof_of__SemaphoreDelete_entail_wit_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_entail_wit_2_split_goal_1`: Unfold CrtosConstants.NULL_PTR, whose value is Z zero. Only this closed scalar fact remains in the split.
### `proof_of__SemaphoreDelete_return_wit_2` — `LLM_pre_process`

Choose after = before and cancel OutsideCritical sg before. The negative argument establishes semaphore_id_invalid id; unfold abs_semaphore_delete in the prior safeExec and rewrite if_pure_cond_true to (ret tt), supplying exactly the continuation requested for LastSeen before.
### `proof_of__SemaphoreDelete_return_wit_3` — `LLM_pre_process`

Choose after = before and frame OutsideCritical sg before. The argument is above 65535, so the other side of semaphore_id_invalid holds. Rewrite the first IF in abs_semaphore_delete using if_pure_cond_true, and retain safeExec (LastSeen before) (ret tt) X.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_05__early_return/proof_reuse.md`.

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
      "early_return"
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
      "early_return"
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
      "early_return"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/_coq_builds/SemaphoreDelete-vc-proving-r1/group_05/src/.coq_debug/group_05_early_return.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_05__early_return/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_05__early_return/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
