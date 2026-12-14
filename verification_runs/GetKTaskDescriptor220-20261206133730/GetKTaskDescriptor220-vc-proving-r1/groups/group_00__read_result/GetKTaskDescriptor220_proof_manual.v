From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.task Require Import GetKTaskDescriptor220_goal.
From CRTOS_Verify.VC.task Require Import GetKTaskDescriptor220_proof_auto.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.task.GetKTaskDescriptor.
Local Open Scope sac.

Lemma proof_of_GetKTaskDescriptor_return_wit_1 : GetKTaskDescriptor_return_wit_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists current.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial.
    eapply (highstependret_derive abs_get_ktask_descriptor
      (LastSeen before) _ (fun _ => LastSeen current)).
    + intros states Hseen.
      exists (Crtos_RTrans current). split.
      * unfold abs_get_ktask_descriptor, os_atomic_cmd; simpl.
        exists current, current. split.
        -- apply (proj2 (Hseen current)). exact PreH3.
        -- split; [split; reflexivity | reflexivity].
      * unfold LastSeen. reflexivity.
    + exact PreH4.
Qed.

Lemma proof_of_GetKTaskDescriptor_return_wit_2 : GetKTaskDescriptor_return_wit_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists current.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial.
    subst task. rewrite <- PreH1.
    eapply (highstependret_derive abs_get_ktask_descriptor
      (LastSeen before) _ (fun _ => LastSeen current)).
    + intros states Hseen.
      exists (Crtos_RTrans current). split.
      * unfold abs_get_ktask_descriptor, os_atomic_cmd; simpl.
        exists current, current. split.
        -- apply (proj2 (Hseen current)). exact PreH3.
        -- split; [split; reflexivity | reflexivity].
      * unfold LastSeen. reflexivity.
    + exact PreH4.
Qed.

Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1 : GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure : GetKTaskDescriptor_partial_solve_wit_5_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1.
Qed.

Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1 : GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure : GetKTaskDescriptor_partial_solve_wit_6_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1.
Qed.

Lemma proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial : GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of_GetKTaskDescriptor_which_implies_wit_1 : GetKTaskDescriptor_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial : GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of_GetKTaskDescriptor_which_implies_wit_2 : GetKTaskDescriptor_which_implies_wit_2.
Proof. Admitted.

