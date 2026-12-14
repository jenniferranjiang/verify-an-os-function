# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `pend_setup`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_07__pend_setup/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_12_nonnull_oc`, `proof_of__MutexObtain_entail_wit_13_nonnull_oc`, `proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3`, `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4`, `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5`, `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6`.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_07__pend_setup/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__pend_setup`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_12_nonnull_oc` — `LLM_pre_process`

Select resource-carrying alternative. Use os_inv at cleared observation to extract val>=0, first lookup and pending metadata. Obtain entry predicate from safeExec of assertS at a valid locked observation; LastSeen is extensional Crtos_RTrans, which holds at the cleared snapshot as well. The cleared status update preserves assigned task, RUNNING and service role. The val=0/ticks≠0 guards give cached current-task identity and nonservice fact; use linklist_suspend_lock_admissible. Choose mapped pending nodes and canonical pend head, preserving both original framed resources. Ignore stripped split goals lacking os_inv.
### `proof_of__MutexObtain_entail_wit_13_nonnull_oc` — `LLM_pre_process`

Choose suspended=after, derive initial cached RUNNING by pre current-task equality and current_task_running. Apply linklist_mutex_suspend_prio_running_post to get sd and suspended status and NULL/inactive delay disjunction. Choose appropriate post branch and frame both resources.
### `proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic` — `LLM_pre_process`

Instantiate the generic function contract with the same ghosts and flag=1. Frame os_inv in pre/post. Preserve call admissibility for excluding bad flag and failure of ktask_suspend_step on the admitted descriptor. In post wand select same after and unfold linklist_mutex_suspend_prio after establishing retval=KOK.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_07__pend_setup/proof_reuse.md`.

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
      "pend_setup"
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
      "pend_setup"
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
      "pend_setup"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_07/src/.coq_debug/group_07_pend_setup.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_07__pend_setup/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_07__pend_setup/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
