# Outcome

15 top-level manual obligations, 20 split obligations and five proof groups.

## Structural blocker scan

All 15 parents have the addresses, scalar bridges and state instances required by the annotated branch. The six whole obligations concern the two ID insertion result cases and four returns. Insertion success still owns the zero pending sentinel and the updated ID manager. The two post-lock returns carry the rely observation and running premise. The apparent return of a zero pointer from a valid allocation is excluded by the validity premise. The genuine null branch continues with the original outside-critical state.

## Annotation comparison review

The handoff lists no comparison VCs. The current publication path carries dataqueue ownership from the original invariant into the open frame and reconstructs it after adding a Semaphore. Each queue witness refers to an existing Semaphore, so prepending the new object preserves both witnesses. Slot memory uses the current service-state projections throughout the frame.

## Proof-mode decisions

All split goals were assessed before deciding the parent modes.

| Parent suffix | Split suffixes in generated order | Assessment | Mode |
|---|---|---|---|
| entail_wit_1 | 1, 2 | Both provable | aggressive |
| entail_wit_2 | 1, 2, 3, spatial | All provable | aggressive |
| entail_wit_3 | 1, 2, 3, spatial | All provable | aggressive |
| entail_wit_4_1 | 1, spatial | Both provable | aggressive |
| entail_wit_4_2 | 1, 2, spatial | All provable | aggressive |
| entail_wit_5_1 | None | Whole provable | LLM |
| entail_wit_5_2 | None | Whole provable | LLM |
| entail_wit_6 | spatial | Provable | aggressive |
| entail_wit_7 | 1, spatial | Both provable | aggressive |
| return_wit_1 | None | Whole provable | LLM |
| return_wit_2 | None | Whole provable | LLM |
| return_wit_3 | None | Whole provable | LLM |
| return_wit_4 | None | Whole provable | LLM |
| partial_solve_wit_6_pure | 1 | Provable | aggressive |
| partial_solve_wit_8_pure | 1 | Provable | aggressive |

## Common proof patterns

- Open or reassemble the original invariant using the manager/list, the private object pieces and the service/dataqueue frame. Project pure facts before forgetting the frame.
- Use the minimum free ID versus no free ID characterization to select reachable call-result shapes. Spatial goals on inconsistent result shapes follow from the scalar contradiction.
- Advance the return postcondition with the observed rely state and running premise. The success state is the published state. The full-manager and allocation-failure paths leave the relevant state unchanged.

## VC deltas

- Entail 1 projects the abstract checked range. Entail 2 unpacks malloc layout and alignment. Entail 3 establishes freshness by disjoint ownership and exposes the lock frame.
- Entail 4_1 repacks the private object for freeing. Entail 4_2 and entail 5_1 rule out mismatched branches. Entail 5_2 supplies the two pending-node pointer witnesses.
- Entail 6 packs the initialized payload and a detached management link. Entail 7 restores the published invariant with the case-library manager, world and dataqueue preservation lemmas.
- Return 1 executes the successful publish step. Return 2 uses the full-manager failure. Return 3 contradicts allocation validity. Return 4 follows the actual null-allocation route.
- Partial solve 6 is the identity guarantee. Partial solve 8 is the sentinel insertion anchor.

## Grouping decisions

Publication goes first because it carries the largest changed-state invariant. ID-manager failure and success groups remain independent. Allocation setup and the four exit routes can be checked separately from the invariant restoration.

## Risks or blockers

No structural blocker. The publication proof must explicitly update dataqueue references and the service-aware global state. The old-style atomic return reasoning requires the current-task-running evidence now supplied by the lock observation.
