# Outcome

All six current top-level VCs are suitable for proving. This is a static proofability review, not a machine proof. No debug compilation or canonical edit was needed.

# Structural Blocker Scan

Scanned both no-split return goals first, then all four remaining parents. Return goals preserve OutsideCritical at current and can instantiate after=current. RTrans before current supplies the observed input state to the abstract getter, so no missing current/@pre bridge exists. The running-slot address is obtained from the global context inside os_world_wf, and the returned cell has exactly the value used by the restoration wand. No concrete countermodel or missing resource was found.

# Annotation Comparison Review

The handoff contains no comparisons. The new borrow/restore obligations are not assumed valid: which_implies_wit_1 must derive the address bridge from os_inv and retain its frame; which_implies_wit_2 must consume the actual returned cell with its wand.

# Proof-Mode Decisions

The complete split pass, in manual order, was performed before parent mode decisions:

- partial_solve_wit_5_pure_split_goal_1: provable.
- partial_solve_wit_6_pure_split_goal_1: provable.
- which_implies_wit_1_split_goal_spatial: provable.
- which_implies_wit_2_split_goal_spatial: provable.

Both return parents have no splits and use LLM_pre_process. All other parents use aggressive_pre_process because every associated split is provable. The manual has ten declarations: six parents and four splits, all accounted for.

# Common Proof Patterns

**Read result:** safeExec gives an existential input state set equal to RTrans before and a weakest-precondition fact. Use the given RTrans before current to execute the normal getter relation at current with unchanged state. Its output set is RTrans current. The resulting continuation X builds safeExec for ret at LastSeen current. Choose after=current and cancel OutsideCritical unchanged.

**Guarantee reflexivity:** both unlock-side pure obligations require only GTrans current current, independently of the running-task branch. Use the reflexive guarantee relation and pure entailment introduction.

**Borrow/restore:** os_inv contains assign_inv and os_world_wf. The latter's os_wf_context projection gives assign_context and the concrete Assign root equality. Expose the one running-task cell, retain the entire remaining frame and pure facts, and use wand adjunction to restore os_inv with the same cell. Restoration itself is direct wand elimination.

# VC Deltas

- return_wit_1 uses the running-task projection directly; the nonnull guard is unused by abstract read correctness.
- return_wit_2 additionally substitutes task=0 and rewrites the running projection to zero using the branch guard.
- partial_solve_wit_5_pure and partial_solve_wit_6_pure differ only in branch guard and task-cell value; the reflexive guarantee fact is identical.
- which_implies_wit_1 performs address rewriting, extraction and frame restoration under a wand.
- which_implies_wit_2 consumes the borrowed cell and wand without opening the global invariant.

# Grouping Decisions

read_result contains four parents (two whole returns and two small pure splits) sharing the read-only critical transition context. running_slot contains two spatial parents sharing the borrow/restore resource shape. The groups are independent, fit the 12-parent limit, and require no new mathematical helper family. All four split targets stay with their parents. Return and heap-resource work are separated to avoid making one tail group depend on both contexts.

# Risks or Blockers

No semantic blocker found. The main proof effort is preserving the existential state-set witness of safeExec and correctly applying wand adjunction under this project's CriticalSTS assertion model. No strengthening of specs, extra current_task_running fact, new trust assumption, or mutation of shared definitions is planned. The group proofs and controller parent/final checks remain required.
