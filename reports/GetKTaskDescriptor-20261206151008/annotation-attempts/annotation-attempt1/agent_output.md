# Canonical GetKTaskDescriptor annotation

The existing frozen contract and body annotations were reused verbatim. The
getter opens the OS invariant under the existing lock protocol, borrows the
running-task pointer slot and restores the invariant before unlocking. No
case-local predicates or loops are present.

The supplied design check passed with the `absent` case-library policy, and
symexec passed and published all four canonical files. Replacing the old case
stem with its canonical form in memory makes the previous goal, auto, and
goal-check files byte-identical to this generation. The previous run's
post-annotation manual baseline is also byte-identical after the same
substitution. The current auto has 10 native obligations and the manual has 6
parent VCs and 4 split goals for the next proof stage.
