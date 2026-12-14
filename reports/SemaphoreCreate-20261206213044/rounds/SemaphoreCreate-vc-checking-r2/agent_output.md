# SemaphoreCreate VC review, round 2

## Outcome

All 15 current top-level obligations are covered. The allocation input-range witness now uses the whole-entailment mode.

## Structural blocker scan

No whole-goal resource, address, scalar, or existential mismatch was found. The two IdInsert success branches have a returned manager and the pending-node resource. The nonnegative branch paired with a negative error result is contradictory. Success returns retain the published state outside the critical section, and failure returns retain or select the observed state already in their premises.

## Annotation comparison review

The handoff contains no annotation comparisons. The allocation feedback is confirmed against the current goal. The create program is a choice between allocation failure and the locked update, with no assertion bounding val. A continuation that accepts every result leaves both out-of-range values admissible in the isolated splits.

## Proof-mode decisions

| Top-level witness | Generated splits in declaration order | Selected proof mode |
|---|---|---|
| entail 1 | 1 infeasible, 2 infeasible | LLM |
| entail 2 | 1, 2, 3, spatial feasible | aggressive |
| entail 3 | 1, 2, 3, spatial feasible | aggressive |
| entail 4_1 | 1, spatial feasible | aggressive |
| entail 4_2 | 1, 2, spatial feasible | aggressive |
| entail 5_1 | none | LLM |
| entail 5_2 | none | LLM |
| entail 6 | spatial feasible | aggressive |
| entail 7 | 1, spatial feasible | aggressive |
| return 1–4 | none | LLM |
| partial solve 6 pure | 1 feasible | aggressive |
| partial solve 8 pure | 1 feasible | aggressive |

## Common proof patterns and VC changes

- Entail 1 obtains both unsigned bounds from the retained input cell using `store_ushort_range`. The original entailment carries the same cell, outside token and safe continuation on both sides.
- Entail 2's allocation consequences retain the nonzero address and `valid_malloc_addr`, including the equality linking the returned pointer to its allocation. Entail 3's freshness, semaphore context and world facts retain the relevant heap resources, including the old invariant and private object.
- Entail 4_1's no-free-ID result retains the explicit failed lookup result. Entail 4_2 retains an incompatible negative result and minimum-free-ID lower bound in every split. The corresponding spatial shapes either support private object recovery or are unreachable.
- The publication spatial goals preserve the unaffected frame and have concrete sentinel/manager inputs. The proof of the invariant update uses the existing queue-reference preservation lemma. The publication transition and partial-solve identity are allowed by the current guarantee; the anchor is the sentinel itself.
- The proof of the successful return chooses the published state and the positive-ID branch. On full-ID exhaustion it chooses the observed locked state unchanged. Null allocation selects the failure choice; the alternative claiming a valid allocation at zero is contradictory.

## Grouping and risks

The five existing groups remain coherent and require no new planned helper. The isolated range splits were the only proof route found to lose an essential premise. Each other generated split was rechecked against its corresponding current resource or explicit fact.
