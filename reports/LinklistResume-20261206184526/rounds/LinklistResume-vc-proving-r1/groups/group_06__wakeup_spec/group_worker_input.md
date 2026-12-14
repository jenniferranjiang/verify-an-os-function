# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `wakeup_spec`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_06__wakeup_spec/LinklistResume_proof_manual.v`.
- Editable proof spans: `proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_06__wakeup_spec/LinklistResume_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/LinklistResume_lib.v`
- Every new/adapted helper uses suffix `__wakeup_spec`. Preserve the seed.

### `proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic` — `LLM_pre_process`

Choose same sg and before, preserve supplied id <65536. Enter result wand; compare supplied and returned task by their get_task_with_idnode_success records and unique ID in selected bucket. Derive this via os_inv of returned branch: on error after=before; on success wakeup_task_ids makes the exact manager/bucket unchanged. The matching equal ID-node record yields equal embedded TaskDescriptor.id addresses, then address injectivity identifies the tasks. Original descriptor lookup is deterministic so status mismatch branch contradicts SUSPEND; success branch takes returned after and preserves its os_inv, KOK and actual step.

## Helpers

- `registered_id_task_unique__wakeup_spec` (local): Given os_inv with identical manager bucket data to before, both get_task_with_idnode_success records for the same id at before identify the same task. Use bucket ID NoDup and embedded field address injectivity; after invariant supplies NoDup and step preserves manager state, not task status.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_06__wakeup_spec/proof_reuse.md`.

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
      "LinklistResume-20261206184526",
      "--round",
      "LinklistResume-vc-proving-r1",
      "--group",
      "wakeup_spec"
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
      "LinklistResume-20261206184526",
      "--round",
      "LinklistResume-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "wakeup_spec"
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
      "LinklistResume-20261206184526",
      "--round",
      "LinklistResume-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "wakeup_spec"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/_coq_builds/LinklistResume-vc-proving-r1/group_06/src/.coq_debug/group_06_wakeup_spec.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_06__wakeup_spec/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_06__wakeup_spec/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
