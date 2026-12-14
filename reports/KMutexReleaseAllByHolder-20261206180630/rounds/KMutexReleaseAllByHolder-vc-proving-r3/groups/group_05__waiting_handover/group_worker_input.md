# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `waiting_handover`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_05__waiting_handover/KMutexReleaseAllByHolder_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexReleaseAllByHolder_which_implies_wit_11`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_14`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_17`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): `proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1`, `proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2`.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_05__waiting_handover/KMutexReleaseAllByHolder_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/KMutexReleaseAllByHolder_lib.v`
- Every new/adapted helper uses suffix `__waiting_handover`. Preserve the seed.

### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_11` — `LLM_pre_process`

Nonempty mapped queue gives target::rest. Open selected pending DLL, borrow sentinel next, and compose complement with existing outer wand. Use physical aligned sched-link pointer and shared TaskDescriptor ABI offset/injectivity to infer target alignment; if ABI requires aligned base, reconstruct it by subtracting the multiple-of-four offset from stored aligned link and apply address injectivity.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_14` — `LLM_pre_process`

Focus zeroed payload via actual zero_state list equality. Nonempty target::rest and pending payload/task map expose task descriptor and its priority. Borrow task cur_prio and mutex holder/origin/count, obtaining byte range from store_uchar. Recombine under chosen=(old value,1,target,cur_prio), keeping ID, pending owner list and all other frame projections. Exhibit linklist_pending_nodes by chosen's membership with same head.
### `proof_of_KMutexReleaseAllByHolder_which_implies_wit_17` — `LLM_pre_process`

Use whole goal with os_inv. Project world well-formedness. Compare arbitrary observation at actual same sentinel: across IPC types distinct separated lists cannot own identical next slot, and within one kind management DLL separates distinct payloads. Conclude pending sequence equality; return complete os_inv unchanged.

## Helpers

- `release_waiter_head_aligned__waiting_handover` (local): Derive base alignment from stored aligned sched link and actual shared task layout; obtain registered descriptor via pending scheduling ownership. Borrow task cur_prio with original recovery.
- `release_pending_unique__waiting_handover` (local): Under os_inv, any two linklist_pending_nodes observations at one physical head are equal; distinct owners in separated IPC payloads conflict at head.next, and within one DLL repeated address is excluded by separation.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/KMutexReleaseAllByHolder-vc-proving-r2`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_05__waiting_handover/proof_reuse.md`.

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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r3",
      "--group",
      "waiting_handover"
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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r3",
      "--target-kind",
      "group-development",
      "--group",
      "waiting_handover"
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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-proving-r3",
      "--target-kind",
      "group-check",
      "--group",
      "waiting_handover"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexReleaseAllByHolder-20261206180630/_coq_builds/KMutexReleaseAllByHolder-vc-proving-r3/group_05/src/.coq_debug/group_05_waiting_handover.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_05__waiting_handover/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-proving-r3/groups/group_05__waiting_handover/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
