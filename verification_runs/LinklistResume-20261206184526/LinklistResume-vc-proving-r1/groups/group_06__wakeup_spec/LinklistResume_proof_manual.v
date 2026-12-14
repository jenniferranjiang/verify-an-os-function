From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.semaphore Require Import LinklistResume_goal.
From CRTOS_Verify.VC.semaphore Require Import LinklistResume_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.pendlist.LinklistResume.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreAbandon.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreObtain.
Require Import CRTOS_Verify.lib.mutex.MutexDeleteState.
Require Import CRTOS_Verify.VC.semaphore.LinklistResume_lib.
Local Open Scope sac.

Lemma proof_of_LinklistResume_entail_wit_1_general_ic_split_goal_1 : LinklistResume_entail_wit_1_general_ic_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResume_entail_wit_1_general_ic : LinklistResume_entail_wit_1_general_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_entail_wit_2_null_ic_split_goal_1 : LinklistResume_entail_wit_2_null_ic_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResume_entail_wit_2_null_ic : LinklistResume_entail_wit_2_null_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1 : LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResume_entail_wit_3_mutex_head_ic : LinklistResume_entail_wit_3_mutex_head_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1 : LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResume_entail_wit_4_semaphore_head_ic : LinklistResume_entail_wit_4_semaphore_head_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_return_wit_1_general_ic : LinklistResume_return_wit_1_general_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_return_wit_2_mutex_head_ic : LinklistResume_return_wit_2_mutex_head_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_return_wit_3_semaphore_head_ic : LinklistResume_return_wit_3_semaphore_head_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_return_wit_4_null_ic_split_goal_1 : LinklistResume_return_wit_4_null_ic_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResume_return_wit_4_null_ic : LinklistResume_return_wit_4_null_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_1_split_goal_1 : LinklistResume_which_implies_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResume_which_implies_wit_1 : LinklistResume_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_2 : LinklistResume_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_3 : LinklistResume_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_4 : LinklistResume_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial : LinklistResume_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResume_which_implies_wit_8 : LinklistResume_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial : LinklistResume_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResume_which_implies_wit_9 : LinklistResume_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial : LinklistResume_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResume_which_implies_wit_10 : LinklistResume_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_11 : LinklistResume_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_12 : LinklistResume_which_implies_wit_12.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_13 : LinklistResume_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial : LinklistResume_which_implies_wit_17_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResume_which_implies_wit_17 : LinklistResume_which_implies_wit_17.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial : LinklistResume_which_implies_wit_18_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResume_which_implies_wit_18 : LinklistResume_which_implies_wit_18.
Proof. Admitted.

Lemma proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial : LinklistResume_which_implies_wit_19_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResume_which_implies_wit_19 : LinklistResume_which_implies_wit_19.
Proof. Admitted.

Lemma proof_of_LinklistResume_general_ic_entail_semaphore_head_ic : LinklistResume_general_ic_entail_semaphore_head_ic.
Proof. Admitted.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof. Admitted.

Lemma proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : get_task_with_idnode_success sg before id task |- _ =>
    prop_apply_p (task_id_lookup_unique__wakeup_spec sg before id task H)
  end.
  Intros_p Hunique.
  Exists sg before.
  split_pure_spatial.
  - cancel (os_inv sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    elim_emp.
    Split.
    + Intros actual actual_desc after.
      match goal with
      | H : get_task_with_idnode_success sg before id actual |- _ =>
        specialize (Hunique _ H); subst actual
      end.
      assert (actual_desc = desc) by congruence.
      subst actual_desc. contradiction.
    + Intros actual actual_desc after.
      match goal with
      | H : get_task_with_idnode_success sg before id actual |- _ =>
        specialize (Hunique _ H); subst actual
      end.
      assert (actual_desc = desc) by congruence.
      subst actual_desc.
      Exists after.
      split_pure_spatial; [cancel | split_pures; dump_pre_spatial; assumption].
  - dump_pre_spatial. assumption.
Qed.

