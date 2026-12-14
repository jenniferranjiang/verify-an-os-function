# Outcome

Current r4 review covers 34 parents and 22 split blocks. Two pure splits require the whole goal. No confirmed whole-goal countermodel remains.

## Structural scan and annotation comparisons

Scanned the current parents for missing resource addresses, original pointer equalities and existential sources. Both alternatives of entail_wit_5_1_live and entail_wit_5_2_live now have only os_inv on each side with no mandatory new local-pointer slot. The current branch facts retain the original object and exact after/empty_state. Four back edges retain an actual node local plus real next-slot and matching recovery wand, with no required new waiter/mutex stack slot. The old issue is repaired at its original and adjacent boundaries. Prefix composition remains a mathematical obligation. The new seed supplies VCPrelude, the existing ReleaseAll/MutexRuntime model, Mem/SL/C notation, the logic interface and the DLL/task notations. The model type and separation-logic notation required by prefix_commit are therefore in scope for its own helpers. Compared against the accepted r3 inputs, the generated goal, auto and manual each add exactly one canonical case library import. The goal-check and all goal definitions are byte-identical. The current seed imports the shared model, with no import of the generated goal. The local helper types are available inside the case library, and the generated manual now imports that library. This resolves visibility only, without adding or changing any logical premise. Current 5_1 retains the after-state and exact handover effect, and 5_2 retains the empty-state and its cleared object; neither adds a post-branch stack slot or changes logical premises. The two current comparison VCs remain assigned to prefix_commit first.

## Split-first judgments

- entail_wit_1_nonnull_ic_split_goal_1: provable
- entail_wit_2_null_split_goal_1: provable
- partial_solve_wit_3_live_pure_split_goal_1: provable
- partial_solve_wit_6_live_pure_split_goal_1: provable
- partial_solve_wit_10_live_pure_split_goal_1: provable
- partial_solve_wit_22_live_pure_split_goal_1: provable
- partial_solve_wit_22_live_pure_split_goal_2: provable
- partial_solve_wit_22_live_pure_split_goal_3: provable
- partial_solve_wit_26_live_pure_split_goal_1: provable
- which_implies_wit_2_split_goal_spatial: provable
- which_implies_wit_4_split_goal_spatial: provable
- which_implies_wit_7_split_goal_spatial: provable
- which_implies_wit_8_split_goal_spatial: provable
- which_implies_wit_9_split_goal_spatial: provable
- which_implies_wit_10_split_goal_spatial: provable
- which_implies_wit_13_split_goal_spatial: provable
- which_implies_wit_16_split_goal_spatial: provable
- which_implies_wit_17_split_goal_1: not provable in isolation, lacks os_inv
- which_implies_wit_17_split_goal_2: not provable in isolation, lacks os_inv
- which_implies_wit_18_split_goal_1: provable
- which_implies_wit_18_split_goal_spatial: provable
- which_implies_wit_20_split_goal_spatial: provable


For 17_1 the arbitrary abstract state may associate distinct list contents with an alleged same head; the pure linklist_pending_nodes association alone establishes neither nonaliasing nor uniqueness. For 17_2 sg is otherwise arbitrary. The parent retains os_inv, from which both the pure world projection and spatial sentinel ownership can be obtained. The nonnull split 22_1 retains the actual stack pointer and spatial state together with known alignment/ABI, so the +20 wait-head is nonzero.

## Modes and groups

- entail_wit_1_nonnull_ic: aggressive_pre_process, entry_and_exit.
- entail_wit_2_null: aggressive_pre_process, entry_and_exit.
- entail_wit_3_1_live: LLM_pre_process, entry_and_exit.
- entail_wit_3_2_live: LLM_pre_process, entry_and_exit.
- entail_wit_4_live: LLM_pre_process, mutex_fields.
- entail_wit_5_1_live: LLM_pre_process, prefix_commit.
- entail_wit_5_2_live: LLM_pre_process, prefix_commit.
- entail_wit_6_1_live: LLM_pre_process, advancing_loop.
- entail_wit_6_2_live: LLM_pre_process, advancing_loop.
- entail_wit_6_3_live: LLM_pre_process, advancing_loop.
- entail_wit_6_4_live: LLM_pre_process, advancing_loop.
- return_wit_2_live: LLM_pre_process, entry_and_exit.
- partial_solve_wit_3_live_pure: aggressive_pre_process, pure_calls.
- partial_solve_wit_6_live_pure: aggressive_pre_process, pure_calls.
- partial_solve_wit_10_live_pure: aggressive_pre_process, pure_calls.
- partial_solve_wit_22_live_pure: aggressive_pre_process, pure_calls.
- partial_solve_wit_26_live_pure: aggressive_pre_process, pure_calls.
- which_implies_wit_1: LLM_pre_process, mutex_fields.
- which_implies_wit_2: aggressive_pre_process, mutex_fields.
- which_implies_wit_4: aggressive_pre_process, return_borrows.
- which_implies_wit_5: LLM_pre_process, advancing_loop.
- which_implies_wit_7: aggressive_pre_process, return_borrows.
- which_implies_wit_8: aggressive_pre_process, mutex_fields.
- which_implies_wit_9: aggressive_pre_process, return_borrows.
- which_implies_wit_10: aggressive_pre_process, mutex_fields.
- which_implies_wit_11: LLM_pre_process, waiting_handover.
- which_implies_wit_13: aggressive_pre_process, return_borrows.
- which_implies_wit_14: LLM_pre_process, waiting_handover.
- which_implies_wit_16: aggressive_pre_process, return_borrows.
- which_implies_wit_17: LLM_pre_process, waiting_handover.
- which_implies_wit_18: aggressive_pre_process, empty_payload.
- which_implies_wit_20: aggressive_pre_process, return_borrows.
- which_implies_wit_21: LLM_pre_process, advancing_loop.
- proof_of_LinklistResume_general_ic_entail_mutex_head_ic: LLM_pre_process, pure_calls.


## Shared patterns and differences

- Empty prefix gives identity by reducing empty ready folds and using task/delay-map extensionality. A nonholder snoc leaves selected waiters unchanged. An owned empty object gives a cleared singleton without an extra wakeup. An owned nonempty object requires append of the actual wakeup insertion, transport across preserved scheduling observations, and composition of exact delay removal with filtering. Select committed by dropping the untouched suffix from the real final state.
- For spatial borrow/rebuild, rewrite the management list as prefix, actual payload and suffix. Borrow precisely the field or pending list and keep its complement within the wand. Mutation keeps the link, IDs and pending owners unchanged except where the actual callee dequeues the chosen head. Read/restore witnesses whose wands already exist apply them to the displayed cell tuple.
- For the head waiter, derive base alignment from actual sched-link storage and ABI, then derive descriptor existence from pending/task ownership. The priority byte supplies numeric bounds. Uniqueness of observed queue contents uses physical sentinel exclusivity, not pure assumed injectivity across different object types.
- Aggressive routes use only generated splits; whole routes preserve the richer antecedent and identify the actual frame. The group plan records focused changes and local helper ownership.

## Risks

The repaired comparison group is first and owns the prefix-commit proof. Exact delay composition needs active/inactive coherence, not arbitrary commutation of find/filter. Ready composition needs equality of observed RRR fields, not equality of the current and original maps. The field borrowing/queue uniqueness groups independently prove their DLL focus and nonaliasing properties from current resources.
