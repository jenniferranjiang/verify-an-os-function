# Proof reuse

`5_2` adapted the empty-queue prefix helper from the previous `prefix_commit` group. The ready and delay arguments for `5_1` adapt proof patterns from `VC/mutex/LinklistResumeAll_lib.v`; the release prefix relation additionally tracks the transition to the finished mutex object and uses the final world invariant to prove active/inactive disjointness.
