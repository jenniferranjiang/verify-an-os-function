# Reuse

- `_SemaphoreDelete_entail_wit_4_2` adapts the annotation-before proof of `_SemaphoreDelete_entail_wit_3_2`. It uses the same pending DLL restoration wand and the same empty-list abstract state. The current invariant resource includes `dataqueue_inv`, and the current witness carries the checked condition.
- `_SemaphoreDelete_entail_wit_4_1` reuses the old proof's nonempty-list reasoning. The shared lemma `semaphore_resume_all_preserves_unreferenced` now supplies the checked condition at the drained state.
- `_SemaphoreDelete_which_implies_wit_1` comes from the approved new checked entry. The whole entailment supplies actual `os_inv` at the lock observation, which is needed by `delete_unreferenced_at_lock`.
