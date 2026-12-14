# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `mutex_fields`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_03__mutex_fields/KMutexReleaseAllByHolder_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexReleaseAllByHolder_which_implies_wit_1`, `proof_of_KMutexReleaseAllByHolder_entail_wit_4_live`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_2`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_8`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_10`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_03__mutex_fields/KMutexReleaseAllByHolder_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/KMutexReleaseAllByHolder_lib.v`
- Every new/adapted helper uses suffix `__mutex_fields`. Preserve the seed.

### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_1` — `LLM_pre_process`

Project os_world_wf from os_inv and sentinel address from mutex context. Unfold management DLL to borrow sentinel next and preserve reconstruction wand. Witness empty/sentinel or front/link; show front link distinct by incompatible separated next slots.
### `proof_of_KMutexReleaseAllByHolder_entail_wit_4_live` — `LLM_pre_process`

In cons alternative use known node=original.link and extract alignment from store_mutex at the explicit list position. Return original/tail and restore same os_inv. Nil alternative contradicts guard.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_2` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial`: Rewrite current.os_mutexes as prefix ++ original :: tail and focus the payload at that exact address. Retain ID manager, other DLL pieces and untouched invariant frames. Recombine under current or specified replacement, using preserved address, ID, pending owner sequence and unrelated state projections. Borrow holder unchanged.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_8` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial`: Rewrite current.os_mutexes as prefix ++ original :: tail and focus the payload at that exact address. Retain ID manager, other DLL pieces and untouched invariant frames. Recombine under current or specified replacement, using preserved address, ID, pending owner sequence and unrelated state projections. Borrow recursive_cnt and return a zeroed record.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_10` — `aggressive_pre_process`

- Split `proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial`: Rewrite current.os_mutexes as prefix ++ original :: tail and focus the payload at that exact address. Retain ID manager, other DLL pieces and untouched invariant frames. Recombine under current or specified replacement, using preserved address, ID, pending owner sequence and unrelated state projections. Focus zeroed record and its unchanged pending list, using equality of task map across zero_state. Borrow pending DLL unchanged.

## Helpers

- `release_focus_payload__mutex_fields` (local): DLL prefix focus and reassembly at exact selected node; derive alignment from payload and keep address/ID/owner invariants for field mutations. Use induction over prefix and separation adjunction.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_03__mutex_fields/proof_reuse.md`.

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
      "KMutexReleaseAllByHolder-vc-proving-r3",
      "--group",
      "mutex_fields"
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
      "KMutexReleaseAllByHolder-vc-proving-r3",
      "--target-kind",
      "group-development",
      "--group",
      "mutex_fields"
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
      "KMutexReleaseAllByHolder-vc-proving-r3",
      "--target-kind",
      "group-check",
      "--group",
      "mutex_fields"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/_coq_builds/KMutexReleaseAllByHolder-vc-proving-r3/group_03/src/.coq_debug/group_03_mutex_fields.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_03__mutex_fields/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_03__mutex_fields/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
