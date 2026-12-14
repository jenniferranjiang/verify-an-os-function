From CRTOS_Verify.VC.task Require Import GetKTaskDescriptor_goal GetKTaskDescriptor_proof_auto GetKTaskDescriptor_proof_manual.

Module VC_Correctness : VC_Correct.
  Include GetKTaskDescriptor_proof_auto.
  Include GetKTaskDescriptor_proof_manual.
End VC_Correctness.
