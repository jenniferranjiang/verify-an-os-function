# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `nonholder`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_02__nonholder/MutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of__MutexAbandon_which_implies_wit_4`, `proof_of__MutexAbandon_entail_wit_5_nonnull_oc`, `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1`, `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2`, `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_02__nonholder/MutexAbandon_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexAbandon_lib.v`
- Every new/adapted helper uses suffix `__nonholder`. Preserve the seed.

### `proof_of__MutexAbandon_which_implies_wit_4` — `LLM_pre_process`

Apply mutex_runtime_entry extracted from safeExec to actual held with RTrans/running and os_inv. Get the cached descriptor from the registered task map. Borrow its exstatus cell and package rebuilding the invariant by changing only this descriptor exstatus. Frame all other task fields and OS modules.
### `proof_of__MutexAbandon_entail_wit_5_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1`: Unfold Crtos_GTrans and the project critical transition, which is True for every pair of states.

- Split `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2`: Construct the nonholder mutex_abandon_step using the find_addr equation and holder inequality. Consume the successful assertS at the actual held observation using safeExec at LastSeen seen, Crtos_RTrans and the lock running premise. Instantiate task_atomic_cmd by held and mutex_task_status cached (-KERROR) held with (-KERROR,false), then select the no-schedule IF branch. If spatial facts are needed to discharge the checked entry, reconstruct the post invariant via the exstatus wand and use the exact safeExec assertion semantics at the initial state-set.

- Split `proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial`: Reduce KERROR so the stored -1 is the supplied wand argument. Apply wand elimination and frame InsideCritical.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_02__nonholder/proof_reuse.md`.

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
      "nonholder"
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
      "nonholder"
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
      "nonholder"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/_coq_builds/MutexAbandon-vc-proving-r1/group_02/src/.coq_debug/group_02_nonholder.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_02__nonholder/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_02__nonholder/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
