# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `rollback`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_09__rollback/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_16_nonnull_oc`, `proof_of__MutexObtain_which_implies_wit_19`, `proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_17_nonnull_oc`, `proof_of__MutexObtain_which_implies_wit_20`, `proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_18_nonnull_oc`, `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_09__rollback/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__rollback`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_16_nonnull_oc` — `LLM_pre_process`

Exclude success of ktask_set_delay_step using rc≠KOK and substitute delayed=suspended; rollback_desc=sd. Expose task ID UShort from registered ID manager via pointer lookup. Extract range and get_task_with_idnode_success from ID/node consistency; retain unchanged inverse wand and lock.
### `proof_of__MutexObtain_which_implies_wit_19` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial`: Apply the restore wand to the exact unchanged task ID UShort resource and frame any unrelated memory to recover delayed os_inv.
### `proof_of__MutexObtain_entail_wit_17_nonnull_oc` — `LLM_pre_process`

Choose woken=after and wd=set_task_desc_woken rollback_desc. Use wakeup_task_map and update at same key for wd lookup, keep lock and os_inv after.
### `proof_of__MutexObtain_which_implies_wit_20` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial`: Use task_inv map lookup to expose the cached descriptor exstatus slot. Wand-intro the replacement slot, rewrite the same-key descriptor update and close os_inv with all non-exstatus fields preserved. Use woken lookup and replacement rc.
### `proof_of__MutexObtain_entail_wit_18_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1`: Configured CriticalSTS makes Crtos_GTrans true; reduce its projections and close.

- Split `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2`: Select rollback normal step with observed suspend, positive delay, nonzero rc, rollback descriptor lookup, wakeup step and status write. Consume safeExec prefix at held and ret rc.

- Split `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial`: Apply rc status restore wand, keep lock.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_09__rollback/proof_reuse.md`.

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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--group",
      "rollback"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "rollback"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "rollback"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_09/src/.coq_debug/group_09_rollback.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_09__rollback/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_09__rollback/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
