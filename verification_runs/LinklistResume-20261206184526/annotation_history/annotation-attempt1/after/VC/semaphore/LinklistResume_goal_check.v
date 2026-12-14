From CRTOS_Verify.VC.semaphore Require Import LinklistResume_goal LinklistResume_proof_auto LinklistResume_proof_manual.

Module VC_Correctness : VC_Correct.
  Include LinklistResume_proof_auto.
  Include LinklistResume_proof_manual.
End VC_Correctness.
