# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `scalar_facts`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_03__scalar_facts/MutexDelete220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexDelete_entail_wit_1_nonnull_oc`, `proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1`, `proof_of__MutexDelete_entail_wit_2_null`, `proof_of__MutexDelete_entail_wit_2_null_split_goal_1`, `proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure`, `proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1`, `proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2`, `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure`, `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1`, `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2`, `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_03__scalar_facts/MutexDelete220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexDelete220_lib.v`
- Every new/adapted helper uses suffix `__scalar_facts`. Preserve the seed.

### `proof_of__MutexDelete_entail_wit_1_nonnull_oc` — `aggressive_pre_process`

- Split `proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1`: NULL_PTR unfolds to 0; reflexivity.
### `proof_of__MutexDelete_entail_wit_2_null` — `aggressive_pre_process`

- Split `proof_of__MutexDelete_entail_wit_2_null_split_goal_1`: NULL_PTR unfolds to 0; reflexivity.
### `proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure` — `aggressive_pre_process`

- Split `proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1`: Project valid_store_ptr from stack mutex slot to get mutex >= 0. Existing mutex_field_offset_axiom applies to aligned (-20): its pend_list offset makes that address 0. If the generated field address of mutex also were 0, bridge typed/generated rvalues with eval_addr, then addr_of_arrow_field_inv forces mutex = -20, contradiction. Unfold NULL_PTR.

- Split `proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2`: Unfold mutex_pending_head; normalize generated and typed address expressions via eval_addr and equivalence congruence.
### `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure` — `aggressive_pre_process`

- Split `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1`: Use CNotation.addr_of_LE_var_not_zero on the global k_mutex_id_manager symbol.

- Split `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2`: Project store_ushort_range/valid_store_ushort from the delete_mutex_id stack cell and introduce the lower bound.

- Split `proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3`: Project the UShort upper bound 65535 from the delete_mutex_id stack cell and use lia.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_03__scalar_facts/proof_reuse.md`.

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
      "MutexDelete220-20261206134357",
      "--round",
      "MutexDelete220-vc-proving-r1",
      "--group",
      "scalar_facts"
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
      "MutexDelete220-20261206134357",
      "--round",
      "MutexDelete220-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "scalar_facts"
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
      "MutexDelete220-20261206134357",
      "--round",
      "MutexDelete220-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "scalar_facts"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/_coq_builds/MutexDelete220-vc-proving-r1/group_03/src/.coq_debug/group_03_scalar_facts.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_03__scalar_facts/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_03__scalar_facts/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
