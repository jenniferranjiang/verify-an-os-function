From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import KMutexAbandon_goal.
From CRTOS_Verify.VC.mutex Require Import KMutexAbandon_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
Local Open Scope sac.

Lemma proof_of_KMutexAbandon_entail_wit_1_split_goal_1 : KMutexAbandon_entail_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_1 : KMutexAbandon_entail_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexAbandon_entail_wit_1_split_goal_1.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_1 : KMutexAbandon_entail_wit_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_2 : KMutexAbandon_entail_wit_2_split_goal_2.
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
  unfold abs_kmutex_abandon, if_else in PreH14.
  prog_nf in PreH14.
  apply safeExec_choice_r in PreH14.
  prog_nf in PreH14.
  apply safeExec_testst_bind in PreH14; [|intros; lia].
  prog_nf in PreH14.
  destruct PreH14 as [states [Hseen Hwp]].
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

Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial : KMutexAbandon_entail_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic
    (derivable1_wand_elim2
      (store_idmanager (mutex_manager_stable (os_mutex_stable sg))
         (mutex_manager (os_mutexes current)) (&("k_mutex_id_manager")))
      (os_inv sg current)).
  cancel.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_2 : KMutexAbandon_entail_wit_2.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial.
  - Goal_apply proof_of_KMutexAbandon_entail_wit_2_split_goal_2.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_3 : KMutexAbandon_entail_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  set (q := unsigned_last_nbits id 16) in *.
  set (sm := mutex_manager_stable (os_mutex_stable sg)) in *.
  set (mgr := mutex_manager (os_mutexes current)) in *.
  assert (Hlookup : (store_idmanager_found sm mgr (&("k_mutex_id_manager")) retval q |--
    “ In (Build_IdNodeAbs q retval) (List.concat (idbuckets mgr)) /\ NoDup (idlist mgr) ”)%sac).
  {
    unfold store_idmanager_found.
    Intros bytes prefix suffix bucket.
    dump_pre_spatial.
    match goal with H : 0 <= q < _ /\ _ |- _ =>
      destruct H as [_ [_ [Hb [Heq Hsplit]]]]
    end.
    destruct Hb as [Hhoff [Hlen [Hlist _]]].
    split.
    - apply in_concat. exists bucket. split.
      + rewrite Heq. apply Znth_In_Zlength.
        rewrite Hlen. apply Z.mod_pos_bound. exact Hhoff.
      + rewrite Hsplit. apply in_or_app. right. simpl. auto.
    - exact (proj2 Hlist).
  }
  prop_apply_p Hlookup. Intros_p Hfound.
  destruct Hfound as [Hnode Hids].
  unfold mgr, mutex_manager in Hnode. cbn [idbuckets] in Hnode.
  apply in_concat in Hnode.
  destruct Hnode as [bucket [Hbin Hnode]].
  apply in_map_iff in Hbin. destruct Hbin as [i [<- _]].
  apply in_map_iff in Hnode. destruct Hnode as [m [Hnode Hmin]].
  apply filter_In in Hmin. destruct Hmin as [Hmin _].
  assert (Hid : mutex_id m = q).
  { exact (f_equal idnode_id Hnode). }
  assert (Haddr : idnode_addr (mutex_idnode m) = retval).
  { exact (f_equal idnode_addr Hnode). }
  change (NoDup (map mutex_id (os_mutexes current))) in Hids.
  assert (Hfind : forall ms, In m ms -> NoDup (map mutex_id ms) ->
    mutex_delete_find_id q ms = Some m).
  {
    intros ms. induction ms as [|a ms IH]; intros Hmem Hnd; simpl in Hmem; [contradiction|].
    simpl. inversion Hnd as [|? ? Hnot Hnd']; subst.
    destruct (Z.eq_dec (mutex_id a) q) as [Heq|Hne].
    - destruct Hmem as [<-|Hmem]; [reflexivity|].
      exfalso. apply Hnot. rewrite Heq, <- Hid. apply in_map. exact Hmem.
    - destruct Hmem as [<-|Hmem]; [contradiction|].
      apply IH; assumption.
  }
  pose proof (Hfind _ Hmin Hids) as Hselected.
  assert (Hsegment : (forall wait ms x px y py,
    In m ms ->
    DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ms)
    |-- “ addr_aligned (mutex_addr m) ALIGN_SIZE ”)%sac).
  {
    intros wait ms. induction ms as [|a ms IH]; intros x px y py Hmem; simpl in Hmem; [contradiction|].
    cbn [map DLL.dllseg]. Intros z.
    destruct Hmem as [Heq|Hmem].
    - subst a. cbn [mutex_link_node]. unfold store_mutex. Intros.
      dump_pre_spatial. unfold ALIGN_SIZE. tauto.
    - fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms)).
      prop_apply_p (IH z x y py Hmem). Intros_p Halign.
      dump_pre_spatial. exact Halign.
  }
  assert (Hglobal : (os_inv sg current |-- “ addr_aligned (mutex_addr m) ALIGN_SIZE ”)%sac).
  {
    unfold os_inv, mutex_inv. Intros.
    unfold DLL.store_dll at 1.
    Intros x px.
    prop_apply_p (Hsegment (pure_suspend_sched_link (task_desc_map (os_tasks current))) (os_mutexes current) x (mutex_list_head (os_mutex_stable sg))
      (mutex_list_head (os_mutex_stable sg)) px Hmin).
    Intros_p Halign. dump_pre_spatial. exact Halign.
  }
  sep_apply_l_atomic (store_idmanager_found_store_idmanager sm mgr (&("k_mutex_id_manager")) retval q).
  sep_apply_l_atomic (derivable1_wand_elim2 (store_idmanager sm mgr (&("k_mutex_id_manager"))) (os_inv sg current)).
  prop_apply_p Hglobal. Intros_p Halign.
  unfold mutex_idnode in Haddr. cbn [idnode_addr] in Haddr.
  rewrite (proj1 (mutex_field_offset_axiom _ Halign)) in Haddr.
  Exists m.
  split_pure_spatial; [cancel|].
  split_pures; dump_pre_spatial; try assumption; try reflexivity; congruence.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_1 : KMutexAbandon_entail_wit_4_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_2 : KMutexAbandon_entail_wit_4_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite <- PreH1.
  unfold abs_kmutex_abandon in PreH11 at 1.
  prog_nf in PreH11.
  unfold if_else in PreH11 at 1.
  prog_nf in PreH11.
  safe_choice_r PreH11.
  all: try solve [intros; lia].
  unfold monadesafe_lib.safeExec, monadesafe_lib.safe in *.
  destruct PreH11 as [states [Hstates Hwp]].
  rewrite MonadErrHoare.wp_bind in Hwp.
  change (MonadErrHoare.weakestpre (task_atomic_cmd (abs_mutex_lookup_locked id))
    (fun found => MonadErrHoare.weakestpre
      (match found with None => ret (-KERROR) | Some p => abs_mutex_abandon sg p end) X)
    states) in Hwp.
  destruct Hwp as [_ Hwp].
  exists (Crtos_RTrans current). split.
  - unfold LastSeen. reflexivity.
  - specialize (Hwp (Some (mutex_addr found)) (Crtos_RTrans current)).
    rewrite PreH6. apply Hwp.
    eapply task_atomic_cmd_intro with (before := current).
    + unfold LastSeen in Hstates. apply (proj2 (Hstates current)). exact PreH9.
    + exact PreH10.
    + change (current = current /\ exists m,
        mutex_delete_find_id (mutex_delete_query_id id) (os_mutexes current) = Some m /\
        mutex_addr found = mutex_addr m).
      split; [reflexivity|]. exists found. split; [exact PreH8|reflexivity].
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_3 : KMutexAbandon_entail_wit_4_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite <- PreH1.
  unfold NULL_PTR. exact PreH4.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_4 : KMutexAbandon_entail_wit_4.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexAbandon_entail_wit_4_split_goal_2.
  - Goal_apply proof_of_KMutexAbandon_entail_wit_4_split_goal_3.
Qed.

Lemma proof_of_KMutexAbandon_return_wit_3 : KMutexAbandon_return_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial.
  - cancel.
  - split_pures. dump_pre_spatial.
    unfold abs_kmutex_abandon, if_else in PreH7.
    prog_nf in PreH7.
    apply safeExec_choice_l in PreH7.
    prog_nf in PreH7.
    apply safeExec_testst_bind in PreH7; [|intros; lia].
    exact PreH7.
Qed.

Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1 : KMutexAbandon_partial_solve_wit_3_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  exact (proj1 (IntLib.unsigned_Lastnbits_range id 16 ltac:(lia))).
Qed.

Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2 : KMutexAbandon_partial_solve_wit_3_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  change (unsigned_last_nbits id 16 < 2 ^ 16).
  exact (proj2 (IntLib.unsigned_Lastnbits_range id 16 ltac:(lia))).
Qed.

Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure : KMutexAbandon_partial_solve_wit_3_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1.
  - Goal_apply proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2.
Qed.

Lemma proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1 : KMutexAbandon_which_implies_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply addr_of_LE_var_not_zero.
Qed.

Lemma proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial : KMutexAbandon_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv.
  Intros_p Hwf.
  unfold mutex_inv.
  Intros_p Hcontext.
  pose proof (proj1 Hcontext) as Hmanager.
  rewrite Hmanager.
  cancel (store_idmanager (mutex_manager_stable (os_mutex_stable sg))
    (mutex_manager (os_mutexes current)) (&("k_mutex_id_manager"))).
  apply_sepcon_adjoint.
  split_pure_spatial.
  - cancel. intros heap Hheap. exact Hheap.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_KMutexAbandon_which_implies_wit_1 : KMutexAbandon_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial.
  - Goal_apply proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1.
Qed.

