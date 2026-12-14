# Allocation

The current plan for `proof_of__SemaphoreCreate_entail_wit_1` is blocked by both pure split goals. They originate in the `by local` unsigned argument range assertion at `annotated_C/src/kernel/semaphore/_SemaphoreCreateOC.c:211`. The original VC retains the `UShort` cell `&("val") # UShort |-> val`. The strategy-generated splits discard that cell and retain only `safeExec (LastSeen before) (abs_semaphore_create sg val) X`.

Take `X := fun _ _ => True`. The `LastSeen` witness is `Crtos_RTrans before`. The malloc-failure return and the atomic command both have an empty error relation, and every normal result satisfies this continuation. This premise holds for `val = 65536` in split 1 and for `val = -1` in split 2, falsifying the respective bounds.

Replan `proof_of__SemaphoreCreate_entail_wit_1` as a whole proof using `LLM_pre_process` and leave its generated split proof spans aborted. The historical whole proof applies `store_ushort_range` to the original spatial resource, frames `OutsideCritical`, and closes the bounds from the resulting pure fact. The argument types, public contract, and source annotation already supply the needed resources.

The other allocation VC, `proof_of__SemaphoreCreate_entail_wit_2`, has a checked proof in this group copy. All four split proofs and the top-level dispatcher compiled in QCP `group-development` (50.418 seconds). Its proof reuses the historical structure and projects the current `valid_malloc_addr` record for address positivity, size bounds, and alignment. The blocked witness remained suspended in this development check.
