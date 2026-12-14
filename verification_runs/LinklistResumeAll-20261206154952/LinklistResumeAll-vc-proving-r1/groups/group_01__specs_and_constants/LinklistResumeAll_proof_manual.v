From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import LinklistResumeAll_goal.
From CRTOS_Verify.VC.mutex Require Import LinklistResumeAll_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.LinklistResumeAll_lib.
Local Open Scope sac.

Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold NULL_PTR; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc : LinklistResumeAll_entail_wit_1_published_waiters_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1 : LinklistResumeAll_entail_wit_2_null_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold NULL_PTR; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc : LinklistResumeAll_entail_wit_2_null_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold NULL_PTR; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc : LinklistResumeAll_entail_wit_3_mutex_waiters_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc : LinklistResumeAll_entail_wit_4_published_waiters_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc : LinklistResumeAll_entail_wit_5_mutex_waiters_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_6_live : LinklistResumeAll_entail_wit_6_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_7_live : LinklistResumeAll_entail_wit_7_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_8_live : LinklistResumeAll_entail_wit_8_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_9_live : LinklistResumeAll_entail_wit_9_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_10_live : LinklistResumeAll_entail_wit_10_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_11_live : LinklistResumeAll_entail_wit_11_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_return_wit_1_live : LinklistResumeAll_return_wit_1_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_return_wit_2_live : LinklistResumeAll_return_wit_2_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1 : LinklistResumeAll_return_wit_3_null_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold INVALID; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc : LinklistResumeAll_return_wit_3_null_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure : LinklistResumeAll_partial_solve_wit_15_live_pure.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure : LinklistResumeAll_partial_solve_wit_16_live_pure.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_1 : LinklistResumeAll_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_2 : LinklistResumeAll_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial : LinklistResumeAll_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_5 : LinklistResumeAll_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial : LinklistResumeAll_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_6 : LinklistResumeAll_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_7 : LinklistResumeAll_which_implies_wit_7.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_8 : LinklistResumeAll_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial : LinklistResumeAll_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_9 : LinklistResumeAll_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial : LinklistResumeAll_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_10 : LinklistResumeAll_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial : LinklistResumeAll_which_implies_wit_11_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_11 : LinklistResumeAll_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial : LinklistResumeAll_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_12 : LinklistResumeAll_which_implies_wit_12.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_13 : LinklistResumeAll_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_14 : LinklistResumeAll_which_implies_wit_14.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial : LinklistResumeAll_which_implies_wit_17_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_17 : LinklistResumeAll_which_implies_wit_17.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial : LinklistResumeAll_which_implies_wit_18_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_18 : LinklistResumeAll_which_implies_wit_18.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before (ResumeMutex p) X.
  split_pure_spatial.
  - cancel (OutsideCritical sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    elim_emp. cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : get_task_with_idnode_success sg before id task |- _ =>
    prop_apply_p (task_id_lookup_unique__specs_and_constants sg before id task H)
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

