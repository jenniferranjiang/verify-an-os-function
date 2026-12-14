# MutexCreate failure exits

Completed all five assigned top-level VCs and four assigned splits. The ID `-1` hypothesis contradicts the lower bound of `idmanager_min_free_id`. The three return VCs respectively reuse the lock-exit continuation, reject a zero pointer under the positive allocator result contract, and select the allocation-failure branch of the abstract create operation.

The locked failure preserves the state and yields `-NOMEMORY` via `task_atomic_cmd_intro` and `highstependret_derive`. The spatial proof reconstructs the unchanged mutex manager and global invariant and retains the full private block as `MutexRaw`. Direct rewrites by the official value-forgetting lemmas keep field weakening local and avoid entailment matching against every assertion in the global frame. No helpers or contract changes were needed.
