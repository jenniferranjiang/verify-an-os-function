# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `open_and_scalar`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/KMutexDelete-vc-proving-r1/groups/group_02__open_and_scalar/KMutexDelete_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexDelete_entail_wit_1`, `proof_of_KMutexDelete_entail_wit_1_split_goal_1`, `proof_of_KMutexDelete_partial_solve_wit_3_pure`, `proof_of_KMutexDelete_partial_solve_wit_3_pure_split_goal_1`, `proof_of_KMutexDelete_partial_solve_wit_3_pure_split_goal_2`, `proof_of_KMutexDelete_which_implies_wit_1`, `proof_of_KMutexDelete_which_implies_wit_1_split_goal_1`, `proof_of_KMutexDelete_which_implies_wit_1_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexDelete_entail_wit_1` — `aggressive_pre_process`

- Split `proof_of_KMutexDelete_entail_wit_1_split_goal_1`: Unfold NULL_PTR, reflexivity.
### `proof_of_KMutexDelete_partial_solve_wit_3_pure` — `aggressive_pre_process`

- Split `proof_of_KMutexDelete_partial_solve_wit_3_pure_split_goal_1`: Apply IntLib.unsigned_Lastnbits_range at n=16, then project lower bound.

- Split `proof_of_KMutexDelete_partial_solve_wit_3_pure_split_goal_2`: Apply the same range lemma, change 2^16 to 65536, project upper bound.
### `proof_of_KMutexDelete_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of_KMutexDelete_which_implies_wit_1_split_goal_1`: Normalize the CNotation address expression and apply addr_of_LE_var_not_zero; frame/drop os_inv for this pure split.

- Split `proof_of_KMutexDelete_which_implies_wit_1_split_goal_spatial`: Unfold os_inv and mutex_inv on the premise, extract mutex_context and its manager_ptr equality to the symbol. Rearrange using sepcon associativity and commutativity to expose the unique store_idmanager cell bundle. Frame the other modules, done table and DLL, build its restoration wand by adjunction: reintroduce the same manager and reassemble os_inv using the extracted world/context pure facts.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_02__open_and_scalar/proof_reuse.md`.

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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
      "--group",
      "open_and_scalar"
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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "open_and_scalar"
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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "open_and_scalar"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/_coq_builds/KMutexDelete-vc-proving-r1/group_02/src/.coq_debug/group_02_open_and_scalar.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_02__open_and_scalar/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_02__open_and_scalar/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
