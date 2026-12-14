# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `delay_frame`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_00__delay_frame/SemaphoreObtainRuntime_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreObtain_which_implies_wit_10`, `proof_of__SemaphoreObtain_entail_wit_11_1`, `proof_of__SemaphoreObtain_entail_wit_11_2`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): `proof_of__SemaphoreObtain_which_implies_wit_10_split_goal_1`.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_00__delay_frame/SemaphoreObtainRuntime_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreObtainRuntime_lib.v`
- Every new/adapted helper uses suffix `__delay_frame`. Preserve the seed.

### `proof_of__SemaphoreObtain_which_implies_wit_10` — `LLM_pre_process`

Use the left, full entailment alternative that retains os_inv, then apply os_inv_delay_window. The pure split discards the only source of the delay window.
### `proof_of__SemaphoreObtain_entail_wit_11_1` — `LLM_pre_process`

Choose the full entailment and use the actual remainder of os_inv as delay_frame after splitting off tick_inv, delay_inv and the selected task delay pointer, retaining the original lock token. Prove the quantified restoration from KTaskSetDelay step: failure preserves the state and zero pointer; success updates the task descriptor delay and active delay state, leaving other resource projections unchanged. Build the same frame reassembly using the new pointer and delay invariant.
### `proof_of__SemaphoreObtain_entail_wit_11_2` — `LLM_pre_process`

Use the same full entailment frame as the null case. The pre-existing inactive-delay pointer is borrowed from the same task descriptor; the success arm can reuse its address and the failure arm is impossible for nonzero old pointers. Use the post-step delay_inv to reassemble the updated state.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_00__delay_frame/proof_reuse.md`.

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
      "delay_frame"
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
      "delay_frame"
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
      "delay_frame"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/_coq_builds/SemaphoreObtainRuntime-vc-proving-r1/group_00/src/.coq_debug/group_00_delay_frame.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_00__delay_frame/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_00__delay_frame/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
