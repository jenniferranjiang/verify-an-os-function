# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `convert_ticks`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_02__convert_ticks/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc`, `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc`, `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc`, `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_02__convert_ticks/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__convert_ticks`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1`: Unfold KTICK_HALF_RANGE and compare with 0.

- Split `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2`: Select the zero branch of mutex_wait_ticks.
### `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1`: Unfold KTICK_HALF_RANGE and compare with -1.

- Split `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2`: Select KWAIT_FOREVER=-1 branch of mutex_wait_ticks.
### `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1`: Use unsigned 32-bit input bounds and tick_from_time_ms output bounds; signed 32-bit normalization is identity, yielding the half-range bound.

- Split `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2`: Use same conversion bound, then -1 <= 0 <= ticks.

- Split `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3`: Signed 32-bit normalization preserves computed ticks by range; unfold mutex_wait_ticks and rule out special 0/-1 cases using the guards.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_02__convert_ticks/proof_reuse.md`.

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
      "convert_ticks"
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
      "convert_ticks"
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
      "convert_ticks"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_02/src/.coq_debug/group_02_convert_ticks.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_02__convert_ticks/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_02__convert_ticks/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
