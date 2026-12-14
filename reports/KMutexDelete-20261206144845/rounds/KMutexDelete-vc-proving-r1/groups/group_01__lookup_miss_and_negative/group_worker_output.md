The five assigned proofs passed exact group-check (exit 0, JSON status passed).
The query-miss proof uses the ID-list membership test to show that the
abstract lookup returns None. The current observation gives the normal step of
the abstract lookup, and the manager wand restores the original invariant.
For a negative ID, the abstract program takes the immediate return branch.

Timing evidence from tool_calls.jsonl: five development calls total 101.01 s
and the passing exact check takes 28.66 s. The elapsed window from the first
development call to exact completion is 188.08 s, excluding the initial proof
draft. The first development call emitted a Make dependency lock wait notice
with an undetermined duration. Tool durations include their own preparation
and waiting. Pure reasoning time was not measured independently.
