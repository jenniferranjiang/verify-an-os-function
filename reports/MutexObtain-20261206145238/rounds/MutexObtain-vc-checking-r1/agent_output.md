## Outcome

Annotation gap at `_MutexObtain_entail_wit_10_nonnull_oc`, the acquisition branch after `val--`, just before closing the field bundle back into `os_inv`.

## Structural blocker scan

The concrete UShort cell in both alternatives owns `unsigned_last_nbits (original.mutex_value - 1) 16`. The restoration wand requires the unwrapped `original.mutex_value - 1`. The only range fact is `0 < original.mutex_value`. The pre-decrement cell carrying the missing upper bound is gone. Neither the pure mutex lookup nor task lookup constrains the old UShort value, and the entry `assertS` only checks object/task availability and the conditions for suspension.

For a countermodel of the generated entailment, take the old logical value to be 65537. The post-decrement cell stores 0, while `valid_store_ushort` makes the wand's requirement to store 65536 unsatisfiable. Hence the wand is vacuous and may own no global invariant resources. Give the antecedent the explicit cells at disjoint aligned addresses and the `InsideCritical` phase token, without the heap needed by `os_inv`. Both consequent alternatives demand `os_inv` for some state. The pure safe-execution premise does not force the missing heap. For instance, in a symbol-address interpretation with a nonzero unaligned `heartbeat_ticks` address, `os_global_context` still binds the symbol but `tick_inv` prevents `os_inv` in every state. The entry `assertS` is then vacuously satisfied, and for `msec = wait_time = 0` the abstract command can only return, with no error and `X := fun _ _ => True`. Bind the logical mutex lookup to the chosen record and the task lookup to a running descriptor to fulfill the remaining premises. The phase token alone does not own tick memory or require tick alignment.

The annotation comparison list is empty. The structural blocker precedes split-first mode selection, so no partial proof plan is supplied.

## Repair boundary

Preserve `original.mutex_value <= 65535` from the readable original UShort cell, e.g. as an explicit pure consequence of the positive-acquisition field borrow, with `valid_store_ushort` as its proof route. Retain that fact through the write sequence to the closing assertion. Positivity and the retained upper bound then give `0 <= original.mutex_value - 1 < 2^16`, allowing the concrete unsigned value to match the existing wand. No abstract spec or source statement change is needed.
