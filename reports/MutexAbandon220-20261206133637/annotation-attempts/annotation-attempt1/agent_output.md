# _MutexAbandon annotation attempt 1

Signature: int32 _MutexAbandon(struct Mutex *mutex).
Preconditions: frozen null/nonnull contracts; nonnull requires the approved safeExec abstract release and OutsideCritical resource.
Output: preserve the abstract continuation and return OutsideCritical. NULL returns -INVALID without touching memory. Nonholder writes -KERROR to cached task exstatus; release preserves uint8 count and uint16 value wrapping and schedules only for waiter handoff. Frozen definitions in lib/mutex/KMutexAbandon.v are unchanged.

No lexical loops. Existing shared predicates own all fields: mutex payload via os_inv/mutex_inv and cached/waiting task descriptor via task_inv. Body annotations expose cells with separating implications and restore the complete invariant before reused LinklistResume/Unlock calls. No new spatial predicate. Case-lib adds only the getter continuation and scalar state-update encoding used at concrete writes.

Initial design check passed. First canonical symexec failed at GetKTaskDescriptor: continuation X could not be inferred from callee Require (line 100). Classified call instantiation; explicit existential continuation bridge and call where added. Shared problem statement explicitly authorizes these OS-specific annotation constructs despite generic skill defaults. All frozen target and shared callee specs are preserved.

Final iteration: the getter and scheduling continuations now use compiled case-lib definitions (mutex_abandon_get_post, mutex_abandon_schedule_post), not the initial existential forall bridge. The case-lib also contains the approved getter suffix and a scalar-field update encoding; no axioms or admitted lemmas were added there.

Resolved frontend issues: nonnull-only body annotations explicitly select the nonnull_oc spec; separating conjunction inside a wand argument uses the existing sepcon function; local task/mutex address bindings are preserved. Opaque NULL_PTR initially left the contradictory null path active. Using Branch clear null reached function end but triggered QCP's undeclared-value-binder VC printer failure (979129:66, subsequently981123:66). Replacing Branch clear with the proved-obligation annotation NULL_PTR == 0 by local allows automatic path elimination; canonical symexec then passed. No binary or frozen spec changes were needed.

Validation: latest formal-case-lib-design passed; canonical symexec passed with all four generated outputs published; formal-case-lib passed (65 base vo reused). Executable C tokens and frozen target specs match the initial snapshot. Generated manual was inspected for getter refinement, checked entry, owner error, all three successful release branches, and the LinklistResume specialization derivation. No failed_vcs were supplied, so vc_comparisons remains empty. Body annotations preserve original byte-width truncations, keep no priority restoration, and schedule only after waiter handoff.

The generated manual still contains 27 Admitted stubs and 23 Abort split candidates, all produced by symexec and untouched by this annotation owner. Annotation completion is not a body proof; the proving stage must discharge the frozen contract, resource, continuation, and specialization witnesses.

Repair 1: finalize reported the seed import removed. The seed import was unchanged; the freeze parser does not recognize Require Export, so the added KMutexAbandon export was included in the preceding frozen import block. Changed only that added command to Require Import. A read-only comparison against the initial snapshot now returns no frozen-surface findings. Repeated design check, canonical symexec, and post case-lib check all passed. C/spec semantics and generated proof obligations are unchanged.
