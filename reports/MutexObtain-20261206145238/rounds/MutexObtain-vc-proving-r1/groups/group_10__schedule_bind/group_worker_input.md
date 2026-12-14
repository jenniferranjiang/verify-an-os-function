# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `schedule_bind`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_10__schedule_bind/MutexObtain_proof_manual.v`.
- Editable proof spans: `proof_of__MutexObtain_entail_wit_19_1_nonnull_oc`, `proof_of__MutexObtain_entail_wit_19_2_nonnull_oc`, `proof_of__MutexObtain_entail_wit_19_3_nonnull_oc`, `proof_of__MutexObtain_entail_wit_20_nonnull_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/MutexObtain-vc-proving-r1/groups/group_10__schedule_bind/MutexObtain_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexObtain_lib.v`
- Every new/adapted helper uses suffix `__schedule_bind`. Preserve the seed.

### `proof_of__MutexObtain_entail_wit_19_1_nonnull_oc` — `LLM_pre_process`

Choose prepared=delayed. Select timed MutexObtainWait normal step via positive ticks and rc=KOK. Consume assertS/atomic prefix then split wait branch bind to abs_ktask_assign and specialized schedule post. Frame delayed invariant and lock, GTrans by configuration.
### `proof_of__MutexObtain_entail_wit_19_2_nonnull_oc` — `LLM_pre_process`

Choose prepared=suspended. Guard gives negative ticks; choose untimed wait action using suspend relation. Expose schedule prefix with exact continuation and keep lock with suspended os_inv.
### `proof_of__MutexObtain_entail_wit_19_3_nonnull_oc` — `LLM_pre_process`

Same untimed wait and framed suspended snapshot under null delay alternative.
### `proof_of__MutexObtain_entail_wit_20_nonnull_oc` — `LLM_pre_process`

Choose scheduled=after; consume ret tt of specialized schedule continuation with ret WP/extensional predicate equalities. Frame OutsideCritical.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_10__schedule_bind/proof_reuse.md`.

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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--group",
      "schedule_bind"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "schedule_bind"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "schedule_bind"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/_coq_builds/MutexObtain-vc-proving-r1/group_10/src/.coq_debug/group_10_schedule_bind.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_10__schedule_bind/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-proving-r1/groups/group_10__schedule_bind/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
