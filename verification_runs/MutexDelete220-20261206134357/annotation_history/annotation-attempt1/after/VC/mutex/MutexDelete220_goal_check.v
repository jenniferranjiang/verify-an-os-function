From CRTOS_Verify.VC.mutex Require Import MutexDelete220_goal MutexDelete220_proof_auto MutexDelete220_proof_manual.

Module VC_Correctness : VC_Correct.
  Include MutexDelete220_proof_auto.
  Include MutexDelete220_proof_manual.
End VC_Correctness.
