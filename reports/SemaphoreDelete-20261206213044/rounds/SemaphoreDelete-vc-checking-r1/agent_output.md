# SemaphoreDelete VC analysis

## Outcome

All 23 top-level obligations have a viable complete proof route. No whole-VC blocker was found. The plan has six independent groups.

## Structural blocker scan

The no-split drain witnesses have the actual post-call state or unchanged locked state and the resources needed for their respective success paths. The no-removal retirement branches contain incompatible bitmap queries. The removal branches supply the actual bucket result, the matching detached object, the list split and the initial observation. Their existential can be chosen by unpublishing the matching object. The early returns have the original OutsideCritical resource and the old continuation. The found-object and manager-selection witnesses can instantiate their existentials through the store_idmanager_found bucket membership and the resume effect. Every split-backed witness supplies its specified object or restoring wand, except the pure alternative of checked entry, which is handled by the complete spatial arm.

## Annotation comparison review

The handoff lists no earlier failed-VC comparisons. The current which_implies_wit_1 establishes the approved no-reference condition at the actual running lock observation by using os_inv sg st_lock, the in-range guard, the rely fact and the original safeExec. The two drain paths carry that fact into the state held when the ID is removed. The successful retirement cases still contain the valid range and matching ID with semaphore_delete_unreferenced id drained, allowing the retirement helper to retain the queue references.

## Split-first decisions

The following lists all splits in manual order, with numbers abbreviated by their top-level witness.

| Witness | Split result |
| --- | --- |
| entail 2 | 1 provable |
| entail 3 | 1, 2, spatial provable |
| partial 11 pure | 1 provable |
| partial 18 pure | 1 provable |
| partial 19 pure | 1 provable |
| which implies 1 | 1 unprovable |
| which implies 2 | 1, spatial provable |
| which implies 4 | spatial provable |
| which implies 5 | 1, spatial provable |
| which implies 6 | spatial provable |
| which implies 7 | spatial provable |
| which implies 9 | 1, spatial provable |
| which implies 10 | spatial provable |

The split of which implies 1 has lost os_inv. For example, take a stable configuration whose semaphore idmax is not 128. This makes the required semaphore context, and thus every os_inv for that configuration, unsatisfiable. The checked condition then does not rule out a running state with a published queue referencing an in-range semaphore ID. Pick that state here and a continuation accepting every result. This satisfies the pure hypotheses and violates semaphore_delete_unreferenced. The whole goal has an arm with actual os_inv retained, and the case-library observation lemma proves that arm. Select LLM_pre_process for this parent and all ten parents without splits. Use aggressive_pre_process for the other twelve parents.

## Common proof patterns

A borrowed manager, pending DLL or ID field is either returned through its matching wand or repackaged with the retained frame. Repackaging keeps the state supplied by the callee. The global ID manager nonzero facts follow from the existing named-variable address axiom. The pending-head address is definitional. For a valid locked invocation, use the actual Crtos_RTrans observation and current_task_running to narrow the original checked safe execution. Choose the locked step using the existing abstract transition helper. An out-of-range call uses the return side of the initial IF and leaves the outside token indexed by the same state.

## VC deltas and grouping

- retirement_commit holds entail 5_1 through 5_4. The no-removal outcomes contradict the pre-removal bitmap result. The other two use the guarded datastructure reassembly helper and the same abstract operation, with either the scheduling or immediate-return continuation.
- lock_and_drain holds which implies 1 and entail 4_1/4_2 to connect guard extraction and transport. The wake branch uses the callee's transition and frames its state. The empty branch proves the empty pending map, returns the borrowed DLL and takes the lock state as drained.
- lookup_views combines which implies 2/3/8 with entail 3. They share opening, finding in, and reassembling the manager. Which implies 8 chooses the current member, decomposes the drained list and recovers the ID bitmap evidence. The lookup miss separately proves the unchanged guarantee and the return continuation.
- pending_and_id combines which implies 4/5/6/7 and partial 11, keeping the exact pending-chain and ID-cell borrow/return pairs together. The remaining split identifies the pending-head expression before the call.
- removal_views combines which implies 9/10 with partial 18/19. It exposes the outgoing manager DLL, verifies the named global pointer on both paths, and converts the retired semaphore to the raw object consumed by free.
- early_return combines entail 2 and return 2/3, resolving the literal null representation and both sides of the invalid-ID guard independently of the critical section.

## Risks or blockers

No new group-local lemma is required by the plan. Retirement is dispatched first because it must align the physical bucket update and reconstructed queue frame with the chosen abstract atomic step. For any generated disjunctive goal using the whole route, retain the spatial arm when the alternative projects away the resource needed for the observation.
