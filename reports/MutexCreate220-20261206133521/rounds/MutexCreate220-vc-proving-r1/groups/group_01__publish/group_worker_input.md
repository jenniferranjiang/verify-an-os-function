# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `publish`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_01__publish/MutexCreate220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexCreate_entail_wit_1_2`, `proof_of__MutexCreate_entail_wit_1_2_split_goal_1`, `proof_of__MutexCreate_partial_solve_wit_13_pure`, `proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1`, `proof_of__MutexCreate_which_implies_wit_6`, `proof_of__MutexCreate_which_implies_wit_6_split_goal_1`, `proof_of__MutexCreate_which_implies_wit_6_split_goal_2`, `proof_of__MutexCreate_which_implies_wit_6_split_goal_3`, `proof_of__MutexCreate_which_implies_wit_6_split_goal_4`, `proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_01__publish/MutexCreate220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexCreate220_lib.v`
- Every new/adapted helper uses suffix `__publish`. Preserve the seed.

### `proof_of__MutexCreate_entail_wit_1_2` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_entail_wit_1_2_split_goal_1`: Use idmanager_min_free_id bounds and mutex_context id_max = 128 to prove both bounds; the rest of the context is irrelevant.
### `proof_of__MutexCreate_partial_solve_wit_13_pure` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1`: Unfold dll_insert_anchor. The insertion anchor equals the sentinel head, so select the sentinel case directly; frame every stored resource.
### `proof_of__MutexCreate_which_implies_wit_6` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_which_implies_wit_6_split_goal_1`: Unfold Crtos_GTrans/guarantee for replace_mutexes; task assignment and protected task fields are unchanged. Frame resources; prove the pure projection/reflexive clauses.

- Split `proof_of__MutexCreate_which_implies_wit_6_split_goal_2`: Take the atomic branch of abs_mutex_create. Use Crtos_RTrans before st_lock and current_task_running st_lock to select the observed state. Build the successful normal step of abs_mutex_create_locked with address mutex, fresh membership, alignment and min_free_id from premises; successor is replace_mutexes (mutex_publish mutex id old) st_lock. Apply the standard safeExec/highstep continuation rule to obtain safeExec at LastSeen successor returning id.

- Split `proof_of__MutexCreate_which_implies_wit_6_split_goal_3`: Extract the upper bound from idmanager_min_free_id; mutex_context identifies id_max = 128. Spatial resources are unchanged frames.

- Split `proof_of__MutexCreate_which_implies_wit_6_split_goal_4`: Extract the nonnegative bound directly from idmanager_min_free_id. Spatial resources are unchanged frames.

- Split `proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial`: Open mutex_create_frame to retain old os_world_wf and non-mutex modules. Use mutex_publish_world_wf__publish_invariant for successor; other modules are definitionally unchanged by replace_mutexes. Rewrite sentinel dll_insert_after_dispatch to cons/mutex_publish. Rewrite mutex_manager_publish__publish_invariant using hoffset=16 from mutex_context. Reassemble mutex_inv with original done-table and global symbol equations, then os_inv. Freshness and minimum-free-ID are available in premises.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_01__publish/proof_reuse.md`.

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
      "MutexCreate220-20261206133521",
      "--round",
      "MutexCreate220-vc-proving-r1",
      "--group",
      "publish"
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
      "MutexCreate220-20261206133521",
      "--round",
      "MutexCreate220-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "publish"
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
      "MutexCreate220-20261206133521",
      "--round",
      "MutexCreate220-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "publish"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/_coq_builds/MutexCreate220-vc-proving-r1/group_01/src/.coq_debug/group_01_publish.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_01__publish/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_01__publish/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
