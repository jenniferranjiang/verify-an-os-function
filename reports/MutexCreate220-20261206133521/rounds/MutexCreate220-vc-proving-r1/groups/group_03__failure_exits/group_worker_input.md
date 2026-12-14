# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `failure_exits`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_03__failure_exits/MutexCreate220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexCreate_entail_wit_1_1`, `proof_of__MutexCreate_entail_wit_1_1_split_goal_1`, `proof_of__MutexCreate_return_wit_2`, `proof_of__MutexCreate_return_wit_3`, `proof_of__MutexCreate_return_wit_4`, `proof_of__MutexCreate_which_implies_wit_3`, `proof_of__MutexCreate_which_implies_wit_3_split_goal_1`, `proof_of__MutexCreate_which_implies_wit_3_split_goal_2`, `proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_03__failure_exits/MutexCreate220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexCreate220_lib.v`
- Every new/adapted helper uses suffix `__failure_exits`. Preserve the seed.

### `proof_of__MutexCreate_entail_wit_1_1` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_entail_wit_1_1_split_goal_1`: Assume idmanager_min_free_id at -1; its nonnegative bound contradicts -1. Thus the implication holds without requiring manager memory.
### `proof_of__MutexCreate_return_wit_2` — `LLM_pre_process`

Choose the first disjunct, instantiate after=st_lock, unfold NOMEMORY=5, reuse the safeExec return premise and cancel OutsideCritical.
### `proof_of__MutexCreate_return_wit_3` — `LLM_pre_process`

The branch is impossible: retval=0 and retval=allocated contradict malloc_addr_positive from valid_malloc_addr. Eliminate that contradiction in either disjunct; do not discard a real allocated block.
### `proof_of__MutexCreate_return_wit_4` — `LLM_pre_process`

Choose first disjunct, instantiate after=before, and keep OutsideCritical. From safeExec for abs_mutex_create select its malloc-failure ret(-NOMEMORY) branch; unfold NOMEMORY=5. No lock transition is needed.
### `proof_of__MutexCreate_which_implies_wit_3` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_which_implies_wit_3_split_goal_1`: Crtos_GTrans st_lock st_lock holds reflexively; use the definition/reflexivity fact, framing all resources.

- Split `proof_of__MutexCreate_which_implies_wit_3_split_goal_2`: Select the atomic branch of abs_mutex_create, observed state st_lock from Crtos_RTrans and current_task_running. Use the failure normal step of abs_mutex_create_locked with result=-NOMEMORY and unchanged state; apply the standard safeExec continuation rule. No capacity-full fact is needed because the abstract failure branch is unconditional.

- Split `proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial`: Unfold mutex_create_frame and reconstruct original mutex_inv from the unchanged manager and DLL, using os_world_wf/global mutex_context for symbol addresses. Reassemble os_inv. Remaining private ID node, four zero fields, two NodeZero structures, and zero padding weaken to MutexRaw by forgetting values, preserving nonzero/alignment facts.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_03__failure_exits/proof_reuse.md`.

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
      "MutexCreate220-20261206133521",
      "--round",
      "MutexCreate220-vc-proving-r1",
      "--group",
      "failure_exits"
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
      "MutexCreate220-20261206133521",
      "--round",
      "MutexCreate220-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "failure_exits"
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
      "MutexCreate220-20261206133521",
      "--round",
      "MutexCreate220-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "failure_exits"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/_coq_builds/MutexCreate220-vc-proving-r1/group_03/src/.coq_debug/group_03_failure_exits.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_03__failure_exits/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_03__failure_exits/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
