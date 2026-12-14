From CRTOS_Verify.VC.task Require Import GetKTaskDescriptor220_goal GetKTaskDescriptor220_proof_auto GetKTaskDescriptor220_proof_manual.

Module VC_Correctness : VC_Correct.
  Include GetKTaskDescriptor220_proof_auto.
  Include GetKTaskDescriptor220_proof_manual.
End VC_Correctness.
