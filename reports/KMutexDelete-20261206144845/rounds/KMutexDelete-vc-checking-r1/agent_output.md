# Outcome

Completed VC analysis: 7 top-level VCs and 11 splits. All current top-level VCs have a proof route.

## Structural Blocker Scan

- Both unsplit goals have a valid resource route. The successful query retains `store_idmanager_found` with the concrete returned node inside the selected bucket, and the manager restoration wand gives back the DLL owning the matching payload and alignment. The negative return retains the safe execution of the abstract conditional and the outside-critical resource.
- The lookup miss retains its Boolean false result, and the lookup hit through container conversion retains the equality between the pointer and its id field. Open/close manager addresses are the same symbol. No definite missing bridge found.

## Annotation Comparison Review

No comparisons are listed for this attempt.

## Proof-Mode Decisions

All 11 splits are provable. In declaration order: entail 1 split 1 is definitional; entail 2 splits 1, 2 and spatial follow from reflexive guarantee, miss semantics and manager wand; entail 4 splits 1, 2, 3 follow from reflexive guarantee, hit semantics and field address equality. Partial solve 3 pure splits 1 and 2 are the 16-bit bounds. Which-implies 1 split 1 is the global address fact and its spatial split is a single resource borrow with a wand. The five split-bearing parents use aggressive mode. Entail 3 and return 2 have no splits and use whole-goal mode.

## Common Proof Patterns

Recover the selected IF continuation using the sign of id, followed by a task-atomic lookup at the state already supplied by the lock VC. The lookup leaves that state unchanged. Use the same observed state and the supplied Crtos_RTrans/current_task_running facts in both hit and miss. Manager lookup miss uses a direct wand application; the hit additionally uses the concrete bucket witness and the DLL payload.

## VC Deltas

- Entail 3: full spatial route, selected hash bucket membership, uniqueness from manager NoDup, alignment from the corresponding DLL payload, then first-field ABI address equality.
- Entail 4: given abstract find hit, discharge the continuation and pointer nonnull proof using the explicit id field equality.
- Return 2: negative IF branch returns directly and keeps OutsideCritical.

## Grouping Decisions

Dispatch lookup hit first, the most substantial list and separation logic obligation. Group the two early-return routes, then put the manager borrow and simple scalar VCs together. Case lib absent, so no persistent helper declarations planned.

## Risks or Blockers

The hash-bucket-to-DLL alignment bridge in entail 3 is the highest-risk proof. Its premises are present, but the proof needs local list inductions and careful framing so the global resource is restored once. No known blocker.
