# Outcome

Blocked by a fresh annotation gap in next-slot restoration.

# Structural Blocker Scan

The current no-split ID-borrow obligations carry the source suspended fact. The paired split-bearing next-slot restoration parents 5 and 6 each have two identical alternatives. Both alternatives contain the same missing address equality, so choosing the whole-parent route cannot solve the gap.

The countermodel uses disjoint valid next slots at the actual list and selected queue head. The actual slot supplies the first conjunct, and ownership of the expected slot makes the wand vacuous on the second subheap. Their union has no storage at an independently chosen recycler slot, which is required by os_inv. No complete os_inv need be built to instantiate these universally quantified standalone obligations.

# Annotation Comparison Review

The earlier ID-borrow gaps in witnesses 13 and 14 are resolved at the statement level. Both alternatives now have descriptor status TSK_SUSPEND as PreH2, established when the non-sentinel queue head is unpacked. Updating exstatus preserves tdSchedMember. The current blocker concerns a different restoration.

# Repair

At the next-slot restore which-implies after node = list->node_next, include list == resume_all_queue_head(selected) on the antecedent in both scopes, or use the actual list as the wand's address parameter consistently across borrow and return. The loop invariant and borrow already carry the equality. No change to the C executable path or public contract is needed.
