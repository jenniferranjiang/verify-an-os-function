From CRTOS_Verify.VC.mutex Require Import MutexAbandon_goal MutexAbandon_proof_auto MutexAbandon_proof_manual.

Module VC_Correctness : VC_Correct.
  Include MutexAbandon_proof_auto.
  Include MutexAbandon_proof_manual.
End VC_Correctness.
