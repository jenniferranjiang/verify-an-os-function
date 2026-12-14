# Outcome

Blocked at the structural scan. The two ID-borrow entailments ask for a suspended-status fact that their own premises do not carry.

# Structural Blocker Scan

`which_implies_wit_13` and `which_implies_wit_14` each have the same missing premise in both alternatives. The only pure hypothesis relevant to the descriptor is `current.os_tasks.task_desc_map target = Some desc`. The spatial hypothesis is `os_inv sg (mutex_delete_set_exstatus target desc current)`. That update preserves the descriptor's scheduler member. Take a legal state in which `target` is a ready task already carrying `-KERROR`, and choose `desc` from the task map. The update is the identity and the invariant and lookup can hold. Every proposed ID witness must satisfy `(set_task_desc_exstatus desc (-KERROR)).tdSchedMember.tsmStat = TSK_SUSPEND`, which fails for this descriptor regardless of the ID slot.

The actual loop branch already extracts `desc.tdSchedMember.tsmStat = TSK_SUSPEND` when it identifies the queue head. The standalone ID-borrow annotation after restoring the exstatus slot dropped that fact from its antecedent. Carry it into this annotation's antecedent for both `published_waiters_oc` and `mutex_waiters_oc`. The scheduler member is unchanged by `set_task_desc_exstatus`.

# Annotation Comparison Review

No comparisons were supplied.

# Proof-Mode Decisions

The structural counterexample blocks split-first planning. No group plan was written.
