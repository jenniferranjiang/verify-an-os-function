From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexAbandon_goal.
From CRTOS_Verify.VC.mutex Require Import MutexAbandon_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
Require Import CRTOS_Verify.VC.mutex.MutexAbandon_lib.
Local Open Scope sac.

Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc : _MutexAbandon_entail_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_2_null_split_goal_1 : _MutexAbandon_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_2_null : _MutexAbandon_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_3_nonnull_oc : _MutexAbandon_entail_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_4_nonnull_oc : _MutexAbandon_entail_wit_4_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc : _MutexAbandon_entail_wit_5_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc : _MutexAbandon_entail_wit_6_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after. split_pure_spatial.
  - subst mutex. cancel.
  - split_pures; dump_pre_spatial; try reflexivity; try exact I.
    eapply schedule__wake_transition; try eassumption.
    apply (wake_step__wake_transition mutex cached held original waiter rest desc after); try assumption.
    unfold mutex_pending_head. rewrite <- PreH18. exact PreH2.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc : _MutexAbandon_entail_wit_6_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc : _MutexAbandon_entail_wit_6_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_return_wit_1_nonnull_oc : _MutexAbandon_return_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_return_wit_2_nonnull_oc : _MutexAbandon_return_wit_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_return_wit_3_nonnull_oc : _MutexAbandon_return_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_return_wit_4_null_split_goal_1 : _MutexAbandon_return_wit_4_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_return_wit_4_null : _MutexAbandon_return_wit_4_null.
Proof. Admitted.

Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : mutex_addr ?m = ?p |- _ =>
      prop_apply_p (valid_store_ptr (&("mutex")) (mutex_addr m));
      Intros_p Hvalid; rewrite <- H
  end.
  dump_pre_spatial.
  apply pending_head_nonzero__wake_transition.
  destruct Hvalid as [_ [Hlo _]]. exact Hlo.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. congruence.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold linklist_pending_nodes. right. left.
  eexists (mutex_runtime_fields original (mutex_value original) 1 waiter (tsmCurPrio (tdSchedMember desc))).
  cbn [mutex_runtime_fields].
  split.
  - unfold mutex_abandon_write, mutex_runtime_write. simpl os_mutexes.
    exact (proj1 (update_found__wake_transition mutex (os_mutexes held) original
      (fun m => mutex_runtime_fields m (mutex_value original) 1 waiter
        (tsmCurPrio (tdSchedMember desc))) (fun m => m) PreH19)).
  - split.
    + change (mutex_pending_head mutex = mutex_pending_head (mutex_addr original)).
      rewrite PreH20. reflexivity.
    + reflexivity.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial : _MutexAbandon_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_1 : _MutexAbandon_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial : _MutexAbandon_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_3 : _MutexAbandon_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_4 : _MutexAbandon_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial : _MutexAbandon_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_5 : _MutexAbandon_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial : _MutexAbandon_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_6 : _MutexAbandon_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial : _MutexAbandon_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_8 : _MutexAbandon_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial : _MutexAbandon_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_9 : _MutexAbandon_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_10 : _MutexAbandon_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial : _MutexAbandon_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_12 : _MutexAbandon_which_implies_wit_12.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial : _MutexAbandon_which_implies_wit_13_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_13 : _MutexAbandon_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial : _MutexAbandon_which_implies_wit_15_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_15 : _MutexAbandon_which_implies_wit_15.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_1 : _MutexAbandon_which_implies_wit_16_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial : _MutexAbandon_which_implies_wit_16_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_16 : _MutexAbandon_which_implies_wit_16.
Proof. Admitted.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before waiting.
  split_pure_spatial.
  - cancel (os_inv sg before).
    Intros_r retval.
    apply derivable1_wand_sepcon_adjoint.
    Intros after_2.
    Exists after_2.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; assumption.
  - split_pures; dump_pre_spatial; assumption.
Qed.

