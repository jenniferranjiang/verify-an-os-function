# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `holder_recheck`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_12__holder_recheck/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_25_nonnull_oc`, `proof_of__MutexObtain_which_implies_wit_21`, `proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_23`, `proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_24`, `proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_26_nonnull_oc`, `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_27_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_12__holder_recheck/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__holder_recheck`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_25_nonnull_oc` — `LLM_pre_process`

Reduce success IF, get cached and mutex registration from runtime entry at rechecked=current using RTrans and current_task_running. Witness rm and recheck_desc from those lookups; preserve scalar and held-frame equality.
### `proof_of__MutexObtain_which_implies_wit_21` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial`: Open first matched rm object in os_inv, borrow holder and construct unchanged restore wand.
### `proof_of__MutexObtain_which_implies_wit_23` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial`: Apply the restore wand to the exact unchanged holder resource and frame any unrelated memory to recover rechecked os_inv.
### `proof_of__MutexObtain_which_implies_wit_24` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial`: Use task_inv map lookup to expose the cached descriptor exstatus slot. Wand-intro the replacement slot, rewrite the same-key descriptor update and close os_inv with all non-exstatus fields preserved. Use recheck_desc lookup and replace status with -KERROR.
### `proof_of__MutexObtain_entail_wit_26_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1`: Configured CriticalSTS makes Crtos_GTrans true; reduce its projections and close.

- Split `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2`: Normalize success IF and consume runtime entry, take recheck failure normal step by holder≠cached and rm lookup, then consume ret continuation.

- Split `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial`: Rewrite -KERROR=-1 and consume status restore wand; preserve lock.
### `proof_of__MutexObtain_entail_wit_27_nonnull_oc` — `LLM_pre_process`

Choose prior=final=rechecked. Restore unchanged holder to os_inv, preserving the pointer equality. Normalize success IF, consume assertS and recheck normal step under holder=cached, deliver safeExec ret KOK and reflexive GTrans.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_12__holder_recheck/proof_reuse.md`.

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
      "holder_recheck"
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
      "holder_recheck"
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
      "holder_recheck"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_12/src/.coq_debug/group_12_holder_recheck.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_12__holder_recheck/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_12__holder_recheck/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
