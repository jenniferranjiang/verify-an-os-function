# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `manager_open`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_01__manager_open/MutexDelete220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexDelete_which_implies_wit_1`, `proof_of__MutexDelete_which_implies_wit_1_split_goal_1`, `proof_of__MutexDelete_which_implies_wit_1_split_goal_2`, `proof_of__MutexDelete_which_implies_wit_1_split_goal_3`, `proof_of__MutexDelete_which_implies_wit_1_split_goal_4`, `proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial`, `proof_of__MutexDelete_which_implies_wit_2`, `proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_01__manager_open/MutexDelete220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexDelete220_lib.v`
- Every new/adapted helper uses suffix `__manager_open`. Preserve the seed.

### `proof_of__MutexDelete_which_implies_wit_1` — `aggressive_pre_process`

- Split `proof_of__MutexDelete_which_implies_wit_1_split_goal_1`: Unfold mutex_manager and idmanager_query; membership of original's ID in mapped prefix ++ original :: suffix gives existsb true.

- Split `proof_of__MutexDelete_which_implies_wit_1_split_goal_2`: Project store_dll from os_inv/mutex_inv; induct over dllseg, duplicate mutex base in two payloads forces overlapping val UShort storage at same address, impossible.

- Split `proof_of__MutexDelete_which_implies_wit_1_split_goal_3`: Project store_idmanager and idbuckets_ok, then idlist_ok yields NoDup (map mutex_id held.os_mutexes).

- Split `proof_of__MutexDelete_which_implies_wit_1_split_goal_4`: Project mutex_context from mutex_inv or os_world_wf's global context.

- Split `proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial`: Unfold os_inv and mutex_inv, gather non-manager/list resources as mutex_create_frame and substitute global roots from mutex_context. Using decomposition, manager bucket id mod 16 contains the canonical mutex_idnode original (seq/Znth, filter membership, map); split with store_idbuckets_split and factor the node's ushort cell from bucket DLL. Leave sep-wand by wand adjunction that restores cell, reassembles DLL segment and bucket and reconstructs full manager. Lift typed field address to generated nested Mutex.id.id using eval_addr/addr_of_arrow_field and layout. Map append and rewrite PreH2 for management DLL.
### `proof_of__MutexDelete_which_implies_wit_2` — `aggressive_pre_process`

- Split `proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial`: Apply wand_elim2 to the returned UShort cell and manager wand.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_01__manager_open/proof_reuse.md`.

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
      "manager_open"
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
      "manager_open"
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
      "manager_open"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/_coq_builds/MutexDelete220-vc-proving-r1/group_01/src/.coq_debug/group_01_manager_open.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_01__manager_open/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_01__manager_open/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
