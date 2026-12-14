From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexDelete220_goal.
From CRTOS_Verify.VC.mutex Require Import MutexDelete220_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.MutexDelete220_lib.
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
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_4_nonnull_oc : _MutexDelete_entail_wit_4_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_5_nonnull_oc : _MutexDelete_entail_wit_5_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_6_1_nonnull_oc : _MutexDelete_entail_wit_6_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto || congruence).
Qed.

Lemma proof_of__MutexDelete_entail_wit_6_2_nonnull_oc : _MutexDelete_entail_wit_6_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (HidNo : ~ In (mutex_id original) (map mutex_id (prefix ++ suffix))).
  { rewrite map_app. apply nodup_middle__detach.
    rewrite PreH13, map_app in PreH7. exact PreH7. }
  assert (HaddrNo : ~ In (mutex_addr original) (map mutex_addr prefix)).
  { assert (H : ~ In (mutex_addr original) (map mutex_addr prefix ++ map mutex_addr suffix)).
    { apply nodup_middle__detach.
      rewrite PreH13, map_app in PreH8. exact PreH8. }
    intro Hin. apply H. apply in_or_app. now left. }
  pose proof PreH6 as Hctx.
  unfold mutex_context in Hctx.
  destruct Hctx as (Hmanager & _ & Hoffset & _ & _ & Hhead & _).
  assert (Hidnode : idnode = idnode_addr (mutex_idnode original)).
  { apply (idnode_membership__detach (mutex_manager_stable (os_mutex_stable sg))
      prefix suffix original); try assumption. now rewrite <- PreH13. }
  assert (HmanagerStep : idmanager_remove (mutex_manager_stable (os_mutex_stable sg))
      (mutex_manager (os_mutexes held)) (mutex_id original) =
      mutex_manager (prefix ++ suffix)).
  { rewrite PreH13. now apply manager_drop_middle__detach. }
  Exists (replace_mutexes (prefix ++ suffix) held).
  split_pure_spatial.
  - subst idnode mutex. cbn [mutex_idnode idnode_addr].
    set (p := mutex_addr original) in *.
    set (q := &(p # "Mutex" ->ₛ "id")) in *.
    assert (Hraw :
      store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks held)))
        (&(p # "Mutex" ->ₛ "link")) original **
      store_node_self_linked (&(p # "Mutex" ->ₛ "link")) **
      &(q # "IdNode" ->ₛ "id") # UShort |-> 65535 **
      &(q # "IdNode" ->ₛ "link" .ₛ "node_prev") # Ptr |->
        &(q # "IdNode" ->ₛ "link") **
      &(q # "IdNode" ->ₛ "link" .ₛ "node_next") # Ptr |->
        &(q # "IdNode" ->ₛ "link")
      |-- MutexRaw p).
    { unfold store_mutex. fold p. Intros_p Hobject.
      destruct Hobject as [Hpos [Halign Hlink]].
      change (addr_aligned p 4) in Halign.
      rewrite PreH16. cbn [map].
      unfold store_dll. Intros h t.
      cbn [dllseg]. Intros_p Hends.
      destruct Hends as [He1 He2]. subst h t.
      unfold MutexRaw, store_idnode_insert_ready, NodeStorage, MutexPadding, store_node_self_linked.
      pose proof (mutex_field_offset_axiom p Halign) as Hlayout.
      unfold mutex_field_offset_ok in Hlayout.
      destruct Hlayout as (HidField & HidSlot & HidLink & _ & _ & _ & _ & _ & HlinkField & _).
      unfold q. rewrite !HidField, HidSlot.
      rewrite idnode_link_node_prev_addr, idnode_link_node_next_addr.
      cbn zeta.
      prop_apply_p (valid_store_ushort p 65535).
      Intros_p Hvalid.
      assert (Hbase : 0 <= p).
      { destruct Hvalid as [_ Hvalid].
        unfold valid_object, Arch.valid_addr_range in Hvalid. lia. }
      assert (HlinkNZ : &(p # "Mutex" ->ₛ "link") <> 0).
      { rewrite HlinkField. lia. }
      assert (HidLinkNZ : &(p # "IdNode" ->ₛ "link") <> 0).
      { rewrite HidLink. lia. }
      split_pure_spatial.
      - sep_apply_l_atomic (CharArray.full_to_undef_full (p+2) 2 (repeat_Z 0 2)).
      do 2 lazymatch goal with
      | |- context[?a # UShort |-> ?v] => sep_apply_l_atomic (store_ushort_undef_store_ushort a v)
      end.
      do 2 lazymatch goal with
      | |- context[?a # UChar |-> ?v] => sep_apply_l_atomic (store_uchar_undef_store_uchar a v)
      end.
      do 7 lazymatch goal with
      | |- context[?a # Ptr |-> ?v] => sep_apply_l_atomic (store_ptr_undef_store_ptr a v)
      end.
      cancel.
      - split_pures; dump_pre_spatial.
        all: repeat match goal with |- _ /\ _ => split end.
        all: first [exact Hpos | exact Halign | exact HlinkNZ | exact HidLinkNZ | exact (proj1 H)].
    }
    sep_apply_l_atomic Hraw.
    unfold mutex_create_frame. Intros_p Hworld.
    unfold os_inv, mutex_inv, task_inv. Intros_p Htask.
    assert (HtaskAfter : task_world_wf (replace_mutexes (prefix ++ suffix) held)).
    { destruct Htask; constructor; assumption. }
    cbn [replace_mutexes os_mutexes os_tasks os_recycle os_idle os_isr zombie_queue os_semaphores os_events os_dataqueues].
    rewrite Hhead, Hmanager, HmanagerStep, map_app.
    change (tick_inv sg (replace_mutexes (prefix ++ suffix) held)) with (tick_inv sg held).
    change (delay_inv sg (replace_mutexes (prefix ++ suffix) held)) with (delay_inv sg held).
    change (assign_inv sg (replace_mutexes (prefix ++ suffix) held)) with (assign_inv sg held).
    change (exstatus_inv sg (replace_mutexes (prefix ++ suffix) held)) with (exstatus_inv sg held).
    split_pure_spatial.
    + sepcon_right_assoc. cancel.
    + split_pures; dump_pre_spatial.
      all: first [exact (detach_world__detach sg held prefix suffix original PreH13 PreH16 Hworld)
                 | exact HtaskAfter | exact PreH6].
  - split_pures; dump_pre_spatial.
    all: lazymatch goal with
      | |- Crtos_GTrans _ _ => exact I
      | |- _ <> NULL_PTR => exact PreH10
      | |- _ = _ => reflexivity
      | |- _ => idtac
    end.
    lazymatch type of PreH17 with
    | safeExec _ (mutex_delete_after_resume _ ?p) _ =>
        apply (detach_safe__detach sg p seen held (replace_mutexes (prefix ++ suffix) held) original X)
    end;
      [exact PreH11 | exact PreH12 | | exact PreH17].
    simpl. split; [exact PreH14|]. split; [exact PreH16|].
    exists original. split; [exact PreH14|]. split; [exact PreH16|].
    rewrite PreH13. try rewrite PreH5.
    f_equal. symmetry. now apply remove_mutex_middle__detach.
Qed.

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
Proof. Admitted.

