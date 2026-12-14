# VC checking: KMutexReleaseAllByHolder

## Outcome

Blocked by missing local stack permissions in the two whole goals for the common assertion after the wake/empty branch.

## Structural Blocker Scan

Inspected the canonical manual's 34 parent obligations and 22 splits, prioritizing whole goals and the resource boundary between the two loop branches and their common continuation. Both alternatives of each of the following whole goals lack a necessary local resource.

- `entail_wit_5_1_live`, nonempty pending branch. Alternative 1 supplies `os_inv sg after ** store_ptr (&"mutex") original.mutex_addr` and demands both a mutex slot and an unknown waiter slot alongside the new global invariant. Alternative 2 supplies only `os_inv sg after` and still demands `store_ptr (&"waiter") x`.
- `entail_wit_5_2_live`, empty pending branch. Both alternatives supply only `os_inv sg empty_state`. Alternative 1 demands the global invariant and the unknown mutex slot. Alternative 2 again explicitly demands an allocated mutex slot with existential contents.

For the empty branch, set `prefix = []`, take a registered mutex with empty pending list and the nonzero holder `task` in `before`, and take `released = replace_mutexes [] before` and `current = before`. The empty ready relation and unchanged task map/queues support the prefix premises. Take `empty_state` as this state's prescribed clearing of the mutex fields (e.g. old value 0, new value 1, count 0, null holder, priority 255). The premise heap can consist of exactly the legitimate global kernel resources with the mutex stack cell fresh and unallocated. Any witness for the conclusion still needs that stack cell, so neither universal alternative can hold. In the nonempty branch, take a legal single-waiter handover and wakeup, with global resources for `after` and, in alternative 1, the explicit mutex local slot only. The fresh waiter slot is absent in both premise heaps, but mandatory for both conclusions. Its existential contents do not make allocation optional.

`os_inv` owns the global resource frames (task, tick, delays, assign, recycler, ISR, exstatus, IPC tables). It does not own either C local slot. The current common Assert at C:267 includes `has_permission(&mutex) * has_permission(&waiter)`. Those stack facts must be carried explicitly on each incoming edge or left as an external frame by removing/repositioning the permissions in that assertion. If removing them, check the edges and loop backedge again to ensure the actual C locals retain their generated stack ownership where needed. The prefix-effect relation alone cannot supply either slot.

## Annotation Comparison Review

No comparisons were supplied. The two current VCs independently expose the mismatch above.

## Proof-Mode Decisions, Common Proof Patterns, VC Deltas, Grouping Decisions

Stopped before split-first analysis and grouping after the structural counterexamples. No proof or canonical file was modified. No Coq debug invocation was needed.
