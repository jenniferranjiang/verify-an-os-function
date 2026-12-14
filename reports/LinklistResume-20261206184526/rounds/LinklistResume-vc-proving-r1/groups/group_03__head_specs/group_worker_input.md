# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `head_specs`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_03__head_specs/LinklistResume_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResume_general_ic_entail_semaphore_head_ic`, `proof_of_LinklistResume_general_ic_entail_mutex_head_ic`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_03__head_specs/LinklistResume_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/LinklistResume_lib.v`
- Every new/adapted helper uses suffix `__head_specs`. Preserve the seed.

### `proof_of_LinklistResume_general_ic_entail_semaphore_head_ic` — `LLM_pre_process`

Choose sg, before, waiting. Map-inject the old semaphore association to its raw task sequence to establish the generic precondition. Before passing os_inv retain pure uniqueness of the physical queue owner at semaphore_pending_head sem and old os_world_wf. Derive ownership exclusivity by cutting relevant members of separately held IPC sentinel DLLs and excluding duplicate stores to the same node_next cell; this also excludes duplicate semaphore objects at sem. For result wand pick returned after unchanged. Unfold generic effect and use unique owner to recover the original semaphore and selected head. Use old NoDup scheduling owners, matching Forall2 and actual step to get exact semaphore_remove mapping and unchanged non-owner components; build semaphore_resume_head_effect, return KOK and preserve os_inv after.
### `proof_of_LinklistResume_general_ic_entail_mutex_head_ic` — `LLM_pre_process`

Instantiate sg_2,before_2,waiting_2 by sg,before,waiting, maintain all pure given facts across own heap; use an empty frame to introduce the result wand, pick same returned after, cancel identical generic effect and os_inv.

## Helpers

- `semaphore_owner_unique__head_specs` (local): Given semaphore member at sem and os_inv before, extract the pure property that any same physical head in linklist_pending_nodes comes from this semaphore and has its exact pending list. Compare concrete head-next slots within separate module DLL resources, and for another member of the same module extract both slots via distinct list positions before deriving separation contradiction.
- `generic_semaphore_effect__head_specs` (local): Given old unique semaphore head owner and old NoDup scheduling owners plus linklist_resume_head_effect, obtain semaphore_resume_head_effect. Use uniqueness for source and semaphore_set_pending targeted mapping; Forall2 and NoDup make nonowner removals identity and selected removal the tail.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_03__head_specs/proof_reuse.md`.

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
      "head_specs"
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
      "head_specs"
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
      "head_specs"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/_coq_builds/LinklistResume-vc-proving-r1/group_03/src/.coq_debug/group_03_head_specs.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_03__head_specs/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_03__head_specs/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
