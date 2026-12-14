# Outcome

Completed structural scan and split-first review for all 24 top-level manual VCs and 12 splits. Seven independent groups are planned. The current generated goal, auto and manual files differ from the reviewed input only by the explicit case-library import. The goal-check and case library are identical. The current manual is the source for the plan names, statements and split order.

## Structural blocker scan

General and mutex returns retain the actual registered descriptor, selected nonempty list with head/tail split, the wakeup step, and before-state world facts. The semaphore return additionally retains its typed semaphore owner. Queue-head borrow has the before heap and selected nonempty queue to obtain the descriptor, head cell and restoring wand. Registered-ID borrow has the before heap, descriptor lookup and suspended status. Both address/value pairs agree directly on the slot-restoration antecedent and wand. No definite structural counterexample found.

## Annotation comparison review

No comparison entries are queued for this run. The explicit import now loads the standalone case library into the generated manual and goal; the library itself already imports the pending-list, semaphore, heap and notation definitions. No witness input or conclusion changed. This makes new group helper lemmas callable once proved.

## Proof-mode decisions

In declaration order: entail 1, 2, 3 and 4 have provable NULL_PTR constant splits. Null return 4 has a provable INVALID constant split. Which-implies 1 has a provable pure split by the semaphore alternative, projecting the data from the mapped scheduling nodes. Which-implies 8, 9, 10, 17, 18 and 19 have provable spatial splits: the concrete slot is exactly the antecedent of the returning wand. These 12 parents take aggressive_pre_process. The 12 parents with no split take LLM_pre_process and reason with their whole resources.

## Common proof patterns

- Borrow: identify the selected owner before opening its fields, split the precise cell and preserve the other frame under a wand. Use the matching original address and value to rejoin it.
- Wakeup effects: instantiate the return state with the actual successor. Deterministic removal at the selected head and NoDup ownership keep all unrelated queues unchanged. The actual wakeup transition supplies the ready, delay and task descriptor updates.
- Specialization: use the caller's before and stable-state witnesses. Frame pure ownership facts before the call and transform the concrete returned-state witness in the wand. For registered ID, the bucket lookup uniqueness identifies the two otherwise separately bound tasks; the mismatching status branch contradicts that same descriptor's SUSPEND fact.

## VC deltas and grouping

head_borrow covers the three repeated next-cell borrows; registered_id covers the three ID-slot borrows. wake_return holds the three target-specific return witnesses using the same wakeup step. head_specs keeps both specialized contracts together, with the mutex specialization reusing the generic effect and the semaphore specialization reducing the chosen physical owner. slot_restore groups the six direct spatial splits. constants groups the five scalar splits and the semaphore-to-generic pure projection. wakeup_spec is independent of the direct function return groups and owns the registered-ID postcondition refinement.

## Risks

The semaphore specialization requires physical queue head exclusivity from the before heap, including across distinct IPC owners; task-membership NoDup alone does not establish sentinel-address exclusivity. Keep that proof as a pure fact before constructing the return wand. The ID refinement uses the actual returned heap and preserved ID manager to justify ID uniqueness. These are proof obligations over existing ownership, not extra assumptions.
