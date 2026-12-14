# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `entry_and_exit`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_01__entry_and_exit/KMutexReleaseAllByHolder_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic`, `proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1`, `proof_of_KMutexReleaseAllByHolder_entail_wit_2_null`, `proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1`, `proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live`, `proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live`, `proof_of_KMutexReleaseAllByHolder_return_wit_2_live`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_01__entry_and_exit/KMutexReleaseAllByHolder_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/KMutexReleaseAllByHolder_lib.v`
- Every new/adapted helper uses suffix `__entry_and_exit`. Preserve the seed.

### `proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1`: Unfold concrete NULL_PTR.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_2_null` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1`: Unfold concrete NULL_PTR.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live` — `LLM_pre_process`

Recover os_inv by sentinel next wand. Frame node local; choose prefix=[], suffix=[], current=before, released=before with mutex list emptied. Reduce empty waiter map and ready fold, use delay filter and map extensionality. Take sentinel arm.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live` — `LLM_pre_process`

Recover os_inv by sentinel next wand. Frame node local; choose prefix=[], suffix=front::tail, current=before, released=before with mutex list emptied. Empty batch identity on other fields. Take cons arm using exact stored first and nonsentinel premises.
### `proof_of_KMutexReleaseAllByHolder_return_wit_2_live` — `LLM_pre_process`

Suffix=[], so prefix=before.os_mutexes and current=released by app_nil and record identity. Witness after=released, frame os_inv and use existing effect. Nonempty-loop alternative has contradictory sentinel and non-sentinel guards.

## Helpers

- None planned.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_01__entry_and_exit/proof_reuse.md`.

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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r2",
      "--group",
      "entry_and_exit"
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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r2",
      "--target-kind",
      "group-development",
      "--group",
      "entry_and_exit"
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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r2",
      "--target-kind",
      "group-check",
      "--group",
      "entry_and_exit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/_coq_builds/KMutexReleaseAllByHolder-vc-proving-r2/group_01/src/.coq_debug/group_01_entry_and_exit.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_01__entry_and_exit/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_01__entry_and_exit/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
