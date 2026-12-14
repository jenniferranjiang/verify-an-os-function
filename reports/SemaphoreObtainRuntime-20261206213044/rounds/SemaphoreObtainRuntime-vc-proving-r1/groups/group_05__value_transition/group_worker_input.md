# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `value_transition`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_05__value_transition/SemaphoreObtainRuntime_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreObtain_which_implies_wit_4`, `proof_of__SemaphoreObtain_entail_wit_5`, `proof_of__SemaphoreObtain_entail_wit_5_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_5_split_goal_2`, `proof_of__SemaphoreObtain_entail_wit_5_split_goal_spatial`, `proof_of__SemaphoreObtain_which_implies_wit_6`, `proof_of__SemaphoreObtain_which_implies_wit_6_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_6`, `proof_of__SemaphoreObtain_entail_wit_6_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_6_split_goal_2`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_05__value_transition/SemaphoreObtainRuntime_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreObtainRuntime_lib.v`
- Every new/adapted helper uses suffix `__value_transition`. Preserve the seed.

### `proof_of__SemaphoreObtain_which_implies_wit_4` — `LLM_pre_process`

Use full entailment. From the selected member in semaphore_inv, borrow the value cell and use its intrinsic unsigned range to split zero versus positive. Build a same-state wand for zero and a decremented-state wand for positive, preserving semaphore ID membership and all referenced dataqueue IDs. The pending list and other projections are unchanged.
### `proof_of__SemaphoreObtain_entail_wit_5` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_5_split_goal_1`: Use the current general Crtos_GTrans relation for the transition from held to the concrete updated semaphore state.

- Split `proof_of__SemaphoreObtain_entail_wit_5_split_goal_2`: Construct ObtainAcquired with the selected member and positive value and concrete decremented state; take the running held observation and continue safeExec with KOK.

- Split `proof_of__SemaphoreObtain_entail_wit_5_split_goal_spatial`: Use the value-minus-one cell to apply the wand to the decremented os_inv; frame the original Lock token.
### `proof_of__SemaphoreObtain_which_implies_wit_6` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_which_implies_wit_6_split_goal_spatial`: Rewrite the zero field equality and apply the value wand to the borrowed UShort cell.
### `proof_of__SemaphoreObtain_entail_wit_6` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_6_split_goal_1`: Use reflexivity of Crtos_GTrans on held.

- Split `proof_of__SemaphoreObtain_entail_wit_6_split_goal_2`: Use the member with zero value and zero ticks to establish ObtainTimeout and take its observation from the original safeExec. The heap is unchanged.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_05__value_transition/proof_reuse.md`.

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
      "value_transition"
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
      "value_transition"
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
      "value_transition"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/_coq_builds/SemaphoreObtainRuntime-vc-proving-r1/group_05/src/.coq_debug/group_05_value_transition.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_05__value_transition/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_05__value_transition/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
