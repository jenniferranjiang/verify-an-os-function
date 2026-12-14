# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `early_status_failures`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_06__early_status_failures/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_which_implies_wit_9`, `proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_8_nonnull_oc`, `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_17`, `proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_18`, `proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_11_nonnull_oc`, `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2`, `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_06__early_status_failures/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__early_status_failures`. Preserve the seed.

### `proof_of__MutexObtain_which_implies_wit_9` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial`: Use task_inv map lookup to expose the cached descriptor exstatus slot. Wand-intro the replacement slot, rewrite the same-key descriptor update and close os_inv with all non-exstatus fields preserved. Update KOK to -KERROR.
### `proof_of__MutexObtain_entail_wit_8_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1`: Configured CriticalSTS makes Crtos_GTrans true; reduce its projections and close.

- Split `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2`: Use the saturated recursive normal step at held, instantiate original by lookup, consume assertS prefix and atomic bind, then ret -KERROR.

- Split `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial`: Rewrite -KERROR=-1 and eliminate status restore wand; keep InsideCritical.
### `proof_of__MutexObtain_which_implies_wit_17` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial`: Apply the restore wand to the exact val resource and frame any unrelated memory to recover cleared os_inv on nonpositive path.
### `proof_of__MutexObtain_which_implies_wit_18` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial`: Use task_inv map lookup to expose the cached descriptor exstatus slot. Wand-intro the replacement slot, rewrite the same-key descriptor update and close os_inv with all non-exstatus fields preserved. Update KOK to -KTIMEOUT.
### `proof_of__MutexObtain_entail_wit_11_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1`: Configured CriticalSTS makes Crtos_GTrans true; reduce its projections and close.

- Split `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2`: Restore status-updated os_inv with its wand to obtain unsigned val>=0 through unchanged mutex metadata. Derive val=0, select timeout normal step at held by other holder and ticks=0; consume ret continuation.

- Split `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial`: Rewrite -KTIMEOUT=-2 and apply restore wand while framing InsideCritical.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_06__early_status_failures/proof_reuse.md`.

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
      "early_status_failures"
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
      "early_status_failures"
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
      "early_status_failures"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_06/src/.coq_debug/group_06_early_status_failures.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_06__early_status_failures/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_06__early_status_failures/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
