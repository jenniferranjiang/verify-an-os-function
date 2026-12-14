# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `invariant_open`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_00__invariant_open/MutexCreate220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexCreate_which_implies_wit_2`, `proof_of__MutexCreate_which_implies_wit_2_split_goal_1`, `proof_of__MutexCreate_which_implies_wit_2_split_goal_2`, `proof_of__MutexCreate_which_implies_wit_2_split_goal_3`, `proof_of__MutexCreate_which_implies_wit_2_split_goal_4`, `proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_00__invariant_open/MutexCreate220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexCreate220_lib.v`
- Every new/adapted helper uses suffix `__invariant_open`. Preserve the seed.

### `proof_of__MutexCreate_which_implies_wit_2` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_which_implies_wit_2_split_goal_1`: Open os_inv/mutex_inv and extract the mapped DLL payload for a hypothetical member with mutex_addr = mutex. Frame other modules and apply mutex_payload_conflict__invariant_open_failure to store_mutex ** MutexZero. Contradiction proves freshness; no allocation-origin assumption is required.

- Split `proof_of__MutexCreate_which_implies_wit_2_split_goal_2`: Project mutex_context from the mutex_inv conjunct of os_inv, framing MutexZero and all other modules.

- Split `proof_of__MutexCreate_which_implies_wit_2_split_goal_3`: Project addr_aligned mutex 4 from the pure conjunct of MutexZero, with os_inv framed.

- Split `proof_of__MutexCreate_which_implies_wit_2_split_goal_4`: Project mutex <> 0 from MutexZero, with os_inv framed.

- Split `proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial`: Unfold os_inv and mutex_inv; obtain global symbol equalities from mutex_context and rewrite manager/list head addresses. Fold all non-mutex resources and old os_world_wf into mutex_create_frame. Open MutexZero, forget ZeroIdNode field values to store_idnode_insert_ready, preserve the four zero-valued fields, two NodeZero objects and padding; cancel/reorder the exact resources.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_00__invariant_open/proof_reuse.md`.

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
      "invariant_open"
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
      "invariant_open"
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
      "invariant_open"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/_coq_builds/MutexCreate220-vc-proving-r1/group_00/src/.coq_debug/group_00_invariant_open.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_00__invariant_open/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_00__invariant_open/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
