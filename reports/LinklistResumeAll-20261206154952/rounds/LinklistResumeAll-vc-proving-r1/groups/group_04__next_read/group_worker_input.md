# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `next_read`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_04__next_read/LinklistResumeAll_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResumeAll_which_implies_wit_1`, `proof_of_LinklistResumeAll_which_implies_wit_2`, `proof_of_LinklistResumeAll_which_implies_wit_7`, `proof_of_LinklistResumeAll_which_implies_wit_8`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/LinklistResumeAll-vc-proving-r1/groups/group_04__next_read/LinklistResumeAll_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/LinklistResumeAll_lib.v`
- Every new/adapted helper uses suffix `__next_read`. Preserve the seed.

### `proof_of_LinklistResumeAll_which_implies_wit_1` — `LLM_pre_process`

Use list = selected head and exact pending witness. Split os_inv by queue kind and management list location; obtain NoDup addresses from exclusive object/list fields and registered suspended members from the typed waiting-list view plus task map. Open the selected sentinel DLL and choose its concrete next: head for nil, sched_link_of first otherwise. DLL ownership rules out next=head for a nonempty queue. Frame all complementary resources into mutex_resume_next_restore and preserve the pure owner/queue/world facts.
### `proof_of_LinklistResumeAll_which_implies_wit_2` — `LLM_pre_process`

Use list = selected head and exact pending witness. Split os_inv by queue kind and management list location; obtain NoDup addresses from exclusive object/list fields and registered suspended members from the typed waiting-list view plus task map. Open the selected sentinel DLL and choose its concrete next: head for nil, sched_link_of first otherwise. DLL ownership rules out next=head for a nonempty queue. Frame all complementary resources into mutex_resume_next_restore and preserve the pure owner/queue/world facts.
### `proof_of_LinklistResumeAll_which_implies_wit_7` — `LLM_pre_process`

Destruct resume_next_select. The empty case contradicts next <> list via the supplied head equality. In the nonempty case retain the exact target, rest and registered suspended descriptor; repackage the given link, alignment and lookup facts.
### `proof_of_LinklistResumeAll_which_implies_wit_8` — `LLM_pre_process`

Destruct resume_next_select. The empty case contradicts next <> list via the supplied head equality. In the nonempty case retain the exact target, rest and registered suspended descriptor; repackage the given link, alignment and lookup facts.

## Helpers

- `borrow_selected_next__next_read` (local): For a selected queue with explicit pending witness, expose one next slot and a wand to restore os_inv using the appropriate object collection and DLL split. Obtain queue address uniqueness and derive the registered/suspended head selector from the node and task resources before closing the wand.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_04__next_read/proof_reuse.md`.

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
      "next_read"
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
      "next_read"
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
      "next_read"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/_coq_builds/LinklistResumeAll-vc-proving-r1/group_04/src/.coq_debug/group_04_next_read.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_04__next_read/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-proving-r1/groups/group_04__next_read/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
