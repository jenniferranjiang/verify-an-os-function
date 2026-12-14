# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `batch_entry`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_02__batch_entry/LinklistResumeAll_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc`, `proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_02__batch_entry/LinklistResumeAll_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/LinklistResumeAll_lib.v`
- Every new/adapted helper uses suffix `__batch_entry`. Preserve the seed.

### `proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc` — `LLM_pre_process`

Choose current for held and select the concrete observed queue by the entry check extracted from safeExec (wp_assertS), using Crtos_RTrans, current_task_running and the owned os_inv. Its present witness fixes waiting. Instantiate the progress continuation by proving the legal initial snapshot’s complete per-head sequence implies the published aggregate effect, simultaneously transporting ready insertion, task update, delay cancellation and the selected queue filter. Frame the same IC/invariant and forget local pointer values.
### `proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc` — `LLM_pre_process`

Choose current for held and select the concrete observed queue by the entry check extracted from safeExec (wp_assertS), using Crtos_RTrans, current_task_running and the owned os_inv. Its present witness fixes waiting. Instantiate the progress continuation by proving the legal initial snapshot’s complete per-head sequence implies the published aggregate effect, simultaneously transporting ready insertion, task update, delay cancellation and the selected queue filter. Frame the same IC/invariant and forget local pointer values. Use ResumeMutex p and convert the mutex-specific assertion/program to the queue-indexed one.

## Helpers

- `complete_batch_effect__batch_entry` (local): With os_inv of the initial state, its selected pending sequence, completed step relation and empty selected final pending, prove the corresponding public effect for each queue constructor. Extract NoDup, suspended registration, cross-queue disjointness and delay address uniqueness from legal initial ownership. Induct on waiting to compose singleton steps. Show prior updates preserve rest-timeslice and sched fields read by RRR on other descriptors, transport the ready fold, characterize delay inactive map and active filter by NoDup links, and collapse selected queue pending updates; preserve other queues, task registration and scheduler runtime components. For mutex nil, prove setting already-nil pending to nil is identity using the initial unique address lookup.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_02__batch_entry/proof_reuse.md`.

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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
      "--group",
      "batch_entry"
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "batch_entry"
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "batch_entry"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/_coq_builds/LinklistResumeAll-vc-proving-r1/group_02/src/.coq_debug/group_02_batch_entry.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_02__batch_entry/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_02__batch_entry/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
