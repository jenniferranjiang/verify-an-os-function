From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import KMutexObtain_goal.
From CRTOS_Verify.VC.mutex Require Import KMutexObtain_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
Local Open Scope sac.

Lemma proof_of_KMutexObtain_entail_wit_1_split_goal_1 : KMutexObtain_entail_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexObtain_entail_wit_1 : KMutexObtain_entail_wit_1.
Proof. Admitted.

Lemma proof_of_KMutexObtain_entail_wit_2_split_goal_1 : KMutexObtain_entail_wit_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of_KMutexObtain_entail_wit_2_split_goal_2 : KMutexObtain_entail_wit_2_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  assert (Hmiss : mutex_delete_find_id (mutex_delete_query_id id)
                    (os_mutexes current) = None).
  { unfold mutex_delete_query_id.
    set (qid := unsigned_last_nbits id 16) in *.
    unfold idmanager_query, mutex_manager, id_in_ids in PreH4.
    cbn [idlist] in PreH4.
    destruct (in_dec Z.eq_dec qid (map mutex_id (os_mutexes current)))
      as [Hin | Hnot]; [discriminate|].
    revert Hnot.
    induction (os_mutexes current) as [|m ms IH]; intro Hnot.
    - reflexivity.
    - cbn [map mutex_delete_find_id] in *.
      destruct (Z.eq_dec (mutex_id m) qid) as [Heq | Hneq].
      + exfalso. apply Hnot. left. exact Heq.
      + apply IH. intro Hin. apply Hnot. right. exact Hin. }
  unfold abs_kmutex_obtain, if_else in PreH16.
  prog_nf in PreH16.
  apply safeExec_choice_r in PreH16.
  prog_nf in PreH16.
  apply safeExec_testst_bind in PreH16; [|intros; lia].
  prog_nf in PreH16.
  destruct PreH16 as [states [Hseen Hwp]].
  change (forall st, states st <-> Crtos_RTrans before st) in Hseen.
  assert (Hlookup : MonadErr.nrm (task_atomic_cmd (abs_mutex_lookup_locked id))
      states None (Crtos_RTrans current)).
  { eapply task_atomic_cmd_intro with (before := current).
    - apply (proj2 (Hseen current)); exact PreH6.
    - exact PreH7.
    - split; [reflexivity|exact Hmiss]. }
  unfold safe in Hwp.
  rewrite MonadErrHoare.wp_bind in Hwp.
  destruct Hwp as [_ Hpost].
  specialize (Hpost None (Crtos_RTrans current) Hlookup).
  exists (Crtos_RTrans current).
  split; [unfold LastSeen; reflexivity|].
  exact Hpost.
Qed.

Lemma proof_of_KMutexObtain_entail_wit_2_split_goal_spatial : KMutexObtain_entail_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic
    (derivable1_wand_elim2
      (store_idmanager (mutex_manager_stable (os_mutex_stable sg))
         (mutex_manager (os_mutexes current)) (&("k_mutex_id_manager")))
      (os_inv sg current)).
  cancel.
Qed.

Lemma proof_of_KMutexObtain_entail_wit_2 : KMutexObtain_entail_wit_2.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexObtain_entail_wit_2_split_goal_spatial.
  - Goal_apply proof_of_KMutexObtain_entail_wit_2_split_goal_2.
Qed.

Lemma proof_of_KMutexObtain_entail_wit_3 : KMutexObtain_entail_wit_3.
Proof. Admitted.

Lemma proof_of_KMutexObtain_entail_wit_4_split_goal_1 : KMutexObtain_entail_wit_4_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexObtain_entail_wit_4_split_goal_2 : KMutexObtain_entail_wit_4_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexObtain_entail_wit_4_split_goal_3 : KMutexObtain_entail_wit_4_split_goal_3.
Proof. Abort.

Lemma proof_of_KMutexObtain_entail_wit_4 : KMutexObtain_entail_wit_4.
Proof. Admitted.

Lemma proof_of_KMutexObtain_return_wit_3 : KMutexObtain_return_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial.
  - cancel.
  - split_pures. dump_pre_spatial.
    unfold abs_kmutex_obtain, if_else in PreH9.
    prog_nf in PreH9.
    apply safeExec_choice_l in PreH9.
    prog_nf in PreH9.
    apply safeExec_testst_bind in PreH9; [|intros; lia].
    exact PreH9.
Qed.

Lemma proof_of_KMutexObtain_partial_solve_wit_3_pure_split_goal_1 : KMutexObtain_partial_solve_wit_3_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexObtain_partial_solve_wit_3_pure_split_goal_2 : KMutexObtain_partial_solve_wit_3_pure_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexObtain_partial_solve_wit_3_pure : KMutexObtain_partial_solve_wit_3_pure.
Proof. Admitted.

Lemma proof_of_KMutexObtain_which_implies_wit_1_split_goal_1 : KMutexObtain_which_implies_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexObtain_which_implies_wit_1_split_goal_spatial : KMutexObtain_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexObtain_which_implies_wit_1 : KMutexObtain_which_implies_wit_1.
Proof. Admitted.

