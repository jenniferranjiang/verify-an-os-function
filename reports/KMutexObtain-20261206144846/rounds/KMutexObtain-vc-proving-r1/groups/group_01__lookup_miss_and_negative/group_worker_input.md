# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_miss_and_negative`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/KMutexObtain-vc-proving-r1/groups/group_01__lookup_miss_and_negative/KMutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexObtain_entail_wit_2`, `proof_of_KMutexObtain_entail_wit_2_split_goal_1`, `proof_of_KMutexObtain_entail_wit_2_split_goal_2`, `proof_of_KMutexObtain_entail_wit_2_split_goal_spatial`, `proof_of_KMutexObtain_return_wit_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexObtain_entail_wit_2` — `aggressive_pre_process`

- Split `proof_of_KMutexObtain_entail_wit_2_split_goal_1`: Use Crtos_GTrans reflexivity at current; spatial heap is irrelevant for this split.

- Split `proof_of_KMutexObtain_entail_wit_2_split_goal_2`: Use pure id-map and bucket consistency from the owned manager assertion, keeping it framed. At id cast to uint16 the lookup-miss fact excludes an occurrence from the manager idlist, and the valid bucket contents include each mutex ID in its canonical filtered bucket. Derive mutex_delete_find_id = None by list induction and the manager bucket projection. Select the nonnegative guard, witness current in LastSeen(before) using RTrans, and execute the atomic lookup None step using current_task_running. Reduce the resulting bind continuation to ret (-1) at LastSeen(current).

- Split `proof_of_KMutexObtain_entail_wit_2_split_goal_spatial`: Frame InsideCritical, then eliminate the manager restoration wand against exactly the same-ID-manager resource.
### `proof_of_KMutexObtain_return_wit_3` — `LLM_pre_process`

Select the negative branch of abs_kmutex_obtain with id < 0; reduce the return constant KERROR to 1, retaining the initial safeExec post. Choose the before state for the return existential and frame OutsideCritical on the full-resource alternative, or use emp on the pure alternative.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_01__lookup_miss_and_negative/proof_reuse.md`.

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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
      "--group",
      "lookup_miss_and_negative"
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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "lookup_miss_and_negative"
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
      "KMutexObtain-20261206144846",
      "--round",
      "KMutexObtain-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "lookup_miss_and_negative"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexObtain-20261206144846/_coq_builds/KMutexObtain-vc-proving-r1/group_01/src/.coq_debug/group_01_lookup_miss_and_negative.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_01__lookup_miss_and_negative/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexObtain-20261206144846/rounds/KMutexObtain-vc-proving-r1/groups/group_01__lookup_miss_and_negative/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
