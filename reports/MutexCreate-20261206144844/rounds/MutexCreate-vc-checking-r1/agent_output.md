# Outcome
13 top-level manual VCs are mathematically provable from their current antecedents. No annotation change is requested. The original-name goals and proof scaffolds were checked against the previous accepted VC analysis. Normalizing the module stem makes goal, auto, manual, goal-check, and case library byte-identical. The four previous groups apply to the exact current obligation list.

## Structural Blocker Scan
Scanned all top-level obligations, with the no-split returns and NodeZero conversion first. Return 2 carries the exact safeExec return premise and OutsideCritical at st_lock; return 3 has contradictory successful-allocation/null facts; return 4 uses the explicit malloc-failure choice branch. NodeZero owns both fields needed by which_implies 4. No missing current/@pre bridge, pointer resource or existential source was found. Opening/publishing uses one exact manager and DLL resource, not duplicated ownership.

## Annotation Comparison Review
The handoff has no comparisons. Facts consumed downstream have local establishing obligations: allocation validity establishes bounds/alignment; which_implies 1 establishes zero layout; which_implies 2 establishes freshness/context and splits the invariant; which_implies 6 restores the published invariant and semantic continuation. No resolved claim was treated as proof.

## Split-First Decisions
All split goals were judged before whole-goal mode selection. In canonical manual order, each following split is provable:
- entail_wit_1_1: 1.
- entail_wit_1_2: 1.
- partial_solve_wit_3_pure: 1, 2, 3.
- partial_solve_wit_13_pure: 1.
- which_implies_wit_1: 1, 2, spatial.
- which_implies_wit_2: 1, 2, 3, 4, spatial.
- which_implies_wit_3: 1, 2, spatial.
- which_implies_wit_5: spatial.
- which_implies_wit_6: 1, 2, 3, 4, spatial.
These are 23 split goals. None requires a premise absent from its antecedent.

## Proof-Mode Decisions
All nine split-bearing parents use aggressive_pre_process. return_wit_2, return_wit_3, return_wit_4, and which_implies_wit_4 have no splits and use LLM_pre_process. Their whole goals are provable for the reasons in the structural scan. No top-level reasoning was substituted for a failed split test.

## Common Proof Patterns
- Layout: valid_malloc_addr supplies positivity, end bound and alignment; mutex_field_offset_axiom and mutex_zero_bytes__zero_bytes connect byte memory to the private object. Existing proofs cover padding and field offsets.
- Resource partition: open os_inv/mutex_inv, retain exact non-mutex frame, rewrite global-symbol context equations, and reorder manager/DLL/private resources. Freshness follows from DLL payload extraction plus mutex_payload_conflict__invariant_open_failure.
- Atomic continuation: choose the task_atomic_cmd branch of abs_mutex_create, observe st_lock using RTrans/current_task_running, then apply the corresponding normal step of abs_mutex_create_locked to derive safeExec at LastSeen successor. Failure leaves state unchanged; success publishes the initialized object.
- Publication: mutex_publish_world_wf__publish_invariant preserves world conditions; mutex_manager_publish__publish_invariant equates the updated manager when hoffset=16. The sentinel insertion yields the cons-shaped published DLL.

## VC Deltas
The group plan gives the exact target-specific resource witnesses and differences. Returns use after=st_lock or before as appropriate; the null/success-allocation return is contradictory. The lower/upper ID bounds use min_free_id and the context's id_max=128. Node conversions forget field values only where the target is undefined storage. No new helper is required by the plan.

## Grouping Decisions
Order: invariant_open (1 parent/5 splits), publish (3 parents/7 splits), allocation_layout (4 parents/7 splits plus one whole goal), failure_exits (5 parents/4 splits plus three whole goals). The singleton open group is an independent ownership/freshness family with DLL extraction; keeping it separate avoids coupling the heaviest resource proof to publication or final returns. All groups are below the 12-parent limit, independent, and use only shared canonical facts. The publication family has higher risk from normalization of manager/list state, not a missing premise.

## Risks or Blockers
No mathematical blocker found. Proof work must still check all field/layout axioms and reused contracts under the established trust boundary. No debug command was necessary. The 37 generated auto obligations retain QCP placeholders under the established project policy. This plan covers the 13 current manual obligations, whose proof bodies must pass Rocq and final checks.
