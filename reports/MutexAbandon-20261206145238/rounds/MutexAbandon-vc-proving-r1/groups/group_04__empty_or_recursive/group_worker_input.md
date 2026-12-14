# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `empty_or_recursive`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_04__empty_or_recursive/MutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of__MutexAbandon_which_implies_wit_16`, `proof_of__MutexAbandon_which_implies_wit_16_split_goal_1`, `proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial`, `proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc`, `proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_04__empty_or_recursive/MutexAbandon_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexAbandon_lib.v`
- Every new/adapted helper uses suffix `__empty_or_recursive`. Preserve the seed.

### `proof_of__MutexAbandon_which_implies_wit_16` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_16_split_goal_1`: Case-split pending_addrs; the mapped cons cannot be nil.

- Split `proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial`: Use the existing wand to recover the zero-count invariant from the pending DLL. Borrow value, holder and priority for the empty branch and make a reconstruction wand for the final write. The update preserves ID, address and pending lists and composes at the same first occurrence.
### `proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc` — `LLM_pre_process`

Take released=the final empty-pending mutex_abandon_write state. Apply the three-cell reconstruction wand. Build the normal mutex_abandon_step with original using mapped nil, count zero and owner equality; choose (KOK,false), apply task_atomic_cmd at actual held, select the unscheduled branch, and establish trivial GTrans.
### `proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc` — `LLM_pre_process`

Take released=the decrement write state and apply the counter-cell wand. Construct the nonzero-count owner step with original and (KOK,false), consume task_atomic_cmd at held, retain ret KOK. GTrans is trivial.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_04__empty_or_recursive/proof_reuse.md`.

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
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--group",
      "empty_or_recursive"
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
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "empty_or_recursive"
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
      "MutexAbandon-20261206145238",
      "--round",
      "MutexAbandon-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "empty_or_recursive"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/_coq_builds/MutexAbandon-vc-proving-r1/group_04/src/.coq_debug/group_04_empty_or_recursive.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_04__empty_or_recursive/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_04__empty_or_recursive/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
