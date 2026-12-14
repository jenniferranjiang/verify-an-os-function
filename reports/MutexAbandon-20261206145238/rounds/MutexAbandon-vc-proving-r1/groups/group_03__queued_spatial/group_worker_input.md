# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `queued_spatial`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_03__queued_spatial/MutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of__MutexAbandon_which_implies_wit_9`, `proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial`, `proof_of__MutexAbandon_which_implies_wit_10`, `proof_of__MutexAbandon_which_implies_wit_12`, `proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial`, `proof_of__MutexAbandon_which_implies_wit_13`, `proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial`, `proof_of__MutexAbandon_which_implies_wit_15`, `proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_03__queued_spatial/MutexAbandon_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexAbandon_lib.v`
- Every new/adapted helper uses suffix `__queued_spatial`. Preserve the seed.

### `proof_of__MutexAbandon_which_implies_wit_9` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial`: Show the first matching object in the written state is the zero-count record. Borrow its pending store_dll from the mutex payload; its pending addresses and task map are unchanged. Form the wand by recomposing with the borrowed DLL.
### `proof_of__MutexAbandon_which_implies_wit_10` — `LLM_pre_process`

The nonempty mapped pending list is waiter::rest. Open the pending DLL head and its pure_suspend_sched_link node payload to discover a map descriptor and aligned task address. Factor a head-next-cell reconstruction wand by recomposing the DLL then applying the original DLL wand. No task payload ownership is duplicated.
### `proof_of__MutexAbandon_which_implies_wit_12` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial`: Apply the wand to the exact head next cell and regenerate the zero-count invariant.
### `proof_of__MutexAbandon_which_implies_wit_13` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial`: Locate the first same-address mutex in the zero-count state and the waiter descriptor from the task map equation. Borrow holder, origin_prio, count and the task priority cell; use the task cell unchanged and frame task invariant when reconstructing. Repeated first-match edits collapse to the final write, with all ID and pending fields unchanged.
### `proof_of__MutexAbandon_which_implies_wit_15` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial`: The updated holder and cur_prio field both refer to waiter in the current declaration. Supply the four matching cells to the existing wand. No separate task/waiter equality is needed.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_03__queued_spatial/proof_reuse.md`.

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
      "queued_spatial"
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
      "queued_spatial"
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
      "queued_spatial"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/_coq_builds/MutexAbandon-vc-proving-r1/group_03/src/.coq_debug/group_03_queued_spatial.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_03__queued_spatial/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_03__queued_spatial/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
