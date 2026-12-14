From CRTOS_Verify.VC.mutex Require Import KMutexAbandon_goal KMutexAbandon_proof_auto KMutexAbandon_proof_manual.

Module VC_Correctness : VC_Correct.
  Include KMutexAbandon_proof_auto.
  Include KMutexAbandon_proof_manual.
End VC_Correctness.
