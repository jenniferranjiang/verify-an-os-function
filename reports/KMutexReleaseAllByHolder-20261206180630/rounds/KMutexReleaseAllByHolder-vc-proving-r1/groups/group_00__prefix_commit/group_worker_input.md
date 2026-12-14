# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `prefix_commit`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r1/groups/group_00__prefix_commit/KMutexReleaseAllByHolder_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live`, `proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r1/groups/group_00__prefix_commit/KMutexReleaseAllByHolder_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/KMutexReleaseAllByHolder_lib.v`
- Every new/adapted helper uses suffix `__prefix_commit`. Preserve the seed.

### `proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live` — `LLM_pre_process`

Identify selected wakeup task and rest from returned head effect using PreH4 and PreH10. Specialize wakeup to this physical mutex using owned sentinel uniqueness and NoDup global task owners to exclude other lists. Set finished to chosen with pending replaced by rest, post=after, and committed=after with mutex list restricted to old released prefix plus finished. Original-before owner NoDup means target is not a prefix waiter. Extend prefix ready fold by actual final insertion, using preserved descriptor fields to transport RRR comparisons to original task map. Compose task updates and exact delay removal/filter against appended waiter; use active/inactive separation and resulting invariant for uniqueness. Unchanged record projections follow from wakeup frame. Cancel os_inv after; no local stack allocation.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live` — `LLM_pre_process`

Set finished=cleared, committed=replace_mutexes (released.os_mutexes ++ [cleared]) released and post=empty_state. Owned empty queue adds no waiter to flat_map, so prefix ready/task/delay effects unchanged. Mapped singleton is cleared with uint16 increment. Rewrite current and empty_state equations and cancel unchanged os_inv frame; no extra local slot.

## Helpers

- `release_prefix_queue_owner__prefix_commit` (local): Use retained os_world_wf and actual physical list ownership to identify callee's selected queue; NoDup owner concatenation disjoins selected task from prefix and all other owner lists. Original-before world NoDup gives disjointness from prior released heads.
- `release_prefix_ready_snoc__prefix_commit` (local): Append one wakeup to original prefix ready fold; rest-timeslice and other RRR observations preserved by set_task_desc_woken. Use selected task's unchanged original descriptor; combine independently exact task update and active delay filter/lookup via removal, uniqueness and post-state active/inactive separation.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r1/groups/group_00__prefix_commit/proof_reuse.md`.

Search relevant historical blocks when useful. The controller does not search, copy, or rename historical proofs. Decide whether to adapt them and recheck against current inputs.

## Current repair 1

prefix_commit: witness `proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live` contains Admitted/Abort
prefix_commit: witness `proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live` contains Admitted/Abort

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
      "KMutexReleaseAllByHolder-vc-proving-r1",
      "--group",
      "prefix_commit"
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
      "KMutexReleaseAllByHolder-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "prefix_commit"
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
      "KMutexReleaseAllByHolder-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "prefix_commit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/_coq_builds/KMutexReleaseAllByHolder-vc-proving-r1/group_00/src/.coq_debug/group_00_prefix_commit.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r1/groups/group_00__prefix_commit/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r1/groups/group_00__prefix_commit/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
