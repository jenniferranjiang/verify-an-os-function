# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `tick_conversion`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_09__tick_conversion/SemaphoreObtainRuntime_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreObtain_which_implies_wit_1`, `proof_of__SemaphoreObtain_which_implies_wit_1_split_goal_spatial`, `proof_of__SemaphoreObtain_which_implies_wit_2`, `proof_of__SemaphoreObtain_which_implies_wit_2_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_1_1`, `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_2`, `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_3`, `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_4`, `proof_of__SemaphoreObtain_entail_wit_1_2`, `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_2`, `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_3`, `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_4`, `proof_of__SemaphoreObtain_entail_wit_1_3`, `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_2`, `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_3`, `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_4`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_09__tick_conversion/SemaphoreObtainRuntime_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreObtainRuntime_lib.v`
- Every new/adapted helper uses suffix `__tick_conversion`. Preserve the seed.

### `proof_of__SemaphoreObtain_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_which_implies_wit_1_split_goal_spatial`: Convert the identical four initialized bytes by unfolding the signed Int cell; pure range belongs to the Int ownership.
### `proof_of__SemaphoreObtain_which_implies_wit_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_which_implies_wit_2_split_goal_spatial`: Fold the identical four initialized bytes into the signed Int cell under the generated ranges, if any.
### `proof_of__SemaphoreObtain_entail_wit_1_1` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_1`: Reduce KTICK_HALF_RANGE to its positive constant.

- Split `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_2`: Reduce KWAIT_FOREVER to -1 and solve by lia.

- Split `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_3`: Reduce semaphore_wait_ticks at zero.

- Split `proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_4`: Reduce the sentinel bound by lia.
### `proof_of__SemaphoreObtain_entail_wit_1_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_1`: Reduce the constants and compare -1 with KTICK_HALF_RANGE.

- Split `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_2`: Reduce KWAIT_FOREVER to -1.

- Split `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_3`: Reduce semaphore_wait_ticks at its forever sentinel.

- Split `proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_4`: Reduce the sentinel bound.
### `proof_of__SemaphoreObtain_entail_wit_1_3` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_1`: Use tick_from_time_ms upper and lower bounds on positive signed msec, remove signed_last_nbits at 32 bits, then use the half-range bound.

- Split `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_2`: Use the positive-ms conversion lower bound and signed-range identity.

- Split `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_3`: Rewrite retval by the conversion postcondition, use the positive-msec branches of semaphore_wait_ticks, and remove signed_last_nbits using conversion bounds.

- Split `proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_4`: Use the nonnegative msec guard and unfold KWAIT_FOREVER.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_09__tick_conversion/proof_reuse.md`.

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
      "tick_conversion"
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
      "tick_conversion"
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
      "tick_conversion"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/_coq_builds/SemaphoreObtainRuntime-vc-proving-r1/group_09/src/.coq_debug/group_09_tick_conversion.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_09__tick_conversion/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_09__tick_conversion/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
