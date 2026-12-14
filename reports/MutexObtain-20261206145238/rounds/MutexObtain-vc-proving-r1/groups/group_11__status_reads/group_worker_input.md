# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `status_reads`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_11__status_reads/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_21_nonnull_oc`, `proof_of__MutexObtain_entail_wit_22_nonnull_oc`, `proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_23_nonnull_oc`, `proof_of__MutexObtain_entail_wit_24_nonnull_oc`, `proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1`, `proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_11__status_reads/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__status_reads`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_21_nonnull_oc` — `LLM_pre_process`

Choose observed=current; expose mutex_status_entry via safeExec assertS at the fresh locked snapshot. Choose od from cached lookup. Take read_status normal step with unchanged observation and value od.tdExstatus, then after_observed bind continuation. Borrow cached exstatus and supply unchanged restore wand.
### `proof_of__MutexObtain_entail_wit_22_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1`: Configured CriticalSTS makes Crtos_GTrans true; reduce its projections and close.

- Split `proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial`: Restore os_inv with exact observed exstatus and its wand; frame lock.
### `proof_of__MutexObtain_entail_wit_23_nonnull_oc` — `LLM_pre_process`

Use IF guard observed_status<>KOK, then status-read assertS at current for rd lookup. Take second no-op read producing rd.tdExstatus without identifying it with old od value. Choose returned=current and expose exact exstatus slot and restore wand.
### `proof_of__MutexObtain_entail_wit_24_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1`: Configured CriticalSTS makes Crtos_GTrans true; reduce its projections and close.

- Split `proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial`: Apply returned exstatus restore wand and frame lock.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_11__status_reads/proof_reuse.md`.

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
      "status_reads"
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
      "status_reads"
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
      "status_reads"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_11/src/.coq_debug/group_11_status_reads.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_11__status_reads/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_11__status_reads/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
