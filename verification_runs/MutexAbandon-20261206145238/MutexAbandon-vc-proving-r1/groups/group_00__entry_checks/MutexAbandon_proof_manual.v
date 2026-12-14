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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc : _MutexAbandon_entail_wit_1_nonnull_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_2_null_split_goal_1 : _MutexAbandon_entail_wit_2_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_entail_wit_2_null : _MutexAbandon_entail_wit_2_null.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_entail_wit_2_null_split_goal_1.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_3_nonnull_oc : _MutexAbandon_entail_wit_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try solve [assumption | reflexivity].
    destruct PreH1 as [states [Hseen Hsafe]].
    unfold monadesafe_lib.safe, MonadErrHoare.weakestpre in Hsafe.
    destruct Hsafe as [_ Hret].
    specialize (Hret retval states ltac:(split; reflexivity)).
    destruct Hret as [states' [Heq Hafter]].
    subst states'. exists states; split; assumption.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_4_nonnull_oc : _MutexAbandon_entail_wit_4_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_abandon_after_get in PreH6.
  prog_nf in PreH6.
  pose proof (monadesafe_lib.safeExec_assertS_seq _ _ _ _ PreH6) as
    (states & [Hentry Hseen] & Hcont).
  unfold LastSeen in Hseen.
  unfold mutex_runtime_entry in Hentry.
  specialize (Hentry current (proj2 (Hseen current) PreH1) PreH2).
  prop_apply_p Hentry.
  Intros_p Hpresent.
  destruct Hpresent as [[original Hfind] _].
  Exists current original.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption.
    remember (os_mutexes current) as objects in Hfind.
    clear Heqobjects.
    induction objects as [|m rest IH]; simpl in Hfind; [discriminate |].
    destruct (Z.eq_dec (mutex_addr m) mutex) as [Heq|Hneq].
    + inversion Hfind; subst; reflexivity.
    + apply IH; exact Hfind.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc : _MutexAbandon_entail_wit_5_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc : _MutexAbandon_entail_wit_6_1_nonnull_oc.
Proof. Admitted.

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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  change (monadesafe_lib.safeExec (LastSeen before)
            (Monad.bind abs_get_ktask_descriptor (mutex_abandon_after_get sg mutex)) X)
    in PreH6.
  destruct PreH6 as [states [Hseen Hsafe]].
  unfold monadesafe_lib.safe in Hsafe.
  rewrite MonadErrHoare.wp_bind in Hsafe.
  exists states; split; [exact Hseen |].
  unfold monadesafe_lib.safe, MonadErrHoare.weakestpre.
  sets_unfold.
  split.
  - eapply MonadErrHoare.wp_spec_err; exact Hsafe.
  - intros task states' Hstep.
    unfold mutex_abandon_get_post.
    exists states'; split; [reflexivity |].
    destruct Hsafe as [_ Hpost]. exact (Hpost task states' Hstep).
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure.
Proof. Admitted.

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
Proof. Admitted.

