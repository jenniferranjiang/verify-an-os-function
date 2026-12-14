# Group worker handoff

Read `/home/xinra/QualifiedCProgramming/.agents/skills/group-worker-proving/SKILL.md` and its required workflow documents completely. Use this assignment without relying on a parent transcript or current sibling output.

- Group: `resume_then_lock`; difficulty hint: 4/5.
- Copied manual: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_02__resume_then_lock/MutexDelete220_proof_manual.v`.
- Editable proof spans: `proof_of__MutexDelete_entail_wit_3_nonnull_oc`, `proof_of__MutexDelete_entail_wit_4_nonnull_oc`, `proof_of__MutexDelete_entail_wit_5_nonnull_oc`, `proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc`.
- Protected LLM split blocks (keep generated Proof/Abort tokens): none.
- Statements, declaration order, prelude and all unassigned proof tokens remain fixed. Formatting is ignored.
- Group library: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/MutexDelete220-vc-proving-r1/groups/group_02__resume_then_lock/MutexDelete220_lib.v`
- Read-only canonical library: `/home/xinra/crtos-verify/VC/mutex/MutexDelete220_lib.v`
- Every new/adapted helper uses suffix `__resume_then_lock`. Preserve the seed.

### `proof_of__MutexDelete_entail_wit_3_nonnull_oc` — `LLM_pre_process`

Choose full entailment. Unfold abs_mutex_delete and fold mutex_delete_after_resume. Use safeExec_bind, choosing Y as continuation WLP for the residual program. SafeExec of ret at any LastSeen(seen) yields residual safeExec with that same state-set witness. Cancel OutsideCritical.
### `proof_of__MutexDelete_entail_wit_4_nonnull_oc` — `LLM_pre_process`

Choose full entailment, take seen := after; specialize continuation implication at after and retval using PreH2, cancel OutsideCritical.
### `proof_of__MutexDelete_entail_wit_5_nonnull_oc` — `LLM_pre_process`

Choose full entailment, held := current. Unfold safeExec/first assertS in mutex_delete_after_resume; absence of assertS error yields entry condition at LastSeen seen's witness states. Crtos_RTrans seen current and current_task_running current discharge observation hypotheses. Apply entry entailment to os_inv and frame os_inv unchanged. Extract original by lookup and induct on os_mutexes to obtain prefix ++ original :: suffix and original.addr=mutex. Cancel InsideCritical.
### `proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc` — `LLM_pre_process`

Instantiate sg_2/before_2/X_2 by sg/before/X and queue by ResumeMutex p. The head and abstract program are definitionally equal after unfolding selection. Cancel identical OS token/preconditions and introduce universal retval wand, whose two postconditions coincide.

## Helpers

- None planned.

## Historical references

- Previous proving round: `none`.
- Annotation history: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/annotation_history`; earlier canonical proofs may be in an attempt's `before` directory.
- Optional human reuse note: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_02__resume_then_lock/proof_reuse.md`.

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
      "resume_then_lock"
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
      "resume_then_lock"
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
      "resume_then_lock"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
}
```

Debug script: `/home/xinra/crtos-verify/verification_runs/MutexDelete220-20261206134357/_coq_builds/MutexDelete220-vc-proving-r1/group_02/src/.coq_debug/group_02_resume_then_lock.v`. Continue each live tool session until its actual exit. Successful checks require both exit zero and JSON status passed.

## Delivery

- Notes: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_02__resume_then_lock/group_worker_output.md`; annotation-gap requires a nonempty explanation.
- Terminal report: `/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-proving-r1/groups/group_02__resume_then_lock/group_worker_report.json`.

Use the skill's exact completed/blocked report contract. Stop writing before main finalizes. The group directory contains only its copied manual and, when provided, group library. Finalization validates the current files.
