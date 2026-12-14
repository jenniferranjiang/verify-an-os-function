# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `positive_acquire`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_00__positive_acquire/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_which_implies_wit_15`, `proof_of__MutexObtain_which_implies_wit_15_split_goal_1`, `proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial`, `proof_of__MutexObtain_which_implies_wit_16`, `proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial`, `proof_of__MutexObtain_entail_wit_10_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_00__positive_acquire/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__positive_acquire`. Preserve the seed.

### `proof_of__MutexObtain_which_implies_wit_15` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_15_split_goal_1`: Derive original.mutex_value <= 65535 from valid_store_ushort for the original slot, then lia.

- Split `proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial`: Consume the original UShort slot against its wand to restore the cleared invariant.
### `proof_of__MutexObtain_which_implies_wit_16` — `aggressive_pre_process`

- Split `proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial`: Split mutex_inv at the first address lookup and task_inv at cached using desc. Borrow val, holder, origin_prio, recursive_cnt and cur_prio cells. Wand-intro the modified bundle and rebuild the updated object at the same position, preserving manager/DLL identity and pending metadata. The descriptor cur_prio cell is restored unchanged.
### `proof_of__MutexObtain_entail_wit_10_nonnull_oc` — `LLM_pre_process`

Witness prior=held and final=the supplied mutex_obtain_write on the cleared state. Use the pointer equality and apply the five-cell restore wand, now with exact val-1 in both alternatives. Consume assertS then take the nonrecursive, positive-val normal atomic step at held, using descriptor lookup to choose origin_prio and the modular count. Collapse return branch to ret KOK and show GTrans.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_00__positive_acquire/proof_reuse.md`.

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
      "positive_acquire"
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
      "positive_acquire"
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
      "positive_acquire"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_00/src/.coq_debug/group_00_positive_acquire.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_00__positive_acquire/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_00__positive_acquire/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
