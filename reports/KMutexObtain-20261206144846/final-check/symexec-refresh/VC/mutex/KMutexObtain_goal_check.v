From CRTOS_Verify.VC.mutex Require Import KMutexObtain_goal KMutexObtain_proof_auto KMutexObtain_proof_manual.

Module VC_Correctness : VC_Correct.
  Include KMutexObtain_proof_auto.
  Include KMutexObtain_proof_manual.
End VC_Correctness.
