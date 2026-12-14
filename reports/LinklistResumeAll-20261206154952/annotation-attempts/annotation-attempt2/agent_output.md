# LinklistResumeAll annotation retry

The ID-slot borrowing annotation now carries the queue head's already established `desc.tdSchedMember.tsmStat == TSK_SUSPEND` in its antecedent. Both target specification paths use this annotation. In the historical `which_implies_wit_13` and `which_implies_wit_14`, neither alternative restricted the source descriptor's state. In the regenerated VCs, both alternatives include the suspended status as `PreH2`. Setting exstatus preserves `tdSchedMember`. The requested ID witness and borrowed-slot/restore assertions are unchanged.

This is a one-line annotation edit. Frozen contracts, executable C, and the case library are unchanged. Annotation regeneration and library checks are tracked separately from proof time.
