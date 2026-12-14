Both batch-entry witnesses pass the exact group wrapper under the canonical LinklistResumeAll name. The proof recovers the selected published queue from the precondition's checked observation and derives the progress condition from the initial invariant.

The group library proves the batch summary for all three queue classes. The task map and ready insertion are composed along the sequence with a normalized descriptor invariant. The delay proof converts single-node removals to a filtered active list and records transfers to the inactive map. Spatial ownership yields uniqueness of active links and separation from the inactive map. Global owner and management-list uniqueness justify filtering the original waiter list out of the selected object while preserving the other queues. The proof uses the current wakeup update, including the two cleared pending fields.

Timing from controller logs:
- Development commands recorded 475.80 s in total, including failed attempts and Make lock overhead. At least one command explicitly waited for the shared Make lock. The logs do not separately time that wait.
- Last exact group-check took 47.03 s from invocation to exit, passed, and reused 57 base Rocq artifacts.
- The window from first development invocation to exact completion was 1020.62 s. It includes all work and waits in that interval, with no independent split for reasoning and script editing. It omits work before the first invocation.
