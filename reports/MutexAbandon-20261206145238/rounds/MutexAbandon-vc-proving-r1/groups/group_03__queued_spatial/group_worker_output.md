# MutexAbandon queued_spatial

The assigned obligations cover borrowing the pending DLL (9), reading the first waiter (10), returning the next slot (12), borrowing and updating holder/count/priority fields (13), and returning the updated four slots (15).

The pending queue proof selects the first address match and retains a wand to restore the same list. The concrete next slot provides a valid aligned address. The existing TaskDescriptor layout and injectivity of field addresses transport that alignment to the waiter base. The field update preserves mutex IDs and pending membership. The proof borrows task priority from the published task map and returns it unchanged while reconstructing the updated mutex payload and global invariant.

Proofs were derived from the current shared definitions and existing layout assumptions. No specification, executable C, seed declaration, canonical proof, or shared model was edited. New lemmas carry the group suffix. No proof was imported from another group.

## Checks and timing

Exact original-name group-check passed (exit 0 and JSON passed), covering all five parent VCs and four assigned spatial splits. Its recorded command elapsed time was 90.97 s.

The interval from the first recorded development call (2026-12-06T08:29:01.344994+00:00) through completion of the exact check (2026-12-06T09:10:51.206745+00:00) was 2509.86 s. The 49 development commands recorded 1373.92 s combined, including failed proof attempts, dependency handling and structure checks. Multiple development commands emitted shared Make lock waits, with no independent durations in the persisted logs. The interval excludes time spent on the initial analysis and includes tool calls. It cannot isolate reasoning/editing, local Rocq proof processing and shared-lock/Make wait exactly. No annotation/VC generation is included.
