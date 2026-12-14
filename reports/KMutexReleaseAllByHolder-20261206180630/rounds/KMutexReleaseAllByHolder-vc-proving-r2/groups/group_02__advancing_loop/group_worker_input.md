# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `advancing_loop`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_02__advancing_loop/KMutexReleaseAllByHolder_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexReleaseAllByHolder_which_implies_wit_5`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_21`, `proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live`, `proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live`, `proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live`, `proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_02__advancing_loop/KMutexReleaseAllByHolder_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/KMutexReleaseAllByHolder_lib.v`
- Every new/adapted helper uses suffix `__advancing_loop`. Preserve the seed.

### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_5` — `LLM_pre_process`

Reassociate the recorded append and destruct tail. Borrow node_next at the final prefix record of management DLL; retain complement and recovery wand. Nil tail gives sentinel; cons gives front link. Derive link/sentinel distinctness from conflicting owned DLL fields.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_21` — `LLM_pre_process`

Reassociate the recorded append and destruct tail. Borrow node_next at the final prefix record of management DLL; retain complement and recovery wand. Nil tail gives sentinel; cons gives front link. Derive link/sentinel distinctness from conflicting owned DLL fields. Use finished.addr=original.addr to locate post's final prefix link.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live` — `LLM_pre_process`

Apply the recovery wand to actual next, frame local node slot, and choose extended prefix, tail suffix, post current and committed released state by supplied equations and effect. Select arm from tail shape. Take cons/right arm.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live` — `LLM_pre_process`

Apply the recovery wand to actual next, frame local node slot, and choose extended prefix, tail suffix, post current and committed released state by supplied equations and effect. Select arm from tail shape. Take nil/sentinel arm.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live` — `LLM_pre_process`

Choose released'=replace_mutexes (released.os_mutexes ++ [original]) released. Since holder<>task the flat_map appends no waiters and mapped singleton is original. Keep original ready witness; app_assoc and record overwrite identify new current with old. Recover current through actual next-field wand. Take cons/right arm.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live` — `LLM_pre_process`

Choose released'=replace_mutexes (released.os_mutexes ++ [original]) released. Since holder<>task the flat_map appends no waiters and mapped singleton is original. Keep original ready witness; app_assoc and record overwrite identify new current with old. Recover current through actual next-field wand. Take nil/sentinel arm.

## Helpers

- `release_next_segment__advancing_loop` (local): Induct over explicit DLL prefix to focus final-prefix next and compose complement wand. Membership and address come from given concatenation and finished.addr equality; prove nonaliasing by separated sentinel/node fields.
- `release_snoc_nonholder__advancing_loop` (local): Pure snoc law for release effect under different holder. Reduce selected waiter flat_map and object map on singleton; keep ready witness and all record updates unchanged.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_02__advancing_loop/proof_reuse.md`.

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
      "advancing_loop"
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
      "advancing_loop"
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
      "advancing_loop"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/_coq_builds/KMutexReleaseAllByHolder-vc-proving-r2/group_02/src/.coq_debug/group_02_advancing_loop.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_02__advancing_loop/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r2/groups/group_02__advancing_loop/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
