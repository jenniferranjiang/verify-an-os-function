# Annotation delivery

Signature: `_MutexCreate(void) : int32`.
Preconditions: the frozen `safeExec(LastSeen(before), abs_mutex_create(sg), X)` continuation and `OutsideCritical(sg, before)`.
Output: either `-NOMEMORY` or an ID in `[0,128)`, with the abstract return continuation and `OutsideCritical` restored. `abs_mutex_create` separately covers unlocked allocation failure and the locked operation; successful creation publishes a fresh, aligned, initial mutex at the minimum free ID. ID failure does not claim capacity exhaustion.

Reviewed existing annotations; no C, frozen function contract, shared declaration or case-lib changes were necessary. Existing body annotations use the explicitly authorized `where`, `by local`, and `which implies` forms. There are no lexical loops and no new predicates. Shared `MutexZero`, `MutexPadding`, `mutex_create_frame`, `mutex_publish`, and `abs_mutex_create` are reused directly. The active case lib remains the minimal seed; stale `MutexCreate_lib.v` was neither used nor edited.

Resource review: allocation yields 36 raw bytes in the configured ILP32 layout; memset yields zero bytes; the byte bridge exposes the fresh mutex payload. The failure path restores the OS invariant and transfers `MutexRaw` to free; the successful path transfers the initialized object to the manager/global list and restores the full OS invariant. Null allocation returns without locking. Existing lock contracts supply the running-task observation. The three paths remain represented in current generated VCs; bridge and refinement obligations are left to proving.

Validation: controller `formal-case-lib-design`, `symexec`, and `formal-case-lib` all returned exit code 0 and JSON status `passed`, in that order. The provided argv/cwd were preserved and prefixed with `tools/rocq/launch-mcp run`. Symexec published all four canonical generated files. No generated files were manually edited. The generated manual currently has 13 parent admitted proof obligations plus split-goal Abort scaffolds; these are unproved generated placeholders, not accepted proofs or new trusted assumptions.

Trust/proof scope: allocator and critical protocol contracts are used under `.agents/trustbase.md`; memset, ID insertion, and list helpers are reused contracts whose body status must be tracked by main. This annotation delivery proves none of those bodies and is not a final-check. Existing layout assumptions and whitelist 001 remain unchanged. No infrastructure failure occurred in these three checks. Approximately 4 minutes elapsed during this annotation review, including reading and checks; controller-reported check runtime was under 3 seconds in total.

First attempt: no historical failed VC comparison applies. Parent may now finalize this annotation delivery and route the pending VCs to proving.
