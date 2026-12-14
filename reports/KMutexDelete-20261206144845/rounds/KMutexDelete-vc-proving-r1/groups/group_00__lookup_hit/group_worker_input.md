# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `lookup_hit`; difficulty hint: 5/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/KMutexDelete-vc-proving-r1/groups/group_00__lookup_hit/KMutexDelete_proof_manual.v`.
- Editable proof spans: `proof_of_KMutexDelete_entail_wit_3`, `proof_of_KMutexDelete_entail_wit_4`, `proof_of_KMutexDelete_entail_wit_4_split_goal_1`, `proof_of_KMutexDelete_entail_wit_4_split_goal_2`, `proof_of_KMutexDelete_entail_wit_4_split_goal_3`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
No case library exists: do not create helpers, imports, or a library.

### `proof_of_KMutexDelete_entail_wit_3` — `LLM_pre_process`

Select the full resource alternative. From store_idmanager_found extract bucket equality to its Znth and the concrete (query ID,retval) node in the bucket. idbuckets_ok gives positive hoffset and exact bucket count, so the modulo index is in bounds, and Znth_In implies membership in idbuckets. Unfold mutex_manager; invert In over map (seq 0 16), then over the mapped filtered mutexes, obtaining an m in os_mutexes with the same canonical mutex_idnode. Preserve the whole found resource while extracting its pure facts, then apply store_idmanager_found_store_idmanager and the manager wand, framing InsideCritical. From rebuilt os_inv extract the original manager's NoDup (map mutex_id ...) through mutex_inv, store_idmanager, idbuckets_ok, idlist_ok. By local list induction, NoDup and membership with matching ID give mutex_delete_find_id query = Some m (an earlier equal id would contradict NoDup). Also extract alignment for this m by a local induction on the DLL mapped over os_mutexes: unfold store_dll then dllseg only one layer, obtain the p-alignment fact from store_mutex in the head case or recurse on the tail, framing resources. The mutex ABI gives offset zero for m's id field, so equality of IdNodeAbs addresses yields retval = mutex_addr m. Instantiate found=m and cancel the reassembled os_inv and InsideCritical. Keep the two inductions as local assertions in this proof because the case lib is absent.
### `proof_of_KMutexDelete_entail_wit_4` — `aggressive_pre_process`

- Split `proof_of_KMutexDelete_entail_wit_4_split_goal_1`: Use identity guarantee at current (unfold Crtos_GTrans or known reflexivity).

- Split `proof_of_KMutexDelete_entail_wit_4_split_goal_2`: Unfold abs_kmutex_delete; take the not-negative IF branch by id >= 0. Use safeExec_bind_reta_target on task_atomic_cmd abs_mutex_lookup_locked at observation current, using Crtos_RTrans before current as LastSeen membership and current_task_running current. Use task_atomic_cmd_intro with pre=post=current and the lookup normal witness; highstependret_derive transfers its result to the continuation at LastSeen current. Instantiate Some (mutex_addr found), using the supplied find=Some found; change mutex_delete_query_id to unsigned_last_nbits id 16. Rewrite the field address to idnode via PreH1 then use PreH6. The hit continuation is abs_mutex_delete sg idnode.

- Split `proof_of_KMutexDelete_entail_wit_4_split_goal_3`: Rewrite the field address by PreH1 and unfold NULL_PTR=0, contradicting PreH4 if the address is zero.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_00__lookup_hit/proof_reuse.md`.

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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
      "--group",
      "lookup_hit"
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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
      "--target-kind",
      "group-development",
      "--group",
      "lookup_hit"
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
      "KMutexDelete-20261206144845",
      "--round",
      "KMutexDelete-vc-proving-r1",
      "--target-kind",
      "group-check",
      "--group",
      "lookup_hit"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/KMutexDelete-20261206144845/_coq_builds/KMutexDelete-vc-proving-r1/group_00/src/.coq_debug/group_00_lookup_hit.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_00__lookup_hit/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/KMutexDelete-20261206144845/rounds/KMutexDelete-vc-proving-r1/groups/group_00__lookup_hit/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
