# MutexDelete220 annotation

Signature: `_MutexDelete(struct Mutex *) -> void`.
Preconditions/output: retain both frozen specifications. NULL owns emp and returns emp. The non-null contract refines `abs_mutex_delete`, with OC resources and its checked observation conditions; it drains the published waiter queue, detaches the selected object and frees private storage. No new trusted contract or stronger entry condition is introduced.

The local `mutex_delete_after_resume` factors the approved program at the existing callee boundary; it is not a new behavior specification. Body annotations select nonnull_oc, pass a derived continuation to the reused queue specialization, name the later lock observation, expose existing manager and management DLL resources, retain identifier/address uniqueness, and reconnect deletion to the OC postcondition. No loop exists. Case lib adds only this program factor and required existing imports; no axioms or unproved lemmas.

The original direct ID argument prevented QCP from restoring the manager between argument read and callee Require. Main performed the documented equivalent source-processing adaptation (2026-12-06-03-delete-argument-adaptation.md): an adjacent nonvolatile uint16 cache in the same critical section. Annotation owner added only the cell/wand recovery between those two statements. Raw OS source, frozen function specs, shared semantics, and call boundaries are unchanged.

## Diagnostics resolved

- LinklistResumeAll could not infer X: an existential continuation and implication connect its returned safeExec to the remaining approved program.
- addr was not exported by KMutexDelete: explicit existing Mem import.
- Native frontend requires separate kind/term Extern blocks and explicit declarations for higher-order record projections.
- NULL_PTR is opaque to native branch pruning: entry `NULL_PTR == 0 by local` creates a real proof obligation.
- The ID slot belongs to manager: expose it with a wand, read once, then restore manager. Stable logical field_addr expressions avoid program-local capture during which-implies matching; no duplicate ID ownership.
- The local cache is preserved through the post-removal Assert so its stack cell can be released at scope exit.

## Validation and handoff

All required checks passed on the current files: formal-case-lib-design (exit 0), symexec (exit 0 with four published generated files), formal-case-lib (exit 0). Generated manual was only read, never edited. There are 12 remaining parent manual obligations, including the named LinklistResumeAll specialization derivation; generated split scaffolds are not completed proofs. First-attempt vc_comparisons is empty.

Read-only inspection confirms the post-detach goal keeps the original safeExec continuation, same-lock rely/current-running facts, list decomposition, no-duplicate ID/address facts, removed manager/node resources, global frame, and critical resource. Its false-query branch retains the contradictory true/false facts; the successful branch must prove detach, rebuild os_inv, return MutexRaw, and establish guarantee/continuation. This remains implementation proof work for downstream owners.

All reused callee contracts and existing global lifecycle/Delay-window limitations retain the shared handoff scope. Passing annotation does not verify the function body.

Acceptance repair: changed the two newly added Require Export commands to Require Import. The original seed import remains byte-for-byte intact; this avoids the freeze parser grouping the appended Export with its previous import block. No model, spec, C statement, or proof changed. Repeated design, symexec, and formal-case-lib checks all passed on repaired inputs.
