# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `detach`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_00__detach/MutexDelete220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexDelete_entail_wit_6_1_nonnull_oc`, `proof_of__MutexDelete_entail_wit_6_2_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_00__detach/MutexDelete220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexDelete220_lib.v`
- Every new/adapted helper uses suffix `__detach`. Preserve the seed.

### `proof_of__MutexDelete_entail_wit_6_1_nonnull_oc` — `LLM_pre_process`

Choose full branch. PreH1 and PreH6 give contradictory Boolean queries for the same manager and ID.
### `proof_of__MutexDelete_entail_wit_6_2_nonnull_oc` — `LLM_pre_process`

Choose full branch and instantiate after := replace_mutexes (prefix ++ suffix) held. NoDup address map plus decomposition makes remove-by-address equal prefix ++ suffix, and empty removed pending leaves os_sched_owners unchanged. Derive exact removed ID node from idmanager_contains and NoDup ID map through filter/map; compute bucket index with stable hoffset=16 and the canonical seq buckets. Removing original by ID drops exactly that node and its ID from the manager; prove through filter over prefix/original/suffix and replace_Znth at id mod 16. Use stable context to cancel global roots, rebuild os_world_wf/os_inv with unchanged frame and rejoined DLL. Convert removed store_mutex and its empty pend DLL, returned ID slot 65535, both self-linked nodes and padding to MutexRaw with existing mutex ABI/layout facts and forget values. Extract successful assertS check and eliminate safeExec of task_atomic_cmd with observed held (RTrans seen held and current_task_running held), removed original, target after; derive continuation ret tt on LastSeen after. GTrans is True.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_00__detach/proof_reuse.md`.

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
      "detach"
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
      "detach"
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
      "detach"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/_coq_builds/MutexDelete220-vc-proving-r1/group_00/src/.coq_debug/group_00_detach.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_00__detach/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_00__detach/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
