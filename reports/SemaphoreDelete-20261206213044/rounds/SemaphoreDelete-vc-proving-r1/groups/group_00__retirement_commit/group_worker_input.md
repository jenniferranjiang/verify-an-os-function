# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `retirement_commit`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_00__retirement_commit/SemaphoreDelete_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreDelete_entail_wit_5_1`, `proof_of__SemaphoreDelete_entail_wit_5_2`, `proof_of__SemaphoreDelete_entail_wit_5_3`, `proof_of__SemaphoreDelete_entail_wit_5_4`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/SemaphoreDelete-vc-proving-r1/groups/group_00__retirement_commit/SemaphoreDelete_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreDelete_lib.v`
- Every new/adapted helper uses suffix `__retirement_commit`. Preserve the seed.

### `proof_of__SemaphoreDelete_entail_wit_5_1` — `LLM_pre_process`

This no-removal path has false and true results for the same idmanager_query manager original.semaphore_id. Contradict these antecedent facts before trying to construct retirement resources. The same contradiction proves either duplicate disjunct.
### `proof_of__SemaphoreDelete_entail_wit_5_2` — `LLM_pre_process`

Prove the whole obligation, choosing after = replace_semaphores (semaphore_unpublish (semaphore_addr current) (os_semaphores drained)) drained. Match the saved list decomposition and no-duplicate IDs; unfold idmanager_contains to get actual bucket membership and use the returned nonzero IdNode/link, range 0..65535, current/original/id equality and semaphore_delete_unreferenced id drained with retire_empty_semaphore_memory__retirement_commit. The helper consumes manager removal cells and detached list/payload resources to restore os_inv sg after and produce SemaphoreRetired. Frame InsideCritical. For safeExec, build abs_semaphore_delete_locked nrm with p = original.semaphore_addr, the original st_lock member, drained state, same resume effect and deletion result. Set resched true using the nonempty waiting list, then apply delete_atomic_continuation__retirement_commit with the recorded rely/running facts and original safeExec. The original/actual semaphore address equality aligns unpublication; establish Crtos_GTrans and preserve the scalar facts.
### `proof_of__SemaphoreDelete_entail_wit_5_3` — `LLM_pre_process`

This no-removal path has false and true results for the same idmanager_query manager original.semaphore_id. Its antecedent is contradictory regardless of the empty waiting queue; discharge by rewriting identical queries to equate false and true.
### `proof_of__SemaphoreDelete_entail_wit_5_4` — `LLM_pre_process`

Choose the global state obtained by unpublishing current from drained, as in the successful deletion path. Supply the managed list split, no-duplicate IDs, idmanager_contains bucket facts, returned nonzero addresses, current/original/id equalities, valid range and the unreferenced premise to retire_empty_semaphore_memory__retirement_commit; preserve the InsideCritical token. Build the locked nrm deletion step with the original member and drained resume effect, simplifying the wait-length test by the nil list to false. Apply delete_atomic_continuation__retirement_commit at st_lock using the prior rely, running and safeExec facts, so the continuation is ret tt. Discharge Crtos_GTrans and carry the saved scalar facts.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_00__retirement_commit/proof_reuse.md`.

Search relevant historical blocks when useful. The controller does not search, copy, or rename historical proofs. Decide whether to adapt them and recheck against current inputs.

## Commands

Use these exact argv/cwd objects. Shell-only tools may quote each argument for the actual shell; PowerShell uses `&` with single-quoted arguments and doubled embedded apostrophes. Follow the skill for proof modes, safety, and checks.

```json
{
  "debug": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-debug",
      "--run",
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--group",
      "retirement_commit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "development": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "retirement_commit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "check": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "retirement_commit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreDelete-20261206213044/_coq_builds/SemaphoreDelete-vc-proving-r1/group_00/src/.coq_debug/group_00_retirement_commit.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_00__retirement_commit/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-proving-r1/groups/group_00__retirement_commit/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
