# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `wake_return`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_02__wake_return/LinklistResume_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResume_return_wit_1_general_ic`, `proof_of_LinklistResume_return_wit_2_mutex_head_ic`, `proof_of_LinklistResume_return_wit_3_semaphore_head_ic`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_02__wake_return/LinklistResume_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/LinklistResume_lib.v`
- Every new/adapted helper uses suffix `__wake_return`. Preserve the seed.

### `proof_of_LinklistResume_return_wit_1_general_ic` — `LLM_pre_process`

Use spatial alternative, choose actual after from os_inv. Equality KOK=0 reduces. Rewrite waiting = target::rest and use actual descriptor lookup, SUSPEND and ktask_wakeup_step. Split the queue-owner disjunction in linklist_pending_nodes before, Forall2 map the chosen old member to its new one, preserving address/ID and selecting its tail via remove_found_deterministic and local NoDup from old os_world_wf. Supply the same target/rest/desc and combine before and after memberships for linklist_resume_head_effect.
### `proof_of_LinklistResume_return_wit_2_mutex_head_ic` — `LLM_pre_process`

Use spatial alternative, choose actual after from os_inv. Equality KOK=0 reduces. Rewrite waiting = target::rest and use actual descriptor lookup, SUSPEND and ktask_wakeup_step. Split the queue-owner disjunction in linklist_pending_nodes before, Forall2 map the chosen old member to its new one, preserving address/ID and selecting its tail via remove_found_deterministic and local NoDup from old os_world_wf. Supply the same target/rest/desc and combine before and after memberships for linklist_resume_head_effect. This goal has identical generic effect; mutex_pending_head equality merely selects the printed head.
### `proof_of_LinklistResume_return_wit_3_semaphore_head_ic` — `LLM_pre_process`

Use spatial alternative and choose actual after framing os_inv. From PreH19 and injectivity of map sched_link_node get old semaphore member at sem with target::rest. Preserve the step projections for frame; NoDup old os_sched_owners restricts task membership to this queue, so owned/event/mutex remove relations become identities. Induct over semaphore Forall2 to replace the one selected waiting list by its tail and preserve all others. Exclude another object at the same sem address via physical sentinel/DLL exclusivity (after invariant plus address preservation is sufficient), or use address uniqueness from module manager if available, to identify semaphore_set_pending sem rest. Construct wakeup_semaphore_head, then semaphore_resume_head_effect.

## Helpers

- `step_selected_tail__wake_return` (local): Prove Forall2 preserves selected address and removes precisely its head when NoDup entire waiting owners supplies singleton ownership. Handle semaphore/mutex/event by component projections.
- `step_semaphore_head__wake_return` (local): Given a semaphore member with selected target head, old scheduling NoDup, actual wakeup step and relevant address uniqueness from after os_inv, derive exact wakeup_semaphore_head on that member. Reuse frame projections of step; Forall2 absence implies component identity, selected list shrinks to rest and same-address updates occur exactly once.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_02__wake_return/proof_reuse.md`.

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
      "wake_return"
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
      "wake_return"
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
      "wake_return"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/_coq_builds/LinklistResume-vc-proving-r1/group_02/src/.coq_debug/group_02_wake_return.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_02__wake_return/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_02__wake_return/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
