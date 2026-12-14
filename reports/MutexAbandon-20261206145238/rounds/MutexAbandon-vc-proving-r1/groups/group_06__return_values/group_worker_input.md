# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `return_values`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_06__return_values/MutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of__MutexAbandon_return_wit_1_nonnull_oc`, `proof_of__MutexAbandon_return_wit_2_nonnull_oc`, `proof_of__MutexAbandon_return_wit_3_nonnull_oc`, `proof_of__MutexAbandon_return_wit_4_null`, `proof_of__MutexAbandon_return_wit_4_null_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_06__return_values/MutexAbandon_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexAbandon_lib.v`
- Every new/adapted helper uses suffix `__return_values`. Preserve the seed.

### `proof_of__MutexAbandon_return_wit_1_nonnull_oc` — `LLM_pre_process`

Choose after_2=after. Consume safeExec of ret tt with schedule_post and rewrite KOK to zero; keep OutsideCritical unchanged.
### `proof_of__MutexAbandon_return_wit_2_nonnull_oc` — `LLM_pre_process`

Choose released as the existential post state. Existing safeExec ret KOK is exact after rewriting KOK=0. Match OutsideCritical.
### `proof_of__MutexAbandon_return_wit_3_nonnull_oc` — `LLM_pre_process`

Choose mutex_task_status cached (-KERROR) held. Unfold KERROR to rewrite the return value and preserve OutsideCritical.
### `proof_of__MutexAbandon_return_wit_4_null` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_return_wit_4_null_split_goal_1`: Reduce INVALID to close -10 = -INVALID.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_06__return_values/proof_reuse.md`.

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
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--group",
      "return_values"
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
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "return_values"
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
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "return_values"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/_coq_builds/MutexAbandon-vc-proving-r1/group_06/src/.coq_debug/group_06_return_values.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_06__return_values/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_06__return_values/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
