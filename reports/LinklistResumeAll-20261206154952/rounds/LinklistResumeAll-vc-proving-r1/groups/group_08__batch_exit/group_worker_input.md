# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `batch_exit`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_08__batch_exit/LinklistResumeAll_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResumeAll_entail_wit_10_live`, `proof_of_LinklistResumeAll_entail_wit_11_live`, `proof_of_LinklistResumeAll_return_wit_1_live`, `proof_of_LinklistResumeAll_return_wit_2_live`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_08__batch_exit/LinklistResumeAll_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/LinklistResumeAll_lib.v`
- Every new/adapted helper uses suffix `__batch_exit`. Preserve the seed.

### `proof_of_LinklistResumeAll_entail_wit_10_live` — `LLM_pre_process`

next=list and list=selected head force remaining=nil by resume_next_select. Use the empty trace for selected queue at current (mutex uses found empty object; event retains its current id witness) and instantiate resume_queue_progress with final=current. Feed the resulting batch normal step from held to current into the safeExec at before via Crtos_RTrans and current_task_running held. Choose current as after, preserve GTrans and frame os_inv/IC.
### `proof_of_LinklistResumeAll_entail_wit_11_live` — `LLM_pre_process`

next=list and list=selected head force remaining=nil by resume_next_select. Use the empty trace for selected queue at current (mutex uses found empty object; event retains its current id witness) and instantiate resume_queue_progress with final=current. Feed the resulting batch normal step from held to current into the safeExec at before via Crtos_RTrans and current_task_running held. Choose current as after, preserve GTrans and frame os_inv/IC.
### `proof_of_LinklistResumeAll_return_wit_1_live` — `LLM_pre_process`

Instantiate after_2 with after; normalize KOK = 0 and reuse safeExec of ret with unchanged LastSeen and OutsideCritical.
### `proof_of_LinklistResumeAll_return_wit_2_live` — `LLM_pre_process`

Instantiate after_2 with after; normalize KOK = 0 and reuse safeExec of ret with unchanged LastSeen and OutsideCritical.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_08__batch_exit/proof_reuse.md`.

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
      "batch_exit"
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
      "batch_exit"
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
      "batch_exit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/_coq_builds/LinklistResumeAll-vc-proving-r1/group_08/src/.coq_debug/group_08_batch_exit.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_08__batch_exit/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_08__batch_exit/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
