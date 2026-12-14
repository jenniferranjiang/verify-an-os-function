# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `return_results`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_13__return_results/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_return_wit_1_nonnull_oc`, `proof_of__MutexObtain_return_wit_2_nonnull_oc`, `proof_of__MutexObtain_return_wit_3_nonnull_oc`, `proof_of__MutexObtain_return_wit_4_nonnull_oc`, `proof_of__MutexObtain_return_wit_7_nonnull_oc`, `proof_of__MutexObtain_return_wit_8_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_13__return_results/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__return_results`. Preserve the seed.

### `proof_of__MutexObtain_return_wit_1_nonnull_oc` — `LLM_pre_process`

Choose after at the state in OutsideCritical and normalize KOK=0 in the supplied ret safeExec; retain that same OutsideCritical.
### `proof_of__MutexObtain_return_wit_2_nonnull_oc` — `LLM_pre_process`

Choose after at the state in OutsideCritical and normalize KOK=0 in the supplied ret safeExec; retain that same OutsideCritical.
### `proof_of__MutexObtain_return_wit_3_nonnull_oc` — `LLM_pre_process`

Choose after at the state in OutsideCritical and normalize KOK=0 in the supplied ret safeExec; retain that same OutsideCritical.
### `proof_of__MutexObtain_return_wit_4_nonnull_oc` — `LLM_pre_process`

Choose after at the state in OutsideCritical and normalize -KERROR=-1 in the supplied ret safeExec; retain that same OutsideCritical.
### `proof_of__MutexObtain_return_wit_7_nonnull_oc` — `LLM_pre_process`

Choose after at the state in OutsideCritical and normalize -KTIMEOUT=-2 in the supplied ret safeExec; retain that same OutsideCritical.
### `proof_of__MutexObtain_return_wit_8_nonnull_oc` — `LLM_pre_process`

Choose after at the state in OutsideCritical and normalize -KERROR=-1 in the supplied ret safeExec; retain that same OutsideCritical.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_13__return_results/proof_reuse.md`.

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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--group",
      "return_results"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "return_results"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "return_results"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_13/src/.coq_debug/group_13_return_results.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_13__return_results/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_13__return_results/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
