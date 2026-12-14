# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_hit`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/KMutexObtain-vc-proving-r1/groups/group_00__lookup_hit/KMutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexObtain_entail_wit_3`, `proof_of_KMutexObtain_entail_wit_4`, `proof_of_KMutexObtain_entail_wit_4_split_goal_1`, `proof_of_KMutexObtain_entail_wit_4_split_goal_2`, `proof_of_KMutexObtain_entail_wit_4_split_goal_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexObtain_entail_wit_3` — `LLM_pre_process`

Open store_idmanager_found and choose the found object using membership of Build_IdNodeAbs in the selected bucket, then bucket nth membership and the mutex_manager map/filter projection. Restore store_idmanager with the unchanged concrete fields and bucket, apply its restoration wand, and retain InsideCritical. Use os_inv world NoDup of mutex IDs to obtain the unique mutex_delete_find_id result from found membership and its id equality. Use a local entailment/induction over the mutex DLL to derive alignment from store_mutex for a member with that base address while preserving the entire os_inv. Instantiate found and carry current running, RTrans and original safeExec unchanged.
### `proof_of_KMutexObtain_entail_wit_4` — `aggressive_pre_process`

- Split `proof_of_KMutexObtain_entail_wit_4_split_goal_1`: Use reflexivity of Crtos_GTrans at current.

- Split `proof_of_KMutexObtain_entail_wit_4_split_goal_2`: Rewrite the printed id member address to idnode via PreH1. Unfold abs_kmutex_obtain and select the nonnegative guard. View current as a state in LastSeen(before) using Crtos_RTrans, and run task_atomic_cmd with the current task running at current. Use the successful abs_mutex_lookup_locked normal step returning Some idnode, witness found, and unchanged current. Refine the bind to its continuation at LastSeen(current) via the weakest-precondition bind rule, retaining msec and X.

- Split `proof_of_KMutexObtain_entail_wit_4_split_goal_3`: Rewrite the field address by PreH1 and NULL_PTR to 0, then apply idnode nonzero.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_00__lookup_hit/proof_reuse.md`.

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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "lookup_hit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/_coq_builds/KMutexObtain-vc-proving-r1/group_00/src/.coq_debug/group_00_lookup_hit.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_00__lookup_hit/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_00__lookup_hit/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
