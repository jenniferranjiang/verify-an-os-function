# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `manager_success`; difficulty hint: 3/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_02__manager_success/SemaphoreCreate_proof_manual.v`.
- Editable proof spans: `proof_of__SemaphoreCreate_entail_wit_3`, `proof_of__SemaphoreCreate_entail_wit_3_split_goal_1`, `proof_of__SemaphoreCreate_entail_wit_3_split_goal_2`, `proof_of__SemaphoreCreate_entail_wit_3_split_goal_3`, `proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial`, `proof_of__SemaphoreCreate_entail_wit_5_2`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r2/groups/group_02__manager_success/SemaphoreCreate_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/semaphore/SemaphoreCreate_lib.v`
- Every new/adapted helper uses suffix `__manager_success`. Preserve the seed.

### `proof_of__SemaphoreCreate_entail_wit_3` — `aggressive_pre_process`

- Split `proof_of__SemaphoreCreate_entail_wit_3_split_goal_1`: Unfold os_inv and semaphore_inv and unpack the store_dll sentinel into dllseg. Expose the private zero value field from SemaphoreZero; apply dllseg_fresh_value__open_id to the list segment and field using heap disjointness.

- Split `proof_of__SemaphoreCreate_entail_wit_3_split_goal_2`: Unfold os_inv and semaphore_inv; extract the pure semaphore_context from the current invariant and forget the spatial frame.

- Split `proof_of__SemaphoreCreate_entail_wit_3_split_goal_3`: Unfold os_inv and extract the pure os_world_wf of the locked state; the private object and lock token are framed.

- Split `proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial`: Unfold os_inv and semaphore_inv to expose the original global frame and manager/list. Unfold SemaphoreZero and convert its zero ID fields to store_idnode_insert_ready, keeping the initialized value, two zero nodes and padding. Cancel the lock token and unchanged frame.
### `proof_of__SemaphoreCreate_entail_wit_5_2` — `LLM_pre_process`

Select the IdInsert-success alternative, excluding the failure shape via its negative error return. Preserve the returned manager and all global frames. Derive retval < 128 from idmanager_min_free_id and the configured bounds in semaphore_context. Apply pend_zero_ready__list_prepare and use its stored pointer values for the existential or weaken fields to undefined as required.

## Helpers

- None planned.

## Historical references

- Previous proving round: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/SemaphoreCreate-vc-proving-r1`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_02__manager_success/proof_reuse.md`.

Search relevant historical blocks when useful. The controller does not search, copy, or rename historical proofs. Decide whether to adapt them and recheck against current inputs.

## Commands

Use these exact argv/cwd objects. Shell-only tools may quote each argument for the actual shell; PowerShell uses `&` with single-quoted arguments and doubled embedded apostrophes. Follow the skill for proof modes, safety, and checks.

```json
{
  "debug": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-debug",
      "--run",
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--group",
      "manager_success"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "development": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--target-kind",
      "group-development",
      "--group",
      "manager_success"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  "check": {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-proving-r2",
      "--target-kind",
      "group-check",
      "--group",
      "manager_success"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/SemaphoreCreate-20261206213044/_coq_builds/SemaphoreCreate-vc-proving-r2/group_02/src/.coq_debug/group_02_manager_success.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_02__manager_success/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r2/groups/group_02__manager_success/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
