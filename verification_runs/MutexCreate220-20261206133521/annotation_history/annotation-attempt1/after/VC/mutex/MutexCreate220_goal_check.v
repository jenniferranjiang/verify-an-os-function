From CRTOS_Verify.VC.mutex Require Import MutexCreate220_goal MutexCreate220_proof_auto MutexCreate220_proof_manual.

Module VC_Correctness : VC_Correct.
  Include MutexCreate220_proof_auto.
  Include MutexCreate220_proof_manual.
End VC_Correctness.
