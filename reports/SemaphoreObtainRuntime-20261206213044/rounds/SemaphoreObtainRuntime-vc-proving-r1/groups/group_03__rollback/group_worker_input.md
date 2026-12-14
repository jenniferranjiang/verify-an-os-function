# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `rollback`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_03__rollback/SemaphoreObtainRuntime_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreObtain_entail_wit_12_1`, `proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_12_2`, `proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_spatial`, `proof_of__SemaphoreObtain_which_implies_wit_11`, `proof_of__SemaphoreObtain_which_implies_wit_12`, `proof_of__SemaphoreObtain_which_implies_wit_12_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_13_1`, `proof_of__SemaphoreObtain_entail_wit_13_2`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_03__rollback/SemaphoreObtainRuntime_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreObtainRuntime_lib.v`
- Every new/adapted helper uses suffix `__rollback`. Preserve the seed.

### `proof_of__SemaphoreObtain_entail_wit_12_1` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_1`: Invert ktask_set_delay_step under retval <> 0. The success arm contradicts the guard; substitute -NOMEMORY, zero delay pointer and suspended state.

- Split `proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_spatial`: Apply the quantified delay_frame reassembly to the actual failed step, preserving InsideCritical separately. Strip the duplicated context pure assertion from the frame.
### `proof_of__SemaphoreObtain_entail_wit_12_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_1`: Invert ktask_set_delay_step under retval <> 0. The nonzero previous-delay alternative contradicts the failure case; the asserted conclusion follows by contradiction.

- Split `proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_spatial`: Both failure and success alternatives contradict the branch facts, using old delay nonzero and retval nonzero respectively.
### `proof_of__SemaphoreObtain_which_implies_wit_11` — `LLM_pre_process`

Use the full entailment. Borrow the nested task ID from the exact suspended task entry and manager representation; choose the descriptor ID as rollback_id, establish range and get_task_with_idnode_success from the matching manager node, and frame the restoration wand.
### `proof_of__SemaphoreObtain_which_implies_wit_12` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_which_implies_wit_12_split_goal_spatial`: Apply the borrowed task ID UShort to the restoration wand at rollback_id; preserving task equality is direct.
### `proof_of__SemaphoreObtain_entail_wit_13_1` — `LLM_pre_process`

Use the full entailment. The rollback ID is from the same task; use uniqueness/functionality of get_task_with_idnode_success in the invariant to identify task_2 with task, then identify desc_2 with sd by map functionality. Its nonsuspended guard contradicts the suspended descriptor.
### `proof_of__SemaphoreObtain_entail_wit_13_2` — `LLM_pre_process`

Use the full entailment with after as after_wakeup. Identify the rollback task and descriptor from the shared ID and map using ID uniqueness. Combine the suspend relation, failed delay step and wakeup step into semaphore_obtain_wait_setup, select ObtainNoMemory in the original safeExec, and return -NOMEMORY at the actual after state. Frame os_inv and derive the guarantee from preserved protocol projections.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_03__rollback/proof_reuse.md`.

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
      "rollback"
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
      "rollback"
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
      "rollback"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/_coq_builds/SemaphoreObtainRuntime-vc-proving-r1/group_03/src/.coq_debug/group_03_rollback.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_03__rollback/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_03__rollback/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
