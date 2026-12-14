# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `allocation_layout`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_02__allocation_layout/MutexCreate220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexCreate_partial_solve_wit_3_pure`, `proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1`, `proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2`, `proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3`, `proof_of__MutexCreate_which_implies_wit_1`, `proof_of__MutexCreate_which_implies_wit_1_split_goal_1`, `proof_of__MutexCreate_which_implies_wit_1_split_goal_2`, `proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial`, `proof_of__MutexCreate_which_implies_wit_4`, `proof_of__MutexCreate_which_implies_wit_5`, `proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/MutexCreate220-vc-proving-r1/groups/group_02__allocation_layout/MutexCreate220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexCreate220_lib.v`
- Every new/adapted helper uses suffix `__allocation_layout`. Preserve the seed.

### `proof_of__MutexCreate_partial_solve_wit_3_pure` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1`: Rewrite retval = allocated, then project malloc_addr_positive from valid_malloc_addr. Frame the zero byte array and locals.

- Split `proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2`: Project malloc_addr_bound, rewrite retval = allocated, and normalize UINT_MAX to Int.max_unsigned; frame resources.

- Split `proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3`: Project malloc_addr_aligned and reduce ALIGN_SIZE to 4, rewriting retval = allocated; frame resources.
### `proof_of__MutexCreate_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_which_implies_wit_1_split_goal_1`: Use mutex_field_offset_axiom with alignment: link is mutex+28. Positivity of mutex proves the field address is nonzero.

- Split `proof_of__MutexCreate_which_implies_wit_1_split_goal_2`: Use mutex_field_offset_axiom: pend_list is mutex+20, hence nonzero from 0<mutex.

- Split `proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial`: Apply mutex_zero_bytes__zero_bytes directly with the supplied positivity, end bound, and alignment; it transforms the full zero byte array into MutexZero including padding.
### `proof_of__MutexCreate_which_implies_wit_4` — `LLM_pre_process`

Select the second disjunct. Unfold NodeZero and expose two zero pointer cells; instantiate x=0 and x_2=0. Normalize nested field addressing and cancel in the required next/prev order.
### `proof_of__MutexCreate_which_implies_wit_5` — `aggressive_pre_process`

- Split `proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial`: Unfold store_mutex, mutex_created, and occupy_dll_node. Payload pure facts are supplied; fields reduce to val=1, recursive_cnt=0, origin_prio=255, holder=0. Empty pending addresses reduce store_dll to the self-linked sentinel already owned. Forget NodeZero management-link values into occupied/undefined node cells, keep padding, and cancel/reorder.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_02__allocation_layout/proof_reuse.md`.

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
      "allocation_layout"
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
      "allocation_layout"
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
      "allocation_layout"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexCreate220-20261206133521/_coq_builds/MutexCreate220-vc-proving-r1/group_02/src/.coq_debug/group_02_allocation_layout.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_02__allocation_layout/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-proving-r1/groups/group_02__allocation_layout/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
