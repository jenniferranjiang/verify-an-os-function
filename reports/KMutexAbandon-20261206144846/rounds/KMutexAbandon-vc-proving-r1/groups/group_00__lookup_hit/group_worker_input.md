# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_hit`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/KMutexAbandon-vc-proving-r1/groups/group_00__lookup_hit/KMutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexAbandon_entail_wit_3`, `proof_of_KMutexAbandon_entail_wit_4`, `proof_of_KMutexAbandon_entail_wit_4_split_goal_1`, `proof_of_KMutexAbandon_entail_wit_4_split_goal_2`, `proof_of_KMutexAbandon_entail_wit_4_split_goal_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexAbandon_entail_wit_3` — `LLM_pre_process`

Select a whole entailment branch. Unpack found manager for the bucket equal to prefix ++ Build_IdNodeAbs query retval :: suffix. Use idbuckets_ok length and positive hoffset to place the Znth bucket in the actual bucket list; unfold mutex_manager and invert map/filter membership to find the object in current.os_mutexes with exact clipped ID and retval = mutex_idnode address. Extract NoDup (map mutex_id _) from idlist_ok and show by local induction that membership plus matching ID implies mutex_delete_find_id query = Some found, excluding a different matching head by NoDup. Preserve these pure facts, restore store_idmanager using store_idmanager_found_store_idmanager, and apply its restore wand. Borrow found object's payload from management DLL by local induction on dllseg/map. store_mutex gives alignment, allowing mutex_field_offset_axiom at offset zero to turn retval into the object base. Reassemble DLL and os_inv, frame InsideCritical, and instantiate found.
### `proof_of_KMutexAbandon_entail_wit_4` — `aggressive_pre_process`

- Split `proof_of_KMutexAbandon_entail_wit_4_split_goal_1`: Use reflexive no-change Crtos_GTrans at current.

- Split `proof_of_KMutexAbandon_entail_wit_4_split_goal_2`: Rewrite the field address to idnode with PreH1. Select the nonnegative branch of abs_kmutex_abandon and take the normal no-change lookup step at current returning Some idnode, using the stated find result and base equality. Lift with task_atomic_cmd_intro using LastSeen before current and current_task_running current. Eliminate bind at LastSeen current and simplify Some. This split has sufficient pure facts without os_inv.

- Split `proof_of_KMutexAbandon_entail_wit_4_split_goal_3`: Rewrite field address to idnode using PreH1 and NULL_PTR to 0; use idnode <> 0.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_00__lookup_hit/proof_reuse.md`.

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
      "KMutexAbandon-20261206144846",
      "--round",
      "KMutexAbandon-vc-proving-r1",
      "--group",
      "lookup_hit"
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
      "KMutexAbandon-20261206144846",
      "--round",
      "KMutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "lookup_hit"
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
      "KMutexAbandon-20261206144846",
      "--round",
      "KMutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "lookup_hit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/_coq_builds/KMutexAbandon-vc-proving-r1/group_00/src/.coq_debug/group_00_lookup_hit.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_00__lookup_hit/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_00__lookup_hit/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
