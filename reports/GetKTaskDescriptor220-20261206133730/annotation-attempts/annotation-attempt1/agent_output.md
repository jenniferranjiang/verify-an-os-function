# GetKTaskDescriptor annotation delivery

Signature: GetKTaskDescriptor(void) returns a task descriptor pointer.
Preconditions: approved generic outside-critical ownership and safeExec for abs_get_ktask_descriptor.
Output: returns the locked observation of assignRunningTask, including NULL, with unchanged observed abstract state and outside-critical ownership. It gives no post-unlock lifetime guarantee for the returned pointer.

Kept target and Lock/UnLock specs and C executable body unchanged. Added existing projection/record and wand declarations used only by annotations. The first canonical symexec failed at reading Assign.os_running_task because os_inv was opaque. Added an Assert/Given to name the locked state and saved lock, then which-implies annotations to borrow the existing pointer cell with a restoring wand and return it before unlocking. Subsequent parser errors for the unbound existential and undeclared wand were repaired together with this scope/resource setup. No new predicates or case-lib lemmas were necessary; the active case lib remains its import seed.

All required commands passed: formal-case-lib-design, canonical symexec (generated files published), and formal-case-lib. Inspected the generated manual/goal: remaining obligations are the two return refinements, two reflexive guarantee facts, borrow and restore entailments. Both NULL and non-NULL paths retain their branch observations and initial safeExec/RTrans facts. No manual proof edits were made. These remaining witnesses are for the proving owner, not claims of completed body verification.

The getter only accesses the pointer cell; it neither dereferences nor acquires ownership of the returned task. Critical primitives remain existing dependency contracts. Existing global protocol limitations remain as documented in the Stage 2 handoff.
