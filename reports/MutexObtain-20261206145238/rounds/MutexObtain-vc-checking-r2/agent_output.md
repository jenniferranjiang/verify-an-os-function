# Outcome

Reviewed all 63 top-level VCs and 57 split goals. Plan covers each current parent once. This is VC analysis.

# Structural Blocker Scan

Reviewed parent resource sets and whole-only guards, before/current address bridges, and existential state/map witnesses. Memory-sensitive obligations use the resource-carrying alternative, including the restored invariant for the exhausted-value check. No definite parent blocker was found.

# Annotation Comparison Review

Both alternatives of entail_wit_10 now have positivity and original.mutex_value <=65535 and own val-1 as UShort, exactly matching the closing wand. Checked which_implies_wit_15_split_goal_1 independently: the old UShort store entails this upper bound by validity. The spatial split closes the unchanged store; both corrected witnesses and the related five-cell borrow are in the first group.

# Split-first Decisions

- `proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_2_null_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_4_null_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2`: 可证
- `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2`: 可证
- `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2`: 可证
- `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3`: 可证
- `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2`: 可证
- `proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial`: 可证
- `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2`: 可证
- `proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial`: 可证
- `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1`: 不可证，纯后备前提缺少 os_inv 中的资源事实
- `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2`: 不可证，纯后备前提缺少 os_inv 中的资源事实
- `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3`: 可证
- `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4`: 可证
- `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5`: 不可证，纯后备前提缺少 os_inv 中的资源事实
- `proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6`: 不可证，纯后备前提缺少 os_inv 中的资源事实
- `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2`: 可证
- `proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial`: 可证
- `proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial`: 可证
- `proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial`: 可证
- `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1`: 可证
- `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2`: 可证
- `proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial`: 可证
- `proof_of__MutexObtain_return_wit_9_null_split_goal_1`: 可证
- `proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1`: 可证
- `proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1`: 可证
- `proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_15_split_goal_1`: 可证
- `proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial`: 可证
- `proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial`: 可证

# Proof-Mode Decisions

- `proof_of__MutexObtain_entail_wit_1_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_2_null`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_3_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_4_null`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_5_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_6_1_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_6_2_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_6_3_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_7_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_8_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_9_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_10_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_11_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_12_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_13_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_14_1_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_14_2_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_15_1_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_15_2_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_16_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_17_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_18_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_19_1_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_19_2_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_19_3_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_20_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_21_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_22_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_23_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_24_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_25_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_entail_wit_26_nonnull_oc`: `aggressive_pre_process`
- `proof_of__MutexObtain_entail_wit_27_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_return_wit_1_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_return_wit_2_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_return_wit_3_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_return_wit_4_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_return_wit_7_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_return_wit_8_nonnull_oc`: `LLM_pre_process`
- `proof_of__MutexObtain_return_wit_9_null`: `aggressive_pre_process`
- `proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure`: `aggressive_pre_process`
- `proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_1`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_2`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_3`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_5`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_6`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_8`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_9`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_10`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_11`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_12`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_13`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_15`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_16`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_17`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_18`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_19`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_20`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_21`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_23`: `aggressive_pre_process`
- `proof_of__MutexObtain_which_implies_wit_24`: `aggressive_pre_process`
- `proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic`: `LLM_pre_process`

# Common Proof Patterns

- Split the first matching mutex or cached descriptor, preserve metadata, and reconstruct through an exact restoration wand. For writes, rewrite the corresponding same-key map/list update first.
- Use state predicate equality in LastSeen and current locked observation to consume assertS, then the matching atomic normal step and ret/bind continuation. Preserve the original safeExec when later branches need it.
- For unchanged state/value branches use concrete post-state and scalar constants, leaving the framed memory unchanged.

# VC Deltas and Grouping Decisions

Per-witness actions appear in group_plan.json. Prioritize the repaired positive acquisition, then split numeric, getter, borrow/update, suspend/delay/rollback, scheduling and rereads, and return families. Every group has at most six parents.

# Risks or Blockers

The highest-risk routes are os_inv reassembly on val/holder/count update and delay update, and projecting entry admissibility for suspension. For entail_wit_12 the stripped pure goals cannot recover several os_inv facts. Select the stronger first alternative of the whole VC, which owns the invariant needed for those facts.
