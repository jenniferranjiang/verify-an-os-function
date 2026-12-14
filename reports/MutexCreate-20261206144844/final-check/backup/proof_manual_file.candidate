From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexCreate_goal.
From CRTOS_Verify.VC.mutex Require Import MutexCreate_proof_auto.
Require Import CRTOS_Verify.lib.common.AllocationAddress.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.mutex.KMutexCreate.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec.
Require Import CRTOS_Verify.lib.task.KTaskWakeup.
Import DLL IDNode.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Local Open Scope sac.

Lemma proof_of__MutexCreate_entail_wit_1_1_split_goal_1 : _MutexCreate_entail_wit_1_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct H as [Hrange _]. lia.
Qed.

Lemma proof_of__MutexCreate_entail_wit_1_1 : _MutexCreate_entail_wit_1_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_entail_wit_1_1_split_goal_1.
Qed.

Lemma proof_of__MutexCreate_entail_wit_1_2_split_goal_1 : _MutexCreate_entail_wit_1_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia).
  unfold idmanager_min_free_id in PreH5.
  unfold mutex_context in PreH8.
  lia.
Qed.

Lemma proof_of__MutexCreate_entail_wit_1_2 : _MutexCreate_entail_wit_1_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_entail_wit_1_2_split_goal_1.
Qed.

Lemma proof_of__MutexCreate_return_wit_2 : _MutexCreate_return_wit_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_lock.
  split_pure_spatial.
  - cancel (OutsideCritical sg st_lock).
  - split_pures; dump_pre_spatial; unfold NOMEMORY in *; auto.
Qed.

Lemma proof_of__MutexCreate_return_wit_3 : _MutexCreate_return_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (malloc_addr_positive _ _ PreH3).
  exfalso; lia.
Qed.

Lemma proof_of__MutexCreate_return_wit_4 : _MutexCreate_return_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial.
  - cancel (OutsideCritical sg before).
  - split_pures; dump_pre_spatial; try reflexivity.
    unfold abs_mutex_create in PreH4 at 1.
    prog_nf in PreH4.
    safe_choice_l PreH4.
    exact PreH4.
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1 : _MutexCreate_partial_solve_wit_3_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. subst retval. exact (malloc_addr_positive _ _ PreH5).
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2 : _MutexCreate_partial_solve_wit_3_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. subst retval. exact (malloc_addr_bound _ _ PreH5).
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3 : _MutexCreate_partial_solve_wit_3_pure_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. subst retval. exact (malloc_addr_aligned _ _ PreH5).
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure : _MutexCreate_partial_solve_wit_3_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3.
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1 : _MutexCreate_partial_solve_wit_13_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(assumption).
  dump_pre_spatial.
  unfold dll_insert_anchor.
  right. reflexivity.
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure : _MutexCreate_partial_solve_wit_13_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_1 : _MutexCreate_which_implies_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (mutex_field_offset_axiom mutex PreH3) as Hlayout.
  unfold mutex_field_offset_ok in Hlayout.
  destruct Hlayout as [_ [_ [_ [_ [_ [_ [_ [_ [Hlink _]]]]]]]]].
  rewrite Hlink. dump_pre_spatial. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_2 : _MutexCreate_which_implies_wit_1_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (mutex_field_offset_axiom mutex PreH3) as Hlayout.
  unfold mutex_field_offset_ok in Hlayout.
  destruct Hlayout as [_ [_ [_ [_ [_ [_ [_ [Hpend _]]]]]]]].
  rewrite Hpend. dump_pre_spatial. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial : _MutexCreate_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply (mutex_zero_bytes__zero_bytes mutex PreH1 PreH2 PreH3).
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1 : _MutexCreate_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial.
  Goal_apply proof_of__MutexCreate_which_implies_wit_1_split_goal_1.
  Goal_apply proof_of__MutexCreate_which_implies_wit_1_split_goal_2.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_1 : _MutexCreate_which_implies_wit_2_split_goal_1.
Proof. LLM_pre_process ltac:(lia || int_auto).
destruct (in_dec Z.eq_dec mutex (map mutex_addr (os_mutexes st_lock))) as [Hin|Hfresh].
2: { dump_pre_spatial. exact Hfresh. }
apply in_map_iff in Hin. destruct Hin as [m [Heq Hin]].
apply in_split in Hin. destruct Hin as [l1 [l2 Hlist]].
unfold os_inv, mutex_inv. rewrite Hlist, map_app. unfold store_dll at 1.
Intros h pt.
sep_apply_l_atomic (dllseg_split (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st_lock)))) h (mutex_list_head (os_mutex_stable sg)) (mutex_list_head (os_mutex_stable sg)) pt (map mutex_link_node l1) (map mutex_link_node (m::l2))).
Intros y py.
cbn [map dllseg mutex_link_node]. Intros z.
change (mutex_link_node m).(data) with m.
prop_apply_p (mutex_payload_conflict__invariant_open_failure (pure_suspend_sched_link (task_desc_map (os_tasks st_lock))) y m mutex Heq).
Intros_p Hfalse. contradiction.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_2 : _MutexCreate_which_implies_wit_2_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, mutex_inv.
  Intros_p H.
  Intros_p Hctx.
  dump_pre_spatial.
  exact Hctx.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_3 : _MutexCreate_which_implies_wit_2_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold MutexZero.
  Intros_p H.
  dump_pre_spatial.
  tauto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_4 : _MutexCreate_which_implies_wit_2_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold MutexZero.
  Intros_p H.
  dump_pre_spatial.
  tauto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial : _MutexCreate_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, mutex_inv, mutex_create_frame, MutexZero.
  Intros_p Hwf.
  Intros_p Hctx.
  Intros_p Hp.
  match goal with H : mutex_context _ |- _ =>
    unfold mutex_context in H; destruct H as [Hm [_ [_ [_ [_ [Hl _]]]]]]
  end.
  rewrite Hm, Hl.
  sep_apply_l_atomic (CRTOS_Verify.lib.semaphore.SemaphoreInv.zero_idnode_insert_ready (&(mutex # "Mutex" ->ₛ "id"))).
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial.
  assumption.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2 : _MutexCreate_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_1.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_2.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_3.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_4.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_1 : _MutexCreate_which_implies_wit_3_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_2 : _MutexCreate_which_implies_wit_3_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold abs_mutex_create in PreH5 at 1.
  prog_nf in PreH5.
  safe_choice_r PreH5.
  eapply (highstependret_derive (task_atomic_cmd (abs_mutex_create_locked sg))
    (LastSeen before) (-NOMEMORY) (fun _ => LastSeen st_lock)); [| exact PreH5].
  intros states Hseen.
  exists (Crtos_RTrans st_lock).
  split; [|unfold LastSeen; reflexivity].
  eapply task_atomic_cmd_intro with (before := st_lock).
  - unfold LastSeen in Hseen. apply (proj2 (Hseen st_lock)). exact PreH6.
  - exact PreH7.
  - left. auto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial : _MutexCreate_which_implies_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_create_frame.
  Intros_p Hwf.
  pose proof (proj1 (proj2 (os_wf_context _ _ Hwf))) as Hctx.
  pose proof Hctx as Hroots.
  unfold mutex_context in Hroots.
  destruct Hroots as [Hm [_ [_ [_ [_ [Hl _]]]]]].
  unfold os_inv, mutex_inv, MutexRaw.
  rewrite Hm, Hl.
  split_pure_spatial.
  - unfold NodeZero, NodeStorage, MutexPadding.
    split_pure_spatial.
    + rewrite (store_ushort_undef_store_ushort (&(mutex # "Mutex" ->ₛ "val")) 0) at 1.
      rewrite (store_uchar_undef_store_uchar (&(mutex # "Mutex" ->ₛ "recursive_cnt")) 0) at 1.
      rewrite (store_uchar_undef_store_uchar (&(mutex # "Mutex" ->ₛ "origin_prio")) 0) at 1.
      rewrite (store_ptr_undef_store_ptr (&(mutex # "Mutex" ->ₛ "holder")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "pend_list")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_prev")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "pend_list")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_next")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "link")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_prev")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "link")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_next")) 0) at 1.
      rewrite (CharArray.full_to_undef_full (mutex+2) 2 (repeat_Z 0 2)) at 1.
      sepcon_right_assoc. cancel.
    + split_pures; dump_pre_spatial; auto.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3 : _MutexCreate_which_implies_wit_3.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_3_split_goal_2.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_4 : _MutexCreate_which_implies_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold NodeZero. simpl.
  repeat rewrite addr_of_arrow_field.
  repeat rewrite eval_addr.
  match goal with
  | |- store_ptr ?p 0 ** store_ptr ?q 0 |-- _ =>
      sep_apply_l_atomic (store_ptr_undef_store_ptr p 0);
      sep_apply_l_atomic (store_ptr_undef_store_ptr q 0)
  end.
  cancel.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial : _MutexCreate_which_implies_wit_5_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold store_mutex, mutex_created.
  cbn [mutex_addr mutex_value mutex_recursive_count mutex_original_priority
       mutex_holder mutex_pending_addrs map].
  unfold occupy_dll_node, NodeZero.
  Exists 0 0.
  split_pure_spatial.
  - cancel.
    unfold store_node_self_linked, store_dll.
    Exists (&(mutex # "Mutex" ->ₛ "pend_list"))
           (&(mutex # "Mutex" ->ₛ "pend_list")).
    cbn [dllseg dll_nodes_nonzero].
    split_pure_spatial.
    + repeat progress cancel.
    + prop_apply_p (valid_store_ptr (&(mutex # "Mutex" ->ₛ "holder")) 0).
      Intros_p Hvalid.
      pose proof (mutex_field_offset_axiom mutex PreH2) as Hlayout.
      unfold mutex_field_offset_ok in Hlayout.
      split_pures; dump_pre_spatial.
      * unfold Arch.valid_object, Arch.valid_addr_range in Hvalid. unfold dll_nodes_nonzero.
        repeat split; try constructor; lia.
      * auto.
  - dump_pre_spatial. auto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_5 : _MutexCreate_which_implies_wit_5.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_1 : _MutexCreate_which_implies_wit_6_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia).
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_2 : _MutexCreate_which_implies_wit_6_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia).
  dump_pre_spatial.
  unfold abs_mutex_create in PreH6 at 1. prog_nf in PreH6.
  safe_choice_r PreH6.
  eapply (highstependret_derive _ _ id
    (fun _ => LastSeen (replace_mutexes (mutex_publish mutex id (os_mutexes st_lock)) st_lock)));
    [|exact PreH6].
  intros states Hstates.
  exists (Crtos_RTrans (replace_mutexes (mutex_publish mutex id (os_mutexes st_lock)) st_lock)).
  split.
  - exists st_lock, (replace_mutexes (mutex_publish mutex id (os_mutexes st_lock)) st_lock).
    split; [apply Hstates; exact PreH7|].
    split; [exact PreH8|]. split.
    + right. exists mutex.
      split; [exact PreH1|]. split; [exact PreH2|].
      split; [exact PreH5|]. split; [exact PreH4|reflexivity].
    + reflexivity.
  - unfold LastSeen. reflexivity.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_3 : _MutexCreate_which_implies_wit_6_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia).
  dump_pre_spatial. unfold idmanager_min_free_id in PreH4.
  unfold mutex_context in PreH3. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_4 : _MutexCreate_which_implies_wit_6_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia).
  dump_pre_spatial. unfold idmanager_min_free_id in PreH4. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial : _MutexCreate_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia).
  rewrite dll_insert_after_dispatch_at_head.
  assert (Hhoff : hoffset (mutex_manager_stable (os_mutex_stable sg)) = 16)
    by (unfold mutex_context in PreH3; tauto).
  rewrite <- (mutex_manager_publish__publish_invariant _ _ mutex id Hhoff).
  unfold mutex_create_frame. Intros_p Hworld.
  unfold os_inv, mutex_inv.
  unfold task_inv. Intros_p Htask.
  split_pure_spatial.
  - destruct PreH3 as [Hptr [_ [_ [_ [_ [Hhead _]]]]]].
    rewrite Hptr, Hhead.
    unfold tick_inv, delay_inv, assign_inv, exstatus_inv.
    cbn [replace_mutexes os_tasks os_tick os_delays os_assign zombie_queue
      os_recycle os_idle os_dataqueues os_events os_isr os_exstatus
      os_semaphores os_mutexes mutex_publish map mutex_link_node
      mutex_created mutex_addr].
    unfold mutex_publish, mutex_link_node. cbn [mutex_created mutex_addr].
    sepcon_assoc_change.
    cancel.
  - split_pures.
    + dump_pre_spatial. apply mutex_publish_world_wf__publish_invariant. exact Hworld.
    + dump_pre_spatial. destruct Htask. constructor; assumption.
    + dump_pre_spatial. exact PreH3.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6 : _MutexCreate_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_2.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_3.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_4.
Qed.

