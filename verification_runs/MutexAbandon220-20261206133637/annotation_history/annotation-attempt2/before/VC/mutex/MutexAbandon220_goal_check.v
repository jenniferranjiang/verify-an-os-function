From CRTOS_Verify.VC.mutex Require Import MutexAbandon220_goal MutexAbandon220_proof_auto MutexAbandon220_proof_manual.

Module VC_Correctness : VC_Correct.
  Include MutexAbandon220_proof_auto.
  Include MutexAbandon220_proof_manual.
End VC_Correctness.
