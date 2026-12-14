## Outcome

7 manual top-level obligations and 11 split goals, in three groups. The case library is absent. Any local auxiliary reasoning stays inside the assigned proof body.

## Structural Blocker Scan

All seven parents were scanned. The whole lookup hit can recover the object from its exact bucket witness and restore the invariant from the manager wand. The management DLL supplies alignment for that same object and its modeled ID field is at offset zero. The whole negative-ID return reuses before and retains its OutsideCritical resource. Other parents carry the necessary current-state resource and either give explicit field-address equality or derive the manager address from current context. No definite countermodel.

## Annotation Comparison Review

No annotation comparisons attached to this attempt.

## Proof-Mode Decisions

| Parent suffix, manual order | Split judgments in declared order | Mode |
| --- | --- | --- |
| entail_wit_1 | 1 provable | aggressive |
| entail_wit_2 | 1, 2, spatial provable | aggressive |
| entail_wit_3 | none | LLM, whole provable |
| entail_wit_4 | 1, 2, 3 provable | aggressive |
| return_wit_3 | none | LLM, whole provable |
| partial_solve_wit_3_pure | 1, 2 provable | aggressive |
| which_implies_wit_1 | 1, spatial provable | aggressive |

## Common Proof Patterns

- Lookup transition: nonnegative ID selects the bind branch. Supply a normal no-change lookup step at the current observation with exact optional result. Lift using the observed state and running task. Eliminate the bind at LastSeen current.
- Borrow and restore: separate matching resources from the invariant and frame unchanged pieces; introduce or eliminate a wand to restore the saved global state.
- Pure ABI and arithmetic: existing NULL and integer constants, unsigned_Lastnbits_range, global address nonzero and modeled Mutex.id offset.

## VC Deltas

Miss uses query false to select None then the error continuation and separately returns the manager. Hit binding selects Some and uses the explicit address equalities to connect wrapper field and callee base. Negative return selects the pure guard without a lookup. Initial entailment needs only NULL; partial solve checks cast bounds. Manager opening packages the restoration frame. Whole lookup hit needs local bucket membership, ID uniqueness and DLL alignment before choosing the found witness.

## Grouping Decisions

Hit extraction and its bind continuation dispatch together first. Miss and negative-ID continuations form the second group. Opening the manager and related scalar guards form the third group.

## Risks or Blockers

The local induction and frame reassembly of entail_wit_3 carry the most proof effort. The found-manager resource and restored os_inv provide the needed facts. No completed proof time is attributed to this VC analysis.
