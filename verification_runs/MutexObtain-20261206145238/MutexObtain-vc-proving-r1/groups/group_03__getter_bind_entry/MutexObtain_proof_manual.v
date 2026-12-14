From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexObtain_goal.
From CRTOS_Verify.VC.mutex Require Import MutexObtain_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
Require Import CRTOS_Verify.VC.mutex.MutexObtain_lib.
Local Open Scope sac.

Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_1_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc : _MutexObtain_entail_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_2_null_split_goal_1 : _MutexObtain_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_2_null : _MutexObtain_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_3_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc : _MutexObtain_entail_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_4_null_split_goal_1 : _MutexObtain_entail_wit_4_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_4_null : _MutexObtain_entail_wit_4_null.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_5_nonnull_oc : _MutexObtain_entail_wit_5_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try solve [auto].
    unfold safeExec, safe in PreH1.
    destruct PreH1 as [states [Hseen Hwp]].
    apply (proj1 (MonadErrHoare.wp_ret _ _ states)) in Hwp.
    unfold mutex_obtain_get_post in Hwp.
    destruct Hwp as [states' [Heq Hsafe]].
    subst states'. exists states. auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc : _MutexObtain_entail_wit_6_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc : _MutexObtain_entail_wit_6_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc : _MutexObtain_entail_wit_6_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_7_nonnull_oc : _MutexObtain_entail_wit_7_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof PreH10 as Hexec.
  unfold safeExec, safe in Hexec.
  destruct Hexec as [states [Hseen Hwp]].
  unfold mutex_obtain_after_get in Hwp.
  prog_nf in Hwp.
  apply (proj1 (MonadErrHoare.wp_bind _ _ _ states)) in Hwp.
  apply (proj1 (MonadErrHoare.wp_assertS _ _ states)) in Hwp.
  destruct Hwp as [Hentry _].
  unfold LastSeen in Hseen.
  specialize (Hentry current (proj2 (Hseen current) PreH1) PreH2).
  prop_apply_p Hentry.
  Intros_p Hfacts.
  clear Hentry.
  destruct Hfacts as [Hpresent [[desc Hdesc] _]].
  unfold mutex_present in Hpresent.
  destruct Hpresent as [original Hfind].
  assert (Haddr : mutex = mutex_addr original).
  {
    revert Hfind.
    induction (os_mutexes current) as [|m rest IH]; simpl; [discriminate|].
    destruct (Z.eq_dec (mutex_addr m) mutex) as [Heq|Hne].
    - intros H. inversion H; subst. reflexivity.
    - exact IH.
  }
  Exists current original desc.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc : _MutexObtain_entail_wit_8_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_9_nonnull_oc : _MutexObtain_entail_wit_9_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_10_nonnull_oc : _MutexObtain_entail_wit_10_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc : _MutexObtain_entail_wit_11_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_5.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_6.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc : _MutexObtain_entail_wit_12_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_13_nonnull_oc : _MutexObtain_entail_wit_13_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_14_1_nonnull_oc : _MutexObtain_entail_wit_14_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_14_2_nonnull_oc : _MutexObtain_entail_wit_14_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_15_1_nonnull_oc : _MutexObtain_entail_wit_15_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_15_2_nonnull_oc : _MutexObtain_entail_wit_15_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_16_nonnull_oc : _MutexObtain_entail_wit_16_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_17_nonnull_oc : _MutexObtain_entail_wit_17_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc : _MutexObtain_entail_wit_18_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_19_1_nonnull_oc : _MutexObtain_entail_wit_19_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_19_2_nonnull_oc : _MutexObtain_entail_wit_19_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_19_3_nonnull_oc : _MutexObtain_entail_wit_19_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_20_nonnull_oc : _MutexObtain_entail_wit_20_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_21_nonnull_oc : _MutexObtain_entail_wit_21_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc : _MutexObtain_entail_wit_22_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_23_nonnull_oc : _MutexObtain_entail_wit_23_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc : _MutexObtain_entail_wit_24_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_25_nonnull_oc : _MutexObtain_entail_wit_25_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc : _MutexObtain_entail_wit_26_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_27_nonnull_oc : _MutexObtain_entail_wit_27_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_1_nonnull_oc : _MutexObtain_return_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_2_nonnull_oc : _MutexObtain_return_wit_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_3_nonnull_oc : _MutexObtain_return_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_4_nonnull_oc : _MutexObtain_return_wit_4_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_7_nonnull_oc : _MutexObtain_return_wit_7_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_8_nonnull_oc : _MutexObtain_return_wit_8_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_9_null_split_goal_1 : _MutexObtain_return_wit_9_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_return_wit_9_null : _MutexObtain_return_wit_9_null.
Proof. Admitted.

Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold safeExec, safe in PreH9 |- *.
  destruct PreH9 as [states [Hseen Hwp]].
  exists states. split; [exact Hseen|].
  change (MonadErrHoare.weakestpre
    (task <- abs_get_ktask_descriptor ;; mutex_obtain_after_get sg mutex msec task)
    X states) in Hwp.
  apply (proj1 (MonadErrHoare.wp_bind _ _ _ states)) in Hwp.
  revert Hwp.
  apply MonadErrHoare.wp_conseq.
  intros a observed Hafter.
  unfold mutex_obtain_get_post.
  exists observed. split; [reflexivity|exact Hafter].
Qed.

Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial : _MutexObtain_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_1 : _MutexObtain_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial : _MutexObtain_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_2 : _MutexObtain_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial : _MutexObtain_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_3 : _MutexObtain_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial : _MutexObtain_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_5 : _MutexObtain_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial : _MutexObtain_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_6 : _MutexObtain_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial : _MutexObtain_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_8 : _MutexObtain_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial : _MutexObtain_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_9 : _MutexObtain_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial : _MutexObtain_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_10 : _MutexObtain_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial : _MutexObtain_which_implies_wit_11_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_11 : _MutexObtain_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial : _MutexObtain_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_12 : _MutexObtain_which_implies_wit_12.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial : _MutexObtain_which_implies_wit_13_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_13 : _MutexObtain_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_1 : _MutexObtain_which_implies_wit_15_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial : _MutexObtain_which_implies_wit_15_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_15 : _MutexObtain_which_implies_wit_15.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial : _MutexObtain_which_implies_wit_16_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_16 : _MutexObtain_which_implies_wit_16.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial : _MutexObtain_which_implies_wit_17_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_17 : _MutexObtain_which_implies_wit_17.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial : _MutexObtain_which_implies_wit_18_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_18 : _MutexObtain_which_implies_wit_18.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial : _MutexObtain_which_implies_wit_19_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_19 : _MutexObtain_which_implies_wit_19.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial : _MutexObtain_which_implies_wit_20_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_20 : _MutexObtain_which_implies_wit_20.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial : _MutexObtain_which_implies_wit_21_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_21 : _MutexObtain_which_implies_wit_21.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial : _MutexObtain_which_implies_wit_23_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_23 : _MutexObtain_which_implies_wit_23.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial : _MutexObtain_which_implies_wit_24_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_24 : _MutexObtain_which_implies_wit_24.
Proof. Admitted.

Lemma proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic : LinklistSuspend_mutex_ic_entail_mutex_prio_ic.
Proof. Admitted.

