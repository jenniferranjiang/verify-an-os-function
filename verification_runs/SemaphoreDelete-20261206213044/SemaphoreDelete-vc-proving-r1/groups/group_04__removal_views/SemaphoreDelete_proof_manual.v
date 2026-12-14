From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreDelete_goal.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreDelete_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.semaphore.SemaphoreDelete_lib.
Local Open Scope sac.

Lemma proof_of__SemaphoreDelete_entail_wit_2_split_goal_1 : _SemaphoreDelete_entail_wit_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_2 : _SemaphoreDelete_entail_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_1 : _SemaphoreDelete_entail_wit_3_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_2 : _SemaphoreDelete_entail_wit_3_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial : _SemaphoreDelete_entail_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_3 : _SemaphoreDelete_entail_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_4_1 : _SemaphoreDelete_entail_wit_4_1.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_4_2 : _SemaphoreDelete_entail_wit_4_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_1 : _SemaphoreDelete_entail_wit_5_1.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_2 : _SemaphoreDelete_entail_wit_5_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_3 : _SemaphoreDelete_entail_wit_5_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_4 : _SemaphoreDelete_entail_wit_5_4.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_return_wit_2 : _SemaphoreDelete_return_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_return_wit_3 : _SemaphoreDelete_return_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure : _SemaphoreDelete_partial_solve_wit_11_pure.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply CNotation.addr_of_LE_var_not_zero.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure : _SemaphoreDelete_partial_solve_wit_18_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply CNotation.addr_of_LE_var_not_zero.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure : _SemaphoreDelete_partial_solve_wit_19_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_1_split_goal_1 : _SemaphoreDelete_which_implies_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_1 : _SemaphoreDelete_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1 : _SemaphoreDelete_which_implies_wit_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial : _SemaphoreDelete_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2 : _SemaphoreDelete_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_3 : _SemaphoreDelete_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial : _SemaphoreDelete_which_implies_wit_4_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_4 : _SemaphoreDelete_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1 : _SemaphoreDelete_which_implies_wit_5_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial : _SemaphoreDelete_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5 : _SemaphoreDelete_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial : _SemaphoreDelete_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_6 : _SemaphoreDelete_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial : _SemaphoreDelete_which_implies_wit_7_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_7 : _SemaphoreDelete_which_implies_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_8 : _SemaphoreDelete_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1 : _SemaphoreDelete_which_implies_wit_9_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold delete_manager_frame. Intros_p Hcontext.
  dump_pre_spatial. exact Hcontext.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial : _SemaphoreDelete_which_implies_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold delete_manager_frame. Intros_p Hcontext.
  unfold semaphore_context in Hcontext.
  destruct Hcontext as [_ [_ [_ [_ [_ Hhead]]]]].
  rewrite PreH1, map_app. cbn [map].
  unfold semaphore_link_node at 2.
  rewrite PreH2, Hhead.
  cancel.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9 : _SemaphoreDelete_which_implies_wit_9.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial : _SemaphoreDelete_which_implies_wit_10_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply retired_to_raw__retired_raw.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_10 : _SemaphoreDelete_which_implies_wit_10.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial.
Qed.

