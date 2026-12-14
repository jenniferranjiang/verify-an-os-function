# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_manager`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_04__lookup_manager/SemaphoreObtainRuntime_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreObtain_which_implies_wit_3`, `proof_of__SemaphoreObtain_which_implies_wit_3_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_3_1`, `proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_2`, `proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_3_2`, `proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_1`, `proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_2`, `proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_spatial`, `proof_of__SemaphoreObtain_entail_wit_4_1`, `proof_of__SemaphoreObtain_entail_wit_4_2`, `proof_of__SemaphoreObtain_entail_wit_4_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/SemaphoreObtainRuntime-vc-proving-r1/groups/group_04__lookup_manager/SemaphoreObtainRuntime_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreObtainRuntime_lib.v`
- Every new/adapted helper uses suffix `__lookup_manager`. Preserve the seed.

### `proof_of__SemaphoreObtain_which_implies_wit_3` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_which_implies_wit_3_split_goal_spatial`: Split os_inv to semaphore_inv, project manager at the configured symbol, and retain all other resources plus an implication rebuilding the invariant when that manager is returned.
### `proof_of__SemaphoreObtain_entail_wit_3_1` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_1`: Use reflexivity of Crtos_GTrans for the unchanged held state.

- Split `proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_2`: The actual C address &k_sem_id_manager is nonzero by addr_of_LE_var_not_zero. Contradict the null-manager path.

- Split `proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_spatial`: Consume the manager wand with the borrowed manager and frame InsideCritical.
### `proof_of__SemaphoreObtain_entail_wit_3_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_1`: Use reflexivity of Crtos_GTrans for the unchanged held state.

- Split `proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_2`: Convert idmanager_query=false to the absence of a matching semaphore, construct ObtainMissing, and advance safeExec at the actual running held observation to return -KERROR; discharge the entry check from the original safeExec bind.

- Split `proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_spatial`: Consume the manager wand with the borrowed manager and frame InsideCritical.
### `proof_of__SemaphoreObtain_entail_wit_4_1` — `LLM_pre_process`

Choose the full entailment alternative. Null return and the nonzero branch contradict after unfolding NULL_PTR.
### `proof_of__SemaphoreObtain_entail_wit_4_2` — `LLM_pre_process`

Choose the full entailment alternative. Null return contradicts the nonzero branch independently of the false query.
### `proof_of__SemaphoreObtain_entail_wit_4_3` — `LLM_pre_process`

Choose the full entailment alternative. Recover the selected semaphore from store_idmanager_found for the matching bucket, then fold its ordinary manager and consume its restoration wand. Use the member address, node field equality and value bounds from its representation, and pass the unchanged lock and original abstract continuation.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_04__lookup_manager/proof_reuse.md`.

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
      "lookup_manager"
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
      "lookup_manager"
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
      "lookup_manager"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreObtainRuntime-20261206213044/_coq_builds/SemaphoreObtainRuntime-vc-proving-r1/group_04/src/.coq_debug/group_04_lookup_manager.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_04__lookup_manager/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/rounds/SemaphoreObtainRuntime-vc-proving-r1/groups/group_04__lookup_manager/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
