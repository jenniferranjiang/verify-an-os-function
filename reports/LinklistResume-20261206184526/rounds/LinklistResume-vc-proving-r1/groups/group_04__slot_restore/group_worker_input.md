# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `slot_restore`; difficulty hint: 2/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_04__slot_restore/LinklistResume_proof_manual.v`.
- Editable proof spans: `proof_of_LinklistResume_which_implies_wit_8`, `proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial`, `proof_of_LinklistResume_which_implies_wit_9`, `proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial`, `proof_of_LinklistResume_which_implies_wit_10`, `proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial`, `proof_of_LinklistResume_which_implies_wit_17`, `proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial`, `proof_of_LinklistResume_which_implies_wit_18`, `proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial`, `proof_of_LinklistResume_which_implies_wit_19`, `proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/LinklistResume-vc-proving-r1/groups/group_04__slot_restore/LinklistResume_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/LinklistResume_lib.v`
- Every new/adapted helper uses suffix `__slot_restore`. Preserve the seed.

### `proof_of_LinklistResume_which_implies_wit_8` — `aggressive_pre_process`

- Split `proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial`: Keep same state/field address/value; normalize spatial associativity if needed, then apply matching slot to restoration wand and frame the resulting os_inv.
### `proof_of_LinklistResume_which_implies_wit_9` — `aggressive_pre_process`

- Split `proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial`: Keep same state/field address/value; normalize spatial associativity if needed, then apply matching slot to restoration wand and frame the resulting os_inv.
### `proof_of_LinklistResume_which_implies_wit_10` — `aggressive_pre_process`

- Split `proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial`: Keep same state/field address/value; normalize spatial associativity if needed, then apply matching slot to restoration wand and frame the resulting os_inv.
### `proof_of_LinklistResume_which_implies_wit_17` — `aggressive_pre_process`

- Split `proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial`: Keep same state/field address/value; normalize spatial associativity if needed, then apply matching slot to restoration wand and frame the resulting os_inv.
### `proof_of_LinklistResume_which_implies_wit_18` — `aggressive_pre_process`

- Split `proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial`: Keep same state/field address/value; normalize spatial associativity if needed, then apply matching slot to restoration wand and frame the resulting os_inv.
### `proof_of_LinklistResume_which_implies_wit_19` — `aggressive_pre_process`

- Split `proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial`: Keep same state/field address/value; normalize spatial associativity if needed, then apply matching slot to restoration wand and frame the resulting os_inv.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_04__slot_restore/proof_reuse.md`.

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
      "slot_restore"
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
      "slot_restore"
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
      "slot_restore"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/LinklistResume-20261206184526/_coq_builds/LinklistResume-vc-proving-r1/group_04/src/.coq_debug/group_04_slot_restore.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_04__slot_restore/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-proving-r1/groups/group_04__slot_restore/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
