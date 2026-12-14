# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `holder_counter`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_01__holder_counter/MutexAbandon_proof_manual.v`.
- Editable proof spans: `proof_of__MutexAbandon_which_implies_wit_1`, `proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial`, `proof_of__MutexAbandon_which_implies_wit_3`, `proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial`, `proof_of__MutexAbandon_which_implies_wit_5`, `proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial`, `proof_of__MutexAbandon_which_implies_wit_6`, `proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial`, `proof_of__MutexAbandon_which_implies_wit_8`, `proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/MutexAbandon-vc-proving-r1/groups/group_01__holder_counter/MutexAbandon_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexAbandon_lib.v`
- Every new/adapted helper uses suffix `__holder_counter`. Preserve the seed.

### `proof_of__MutexAbandon_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial`: Split global mutex store_dll at the first find_addr match; unfold its store_mutex payload and borrow holder. Return wand by adjunction, reassembling the same payload/DLL and framing untouched modules.
### `proof_of__MutexAbandon_which_implies_wit_3` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial`: Apply the holder wand to its matching holder cell.
### `proof_of__MutexAbandon_which_implies_wit_5` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial`: Apply the holder wand to its matching holder cell.
### `proof_of__MutexAbandon_which_implies_wit_6` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial`: Split global DLL by the first find_addr match. Borrow recursive_cnt; rebuilding with the uint8-decrement value replaces the same first object. Other fields, ID manager, task state and pending links are unaffected. Establish os_world_wf for the modified mutex record by preserving identity and pending-list projections.
### `proof_of__MutexAbandon_which_implies_wit_8` — `aggressive_pre_process`

- Split `proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial`: Rewrite the unsigned count using its zero premise, then apply the recursive_cnt wand.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_01__holder_counter/proof_reuse.md`.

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
      "holder_counter"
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
      "holder_counter"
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
      "holder_counter"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexAbandon-20261206145238/_coq_builds/MutexAbandon-vc-proving-r1/group_01/src/.coq_debug/group_01_holder_counter.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_01__holder_counter/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexAbandon-20261206145238/rounds/MutexAbandon-vc-proving-r1/groups/group_01__holder_counter/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
