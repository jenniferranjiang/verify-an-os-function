# Suspend proofs

Three assigned top-level VCs and six active splits passed exact group-check. The proofs recover the invariant from the exstatus cell and wand, preserve the semaphore pending-node witness, and prove that clearing exstatus preserves the running task required by the suspend call. The shared running-suspend postcondition provides the descriptor and its null-or-inactive delay case. The case library seed was not needed for a local lemma.

The exact check took 53.340 seconds including dependencies and compilation. Proof reasoning and edits were not timed separately.
