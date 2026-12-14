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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv at 1. Intros_p Hwf.
  pose proof (os_wf_context _ _ Hwf) as Hctx.
  assert (Hassign : assign_ptr (os_assign_stable sg) = &("Assign")).
  { unfold os_global_context, assign_context in Hctx. tauto. }
  unfold assign_inv at 1. Intros_p Hassignwf.
  rewrite Hassign.
  rewrite !eval_addr.
  cancel ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr |-> (assignRunningTask (os_assign current))).
  apply_sepcon_adjoint.
  unfold os_inv, assign_inv. rewrite Hassign. rewrite !eval_addr.
  split_pure_spatial.
  - sepcon_assoc_change. cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_GetKTaskDescriptor_which_implies_wit_1 : GetKTaskDescriptor_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial.
Qed.

Lemma proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial : GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_GetKTaskDescriptor_which_implies_wit_2 : GetKTaskDescriptor_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial.
Qed.

