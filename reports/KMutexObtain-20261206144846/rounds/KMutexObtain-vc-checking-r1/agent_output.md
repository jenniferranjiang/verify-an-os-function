# Outcome

Plan covers seven parent VCs and eleven splits in the original-name case. Production C and formal files are unchanged.

# Structural blocker scan

All seven top-level statements have their required resource and current-state links. The split-free hit witness has the matched ID and specific bucket node in store_idmanager_found, the wand returning the same manager to os_inv, and the unchanged critical state. Alignment comes from the found object's store_mutex representation after restoration, rather than from the raw retval alone. The split-free negative return has OutsideCritical at before and the negative guard of abs_kmutex_obtain, so its state existential can be before. No missing premise was found.

# Annotation comparison review

There are no comparison rows in the handoff.

# Proof-mode decisions

| Parent | Splits in generated order | Decision |
| --- | --- | --- |
| entail_wit_1 | 1 closes by NULL_PTR definition | aggressive_pre_process |
| entail_wit_2 | 1 closes by reflexivity, 2 follows from the miss observation and valid owned manager, spatial is exact wand elimination | aggressive_pre_process |
| entail_wit_3 | None | LLM_pre_process on the complete resource-bearing goal |
| entail_wit_4 | 1 is reflexivity, 2 is the guarded atomic successful lookup and bind, 3 is address equality and nonzero | aggressive_pre_process |
| return_wit_3 | None | LLM_pre_process on the immediate negative abstract return |
| partial_solve_wit_3_pure | 1 and 2 are unsigned 16-bit lower/upper bounds | aggressive_pre_process |
| which_implies_wit_1 | 1 comes from the global mutex context, spatial opens and restores the manager | aggressive_pre_process |

# Common proof patterns and VC deltas

Access outside the initial abstract observation uses current in LastSeen(before) via RTrans, with a normal atomic lookup at current justified by current_task_running. Select the result-specific continuation using wp_bind. The miss returns -1, the hit retains the exact msec argument, and the negative branch is a direct return without lookup. Manager opening and closing preserve the other mutex, scheduler and critical-section resources as a separation frame. The hit specifically reconstructs full manager storage from the found view and needs local list reasoning to connect the bucket node to the unique mutex in os_mutexes, then DLL membership to the concrete alignment.

# Grouping decisions and risks

Dispatch the highest-risk hit bridge with its continuation first. Group the miss and negative return separately and put the manager opener and two scalar facts together. Each group is independent and the absent case-library policy means auxiliary list/entailment facts need to be local to existing proof bodies. No definite blocker was found. The largest proof burden is extracting and restoring the found manager bucket, then recovering the matched object's address alignment from the DLL.
