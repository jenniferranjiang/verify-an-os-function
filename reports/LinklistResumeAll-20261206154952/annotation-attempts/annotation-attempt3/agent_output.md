# LinklistResumeAll annotation retry

Returning the borrowed next-pointer slot now explicitly preserves the invariant's equality between the concrete list pointer and the selected queue head. The read does not change the list pointer. In the historical `which_implies_wit_5` and `which_implies_wit_6` both alternatives omitted that equality. In the regenerated VCs, both alternatives and each spatial split carry it as `PreH1`. Rewriting the owned cell by that equality gives the exact antecedent of the existing restore wand. The cell value and required invariant are unchanged.

Frozen contracts, executable C, and the case library are unchanged. This retry concerns annotation and regeneration, not pure proof time.
