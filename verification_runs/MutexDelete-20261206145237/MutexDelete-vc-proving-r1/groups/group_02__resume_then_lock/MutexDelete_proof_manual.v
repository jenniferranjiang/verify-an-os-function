From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexDelete_goal.
From CRTOS_Verify.VC.mutex Require Import MutexDelete_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.MutexDelete_lib.
Local Open Scope sac.

Lemma proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1 : _MutexDelete_entail_wit_1_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_entail_wit_1_nonnull_oc : _MutexDelete_entail_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_2_null_split_goal_1 : _MutexDelete_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_entail_wit_2_null : _MutexDelete_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_3_nonnull_oc : _MutexDelete_entail_wit_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists (fun (_ : Z) states => safe states (mutex_delete_after_resume sg mutex) X).
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + change (safeExec (LastSeen before)
        (_ <- abs_linklist_resume_all sg mutex ;; mutex_delete_after_resume sg mutex) X) in PreH4.
      destruct PreH4 as [states [Hseen Hsafe]].
      exists states. split; [exact Hseen |].
      unfold safe in Hsafe. now rewrite MonadErrHoare.wp_bind in Hsafe.
    + intros seen rc [states [Hseen Hsafe]].
      exists states. split; [exact Hseen |].
      unfold safe, MonadErrHoare.weakestpre in Hsafe.
      destruct Hsafe as [_ Hret].
      apply (Hret rc states). split; reflexivity.
Qed.

Lemma proof_of__MutexDelete_entail_wit_4_nonnull_oc : _MutexDelete_entail_wit_4_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; eauto.
Qed.

Lemma proof_of__MutexDelete_entail_wit_5_nonnull_oc : _MutexDelete_entail_wit_5_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof PreH5 as [states [Hseen Hsafe]].
  unfold mutex_delete_after_resume, safe in Hsafe.
  rewrite MonadErrHoare.wp_bind in Hsafe.
  pose proof (MonadErrHoare.wp_spec_err _ _ _ Hsafe) as Hnoerr.
  change (~ ~ mutex_detach_entry_condition sg mutex states) in Hnoerr.
  assert (Hentry : mutex_detach_entry_condition sg mutex states).
  { apply Classical_Prop.NNPP. exact Hnoerr. }
  assert (Hin : states current).
  { apply (proj2 (Hseen current)). exact PreH1. }
  prop_apply_p (Hentry current Hin PreH2).
  Intros_p Hfound.
  destruct Hfound as [original [Hfind Hempty]].
  assert (Hparts : exists prefix suffix,
      os_mutexes current = prefix ++ original :: suffix /\ mutex_addr original = mutex).
  { revert Hfind.
    induction (os_mutexes current) as [|m rest IH]; simpl; intros Hfind.
    - discriminate.
    - destruct (Z.eq_dec (mutex_addr m) mutex) as [Heq|Hneq].
      + inversion Hfind; subst. exists nil, rest. auto.
      + destruct (IH Hfind) as [prefix [suffix [Hrest Haddr]]].
        exists (m :: prefix), suffix. simpl. rewrite Hrest. auto. }
  destruct Hparts as [prefix [suffix [Hparts Haddr]]].
  Exists current original prefix suffix.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; eauto.
Qed.

Lemma proof_of__MutexDelete_entail_wit_6_1_nonnull_oc : _MutexDelete_entail_wit_6_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_6_2_nonnull_oc : _MutexDelete_entail_wit_6_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_1 : _MutexDelete_which_implies_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_2 : _MutexDelete_which_implies_wit_1_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_3 : _MutexDelete_which_implies_wit_1_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_4 : _MutexDelete_which_implies_wit_1_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial : _MutexDelete_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1 : _MutexDelete_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial : _MutexDelete_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_2 : _MutexDelete_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before (ResumeMutex p) X.
  cbn [resume_all_queue_head].
  unfold abs_linklist_resume_all.
  split_pure_spatial.
  - cancel (OutsideCritical sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    Intros after.
    Exists after.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; assumption.
  - split_pures; dump_pre_spatial; eauto.
Qed.

