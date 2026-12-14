# Outcome
Structural scan and all split-first decisions completed. 24 top-level manual VCs and 12 splits are covered. The case library now loads the models needed for standalone helpers.

## Structural blocker scan
The no-split return VCs retain the actual selected target, registered descriptor, waiting = target :: rest, wakeup step, and before-state scheduling ownership. The three queue borrows have the complete before heap and nonempty selected list; the three ID borrows have the complete before heap, task lookup, and suspended fact. The two families of returns of borrowed slots use the same C address and value as their wands. Function-spec refinements can instantiate the same global state(s) and keep the necessary pure facts while constructing the return wand. No definite countermodel was found.

## Annotation comparison review
The four compared current VCs have complete theorem inputs once the independent case library imports LinklistResume, KSemaphoreAbandon, and the existing heap/field/notation modules. Statements, witnesses and premises are unchanged. For queue-head borrow the provenance is the nonempty linklist_pending_nodes and os_inv; for registered-ID borrow it is the descriptor lookup and os_inv; for generic return it is the old os_world_wf, queue membership and ktask_wakeup_step; for the semaphore specialization it is the caller's semaphore owner fact and before heap with separately owned physical queue slots. Each remains an actual proof obligation.

## Proof-mode decisions
In declaration order, entail 1 general, 2 null, 3 mutex, 4 semaphore have their single pure split provable by NULL_PTR=0. Return 4 null's pure split is the INVALID constant. Which-implies 1's pure split is provable by injectivity of sched_link_node mapping at getData and expansion of the semaphore alternative. Which-implies 8/9/10 and 17/18/19 each have exactly one provable spatial split by elimination of the matching wand. The twelve listed splits are all provable under their own premises. Their parents use aggressive_pre_process. The twelve parents without splits use LLM_pre_process as whole obligations.

## Common proof patterns
- Field borrow / restoration: extract a target field and a restoration wand, preserve all untouched frames, and return the unchanged scalar using wand elimination. A nested list borrow must traverse ownership using the pure member record, rather than generating another slot from that record.
- Wake transitions: a Forall2 update gives a matched successor object with same address and unchanged ID/value. NoDup of os_sched_owners separates the one task owner; removing an absent task is identity, and remove_found_deterministic on the chosen owner reduces a nonempty list to its known tail.
- Specialization: choose the caller's state, witness same stable parameters, keep pure facts obtained before the call in a wand, then consume the actual return branch. Negative task-status branch requires ID uniqueness, not a returned-code arithmetic argument.

## VC deltas and grouping
head_borrow groups which 2/3/4, structurally the same existential and slot. registered_id groups which 11/12/13 with one bucket-address proof. wake_return covers three ret refinements under common actual task step. head_specs covers both LinklistResume specialized contracts; semaphore is the substantive projection, mutex is the identity specialization. The first four groups cover all compared targets. slot_restore combines six inexpensive wand splits; constants combines six inexpensive pure splits. wakeup_spec is independent and uses a separate ID uniqueness argument.

## Risks
The return and semaphore specialization proofs are highest risk. The old pure ownership condition distinguishes a task's queue membership, while physical equality of two different objects' sentinel addresses must be excluded by ownership of the actual sentinel slots. For the semaphore specialization retain a pure proof of the unique physical owner while the before heap is present. For the ID specialization the task-ID manager is present in either returned heap, and the success step preserves its abstract buckets; use the actual branch's heap for bucket uniqueness. None of these arguments adds a model assumption.
