From CRTOS_Verify.VC.mutex Require Import MutexObtain_goal MutexObtain_proof_auto MutexObtain_proof_manual.

Module VC_Correctness : VC_Correct.
  Include MutexObtain_proof_auto.
  Include MutexObtain_proof_manual.
End VC_Correctness.
