# Delay frame

Three assigned whole obligations close with Qed. The window witness applies `os_inv_delay_window` to the full entailment. The opening witnesses preserve the lock token while splitting the selected task delay pointer, tick invariant, and delay invariant. Their restoration handles failure in the unchanged state and success by updating the target descriptor and preserving the other invariant projections.

The two frame proofs adapt the historical unsplit entail witness 11. The generated branches now carry separate null and inactive premises. The successful suspension relation transfers the target to the semaphore wait list and removes it from the task-owned scheduler list. The task, assignment, service slot, scheduler list, IPC, and dataqueue frame obligations were rechecked against the current state model.

Controller group-development passed in 230.083 seconds after two failed migration checks. This elapsed time includes dependency work and waiting.
