# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `timed_delay_frame`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_08__timed_delay_frame/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_14_1_nonnull_oc`, `proof_of__MutexObtain_entail_wit_14_2_nonnull_oc`, `proof_of__MutexObtain_entail_wit_15_1_nonnull_oc`, `proof_of__MutexObtain_entail_wit_15_2_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_08__timed_delay_frame/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__timed_delay_frame`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_14_1_nonnull_oc` — `LLM_pre_process`

Choose delay_frame as residual os_inv after removing cached descriptor delay slot, delay_inv and tick_inv. Extract window and global context. Quantified reconstruction splits ktask_set_delay_step: on failure state and slot are unchanged; on success use ktask_set_delay_updated_state and same-key descriptor update, then fold os_inv with supplied delay/tick and unchanged other components. Retain non-None inactive alternative and lock.
### `proof_of__MutexObtain_entail_wit_14_2_nonnull_oc` — `LLM_pre_process`

Same residual frame and quantified restoration, with NULL old delay and branch-specific pure premise.
### `proof_of__MutexObtain_entail_wit_15_1_nonnull_oc` — `LLM_pre_process`

Choose delayed=st_after, dp=delay_after, rc=retval. Project stored pure context and apply frame entailment with actual step to the supplied delay/tick resources and delay slot; frame lock.
### `proof_of__MutexObtain_entail_wit_15_2_nonnull_oc` — `LLM_pre_process`

Apply the same quantified restoration to actual step and supplied frame in second delay observation alternative.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_08__timed_delay_frame/proof_reuse.md`.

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
      "timed_delay_frame"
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
      "timed_delay_frame"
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
      "timed_delay_frame"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_08/src/.coq_debug/group_08_timed_delay_frame.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_08__timed_delay_frame/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_08__timed_delay_frame/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
