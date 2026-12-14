# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_miss_and_negative`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/KMutexAbandon-vc-proving-r1/groups/group_01__lookup_miss_and_negative/KMutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexAbandon_entail_wit_2`, `proof_of_KMutexAbandon_entail_wit_2_split_goal_1`, `proof_of_KMutexAbandon_entail_wit_2_split_goal_2`, `proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial`, `proof_of_KMutexAbandon_return_wit_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexAbandon_entail_wit_2` — `aggressive_pre_process`

- Split `proof_of_KMutexAbandon_entail_wit_2_split_goal_1`: Use the reflexive no-change Crtos_GTrans current current.

- Split `proof_of_KMutexAbandon_entail_wit_2_split_goal_2`: Unfold mutex_manager and idmanager_query and use id_in_ids_false_iff to get absence of the clipped ID in map mutex_id. By local induction on object list and ID equality, search returns None. Select nonnegative branch and no-change lookup step at current yielding None; use RTrans and current_task_running for task_atomic_cmd_intro at LastSeen before. Eliminate bind with safeExec_bind_reta and simplify the None continuation to ret (-KERROR); compute KERROR = 1.

- Split `proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial`: Eliminate separating wand on its matching manager resource and frame InsideCritical unchanged.
### `proof_of_KMutexAbandon_return_wit_3` — `LLM_pre_process`

Use full resource branch with after := before. Reduce abs_kmutex_abandon on the negative guard to ret (-KERROR), with KERROR = 1. Conjoin resulting safeExec and unchanged OutsideCritical. No lookup transition is needed.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_01__lookup_miss_and_negative/proof_reuse.md`.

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
      "lookup_miss_and_negative"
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
      "lookup_miss_and_negative"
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
      "lookup_miss_and_negative"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexAbandon-20261206144846/_coq_builds/KMutexAbandon-vc-proving-r1/group_01/src/.coq_debug/group_01_lookup_miss_and_negative.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_01__lookup_miss_and_negative/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-proving-r1/groups/group_01__lookup_miss_and_negative/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
