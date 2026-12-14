# Annotation attempt 2

Reviewed the supplied VC-checking report and historical manual/goal at annotation-attempt1/after. The reported gap is valid: a holder cell storing waiter does not equate the independent task pointer used for cur_prio.

Changed one body-annotation antecedent, immediately after recursive_cnt++: it now includes task == waiter. This fact comes from the earlier CONTAINER_OF_TASK_SCHED return and is preserved by intervening field assignments. No C statements, function specs, shared declarations, or case-lib definitions changed.

Compared historical and regenerated which_implies_wit_15, including both alternatives and spatial/pure splits. The current witness has no independent task binder: every cur_prio field and corresponding wand uses waiter. The unsupported task = waiter pure conclusion is discharged by substitution, while the same full os_inv restoration obligation remains. The old split_goal_1 disappears for this concrete reason; the spatial split remains. The current manual was read and remains generated and untouched. LinklistResume still receives the same transferred state, pending list, and holder.

Design case-lib check and canonical symexec passed. Post case-lib check passed. The supplied annotation gap is resolved; this delivery does not claim the remaining manual VCs have been proved.
