# Outcome
Current 32 parents and 14 split goals are covered. No definite structural blocker in r3.

# Structural scan and comparison review
Current head/field and registration read/restore pairs carry the same target. Queue selection before entry is fixed to queue or ResumeMutex(p); both loop alternatives retain the selected queue. The previous status and address gaps are absent: wit13/14 carry TSK_SUSPEND from the selected-head witness, and wit5/6 and their splits now carry list_2 = resume_all_queue_head selected. The equality originates in the loop invariant (entail_wit_6/7), and is carried across the node_next read in the neighboring partial_solve witnesses. Unfolding the restore assertion and substituting makes the supplied pointer cell exactly the wand input. No assumption of arbitrary heap weakening is needed.

# Split-first decisions
- proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc: _split_goal_1 provable
- proof_of_LinklistResumeAll_entail_wit_2_null_oc: _split_goal_1 provable
- proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc: _split_goal_1 provable
- proof_of_LinklistResumeAll_return_wit_3_null_oc: _split_goal_1 provable
- proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure: _split_goal_1 provable
- proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure: _split_goal_1 provable
- proof_of_LinklistResumeAll_which_implies_wit_5: _split_goal_spatial provable
- proof_of_LinklistResumeAll_which_implies_wit_6: _split_goal_spatial provable
- proof_of_LinklistResumeAll_which_implies_wit_9: _split_goal_spatial provable
- proof_of_LinklistResumeAll_which_implies_wit_10: _split_goal_spatial provable
- proof_of_LinklistResumeAll_which_implies_wit_11: _split_goal_spatial provable
- proof_of_LinklistResumeAll_which_implies_wit_12: _split_goal_spatial provable
- proof_of_LinklistResumeAll_which_implies_wit_17: _split_goal_spatial provable
- proof_of_LinklistResumeAll_which_implies_wit_18: _split_goal_spatial provable

All parents with split goals use aggressive_pre_process. All unsplit parents use LLM_pre_process.

# Patterns, differences and dispatch
The exact arguments and frame/ghost choices are recorded in the plan. The address-repair pair is kept together first. Borrowing heads, marking exstatus, borrowing task IDs and refining calls each have separate footprint contexts so they do not share unpublished helpers. Entry jointly needs whole-batch composition; loop transition jointly needs single-step owner precision; return shares only the progress continuation.

# Risks
The highest-risk work is the legal-start trace-to-batch refinement and one-step owner precision. Both require extracting address uniqueness, registration, cross-queue disjointness and delay correspondence from the real invariant, not presuming the pure trace alone supplies them. The older semaphore-only interface is not a proof of this generalized obligation. Current premises expose the legal initial ownership and per-head steps, and no concrete countermodel was found.
