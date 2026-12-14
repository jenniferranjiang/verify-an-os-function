# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_views`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_02__lookup_views/SemaphoreDelete_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreDelete_which_implies_wit_2`, `proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1`, `proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial`, `proof_of__SemaphoreDelete_which_implies_wit_3`, `proof_of__SemaphoreDelete_entail_wit_3`, `proof_of__SemaphoreDelete_entail_wit_3_split_goal_1`, `proof_of__SemaphoreDelete_entail_wit_3_split_goal_2`, `proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial`, `proof_of__SemaphoreDelete_which_implies_wit_8`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_02__lookup_views/SemaphoreDelete_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreDelete_lib.v`
- Every new/adapted helper uses suffix `__lookup_views`. Preserve the seed.

### `proof_of__SemaphoreDelete_which_implies_wit_2` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1`: Derive that &(k_sem_id_manager) is nonzero by addr_of_LE_var_not_zero, and establish the pure consequent with os_inv framed.

- Split `proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial`: Apply os_inv_manager_view__manager_selection to separate the store_idmanager at the fixed symbol from delete_manager_frame; ignore its extra NoDup consequence, preserving both spatial resources.
### `proof_of__SemaphoreDelete_which_implies_wit_3` — `LLM_pre_process`

Use semaphore_found_close__lookup_views at the generated id and idnode. It extracts an original semaphore member from the found bucket, matches its ID and embedded address, obtains its nonnull base from the matching payload, and restores the full manager and os_inv. Keep the helper's chosen original existential.
### `proof_of__SemaphoreDelete_entail_wit_3` — `aggressive_pre_process`

- Split `proof_of__SemaphoreDelete_entail_wit_3_split_goal_1`: Use Crtos_GTrans reflexivity for the unchanged lock state, framing away the manager, DLL and InsideCritical resources in the pure entailment.

- Split `proof_of__SemaphoreDelete_entail_wit_3_split_goal_2`: Use delete_miss_continuation__lookup_miss with 0 <= id <= 65535, Crtos_RTrans before st_lock, current_task_running st_lock and the initial safeExec. Convert the false idmanager query at id into the same query at unsigned_last_nbits id 16 using the in-range conversion; conclude safeExec (LastSeen st_lock) (ret tt) X and frame the heap.

- Split `proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial`: Reassemble os_inv sg st_lock with semaphore_manager_close__lookup_views, using the unchanged store_idmanager and delete_manager_frame. Frame InsideCritical sg st_lock and reorder the separating conjunction.
### `proof_of__SemaphoreDelete_which_implies_wit_8` — `LLM_pre_process`

Use resume_keeps_semaphore_fields__manager_selection with original membership, address identity and the resume effect to pick the paired current member in drained, preserving its ID/value and giving nil pending. Split drained.os_semaphores by this membership for prefix/current/suffix witnesses. Apply os_inv_manager_view__manager_selection for manager resources and NoDup. Derive the true idmanager_query by mapping current membership into the ID list and rewriting current/original ID equality, then use the id list query equivalence. Frame the supplied original/pending relations and current list equalities.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_02__lookup_views/proof_reuse.md`.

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
      "lookup_views"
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
      "lookup_views"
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
      "lookup_views"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/_coq_builds/SemaphoreDelete-vc-proving-r1/group_02/src/.coq_debug/group_02_lookup_views.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_02__lookup_views/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_02__lookup_views/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
