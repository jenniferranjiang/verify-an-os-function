# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_miss_and_negative`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/KMutexDelete-vc-proving-r1/groups/group_01__lookup_miss_and_negative/KMutexDelete_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexDelete_entail_wit_2`, `proof_of_KMutexDelete_entail_wit_2_split_goal_1`, `proof_of_KMutexDelete_entail_wit_2_split_goal_2`, `proof_of_KMutexDelete_entail_wit_2_split_goal_spatial`, `proof_of_KMutexDelete_return_wit_2`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexDelete_entail_wit_2` — `aggressive_pre_process`

- Split `proof_of_KMutexDelete_entail_wit_2_split_goal_1`: Use identity guarantee at current.

- Split `proof_of_KMutexDelete_entail_wit_2_split_goal_2`: Unfold abs_kmutex_delete; take the not-negative IF branch by id >= 0. Use safeExec_bind_reta_target on task_atomic_cmd abs_mutex_lookup_locked at observation current, using Crtos_RTrans before current as LastSeen membership and current_task_running current. Use task_atomic_cmd_intro with pre=post=current and the lookup normal witness; highstependret_derive transfers its result to the continuation at LastSeen current. Instantiate None; unfold idmanager_query, mutex_manager, and id_in_ids in PreH4. By induction on current.os_mutexes, any matching head would make its existsb true, so the abstract find is None. The miss continuation is ret tt.

- Split `proof_of_KMutexDelete_entail_wit_2_split_goal_spatial`: Apply the existing manager wand to the manager resource with wand elimination, leaving matching InsideCritical as frame; normalize sepcon order.
### `proof_of_KMutexDelete_return_wit_2` — `LLM_pre_process`

Use the resource-carrying disjunct and after=before. Unfold abs_kmutex_delete, choose the negative IF branch (id<0) using safeExec_choice_l and safeExec_test_bind (or unfold IF and wp); its continuation is ret tt. Frame OutsideCritical.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_01__lookup_miss_and_negative/proof_reuse.md`.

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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "lookup_miss_and_negative"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/_coq_builds/KMutexDelete-vc-proving-r1/group_01/src/.coq_debug/group_01_lookup_miss_and_negative.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_01__lookup_miss_and_negative/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_01__lookup_miss_and_negative/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
