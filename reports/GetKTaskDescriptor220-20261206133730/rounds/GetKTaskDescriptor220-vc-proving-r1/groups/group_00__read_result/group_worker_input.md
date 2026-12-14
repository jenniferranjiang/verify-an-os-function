# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `read_result`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/GetKTaskDescriptor220-vc-proving-r1/groups/group_00__read_result/GetKTaskDescriptor220_proof_manual.v`.
- Editable proof spans: `proof_of_GetKTaskDescriptor_return_wit_1`, `proof_of_GetKTaskDescriptor_return_wit_2`, `proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure`, `proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1`, `proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure`, `proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/GetKTaskDescriptor220-vc-proving-r1/groups/group_00__read_result/GetKTaskDescriptor220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/task/GetKTaskDescriptor220_lib.v`
- Every new/adapted helper uses suffix `__read_result`. Preserve the seed.

### `proof_of_GetKTaskDescriptor_return_wit_1` — `LLM_pre_process`

Select the first disjunct of the whole return VC and instantiate after := current. Preserve/cancel OutsideCritical sg current. Destruct the safeExec premise into an observed set states with LastSeen before states and weakestpre abs_get_ktask_descriptor X. LastSeen identifies states with Crtos_RTrans before, so the given Crtos_RTrans before current supplies states current. Instantiate the normal os_atomic_cmd step with before=current, after=current, result=current.(os_assign).(assignRunningTask), and target set Crtos_RTrans current. The locked getter relation is reflexive state equality and the running-task projection. Apply weakestpre normal-postcondition to obtain X result (Crtos_RTrans current); build safeExec (LastSeen current) (ret result) X using that set as its existential witness and the ret normal relation. No heap update or extra current-task-validity assumption is needed.
### `proof_of_GetKTaskDescriptor_return_wit_2` — `LLM_pre_process`

Select the first disjunct of the whole return VC and instantiate after := current. Preserve/cancel OutsideCritical sg current. Destruct the safeExec premise into an observed set states with LastSeen before states and weakestpre abs_get_ktask_descriptor X. LastSeen identifies states with Crtos_RTrans before, so the given Crtos_RTrans before current supplies states current. Instantiate the normal os_atomic_cmd step with before=current, after=current, result=current.(os_assign).(assignRunningTask), and target set Crtos_RTrans current. The locked getter relation is reflexive state equality and the running-task projection. Apply weakestpre normal-postcondition to obtain X result (Crtos_RTrans current); build safeExec (LastSeen current) (ret result) X using that set as its existential witness and the ret normal relation. No heap update or extra current-task-validity assumption is needed. In the null branch, substitute task=0 and rewrite current.(os_assign).(assignRunningTask)=0 from the two supplied equalities before matching the returned value.
### `proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure` — `aggressive_pre_process`

- Split `proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1`: The consequent is only the pure Crtos_GTrans current current. It follows by reflexivity of the CriticalSTS guarantee relation (or unfolding its reflexive definition); introduce the pure fact while discarding/frame-solving the antecedent os_inv, lock scalar, task pointer and InsideCritical. Bounds on saved and the nonnull branch guard are not needed for this reflexive transition.
### `proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure` — `aggressive_pre_process`

- Split `proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1`: Same reflexive Crtos_GTrans current current fact as the nonnull branch. The antecedent task cell stores task=0, but no state transition or memory change is required. Use guarantee reflexivity and pure entailment introduction; no new numerical premise is needed.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-proving-r1/groups/group_00__read_result/proof_reuse.md`.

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
      "GetKTaskDescriptor220-20261206133730",
      "--round",
      "GetKTaskDescriptor220-vc-proving-r1",
      "--group",
      "read_result"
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
      "GetKTaskDescriptor220-20261206133730",
      "--round",
      "GetKTaskDescriptor220-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "read_result"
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
      "GetKTaskDescriptor220-20261206133730",
      "--round",
      "GetKTaskDescriptor220-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "read_result"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/GetKTaskDescriptor220-20261206133730/_coq_builds/GetKTaskDescriptor220-vc-proving-r1/group_00/src/.coq_debug/group_00_read_result.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-proving-r1/groups/group_00__read_result/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-proving-r1/groups/group_00__read_result/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
