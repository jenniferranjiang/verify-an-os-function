From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import KMutexReleaseAllByHolder_goal.
From CRTOS_Verify.VC.mutex Require Import KMutexReleaseAllByHolder_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.KMutexReleaseAllByHolder.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.VC.mutex.KMutexReleaseAllByHolder_lib.
Local Open Scope sac.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1 : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto); reflexivity.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1 : KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto); reflexivity.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null : KMutexReleaseAllByHolder_entail_wit_2_null.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live : KMutexReleaseAllByHolder_entail_wit_3_1_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Left.
  Exists (@nil MutexAbs) (@nil MutexAbs) before (replace_mutexes nil before).
  split_pure_spatial.
  - subst first.
    sep_apply_l_atomic (derivable1_wand_elim2
      ((&((&("k_mutex_list")) ->ₛ "node_next")) # Ptr |-> (&("k_mutex_list"))) (os_inv sg before)).
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + apply release_empty_identity__entry_and_exit.
    + change (before = replace_mutexes nil (replace_mutexes nil before)).
      rewrite release_replace_twice__entry_and_exit.
      rewrite <- PreH2. symmetry. apply release_replace_same__entry_and_exit.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live : KMutexReleaseAllByHolder_entail_wit_3_2_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Right.
  Exists (@nil MutexAbs) (front :: tail) before (replace_mutexes nil before) front tail first.
  split_pure_spatial.
  - sep_apply_l_atomic (derivable1_wand_elim2
      ((&((&("k_mutex_list")) ->ₛ "node_next")) # Ptr |-> first) (os_inv sg before)).
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + apply release_empty_identity__entry_and_exit.
    + change (before = replace_mutexes (front :: tail) (replace_mutexes nil before)).
      rewrite release_replace_twice__entry_and_exit.
      rewrite <- PreH2. symmetry. apply release_replace_same__entry_and_exit.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_4_live : KMutexReleaseAllByHolder_entail_wit_4_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hel : os_mutexes current = os_mutexes released ++ original :: tail).
  { rewrite PreH6, PreH7. reflexivity. }
  prop_apply_p (os_payload_alignment__mutex_fields sg current (os_mutexes released) original tail Hel).
  Intros_p Hm.
  Exists original tail.
  split_pure_spatial; [cancel|].
  split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live : KMutexReleaseAllByHolder_entail_wit_5_1_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH2 as (t & tail' & d & Hp & Hdesc & Hstat & Hwake & Htail).
  pose proof (PreH4 _ Hp) as Hpending.
  rewrite PreH13 in Hpending. injection Hpending as -> ->.
  assert (Hhandover : handover = replace_mutexes (os_mutexes released ++ chosen :: tail) released).
  { rewrite PreH9, PreH28. destruct released. reflexivity. }
  assert (Hcur : task_desc_map (os_tasks handover) target = Some desc).
  { rewrite PreH9. exact PreH5. }
  assert (Hdesc_same : d = desc) by congruence. subst d.
  prop_apply_p (final_delay_disjoint__prefix_commit sg after). Intros_p HD.
  pose proof (release_snoc_step__prefix_commit sg before released after handover task
    prefix original tail target rest desc chosen PreH24 PreH25
    ltac:(now rewrite PreH26, PreH29) PreH20 PreH13 PreH27 PreH8
    Hhandover PreH3 Hcur Hwake HD) as [Hstep Hafter].
  set (finished := mutex_delete_with_pending chosen rest) in *.
  set (committed := replace_mutexes (os_mutexes released ++ [finished]) after) in *.
  Exists after committed finished.
  split_pure_spatial.
  - cancel (os_inv sg after).
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + now rewrite PreH26, PreH29.
    + unfold finished. rewrite PreH8. reflexivity.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live : KMutexReleaseAllByHolder_entail_wit_5_2_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst suffix current cleared.
  set (m := mutex_runtime_fields original
    (unsigned_last_nbits (mutex_value original + 1) 16) 0 0 255).
  set (committed := replace_mutexes (os_mutexes released ++ [m]) released).
  Exists empty_state committed m.
  split_pure_spatial.
  - cancel (os_inv sg empty_state).
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + unfold committed, m. apply release_empty_snoc__prefix_commit; assumption.
    + unfold committed, m. subst empty_state.
      destruct released. unfold replace_mutexes. cbn. now rewrite <- app_assoc.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live : KMutexReleaseAllByHolder_entail_wit_6_1_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Right.
  Exists (prefix ++ [original]) tail post committed front rest next.
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live : KMutexReleaseAllByHolder_entail_wit_6_2_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Left.
  Exists (prefix ++ [original]) tail post committed.
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    rewrite PreH2.
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live : KMutexReleaseAllByHolder_entail_wit_6_3_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (release_snoc_nonholder__advancing_loop task before released prefix original
       ltac:(assumption) ltac:(assumption)) as Hnew.
  pose proof (release_reappend_nonholder__advancing_loop released original tail) as Happend.
  assert (Hstate : current =
    replace_mutexes
      (os_mutexes (replace_mutexes (os_mutexes released ++ [original]) released) ++ tail)
      (replace_mutexes (os_mutexes released ++ [original]) released)).
  { rewrite Happend. congruence. }
  Right.
  Exists (prefix ++ [original]) tail current (replace_mutexes (os_mutexes released ++ [original]) released) front rest next.
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live : KMutexReleaseAllByHolder_entail_wit_6_4_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (release_snoc_nonholder__advancing_loop task before released prefix original
       ltac:(assumption) ltac:(assumption)) as Hnew.
  pose proof (release_reappend_nonholder__advancing_loop released original tail) as Happend.
  assert (Hstate : current =
    replace_mutexes
      (os_mutexes (replace_mutexes (os_mutexes released ++ [original]) released) ++ tail)
      (replace_mutexes (os_mutexes released ++ [original]) released)).
  { rewrite Happend. congruence. }
  Left.
  Exists (prefix ++ [original]) tail current (replace_mutexes (os_mutexes released ++ [original]) released).
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    rewrite PreH2.
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_return_wit_2_live : KMutexReleaseAllByHolder_return_wit_2_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst suffix.
  rewrite app_nil_r in PreH3, PreH5.
  rewrite release_replace_same__entry_and_exit in PreH5.
  Exists current.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial.
    rewrite <- PreH3 in PreH4.
    rewrite release_replace_same__entry_and_exit in PreH4.
    now subst current.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; rewrite PreH8; reflexivity).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; rewrite PreH9, PreH10; simpl; rewrite <- app_assoc; reflexivity).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; rewrite PreH9; reflexivity).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite PreH19 in *.
  prop_apply_p (valid_store_ptr (&("mutex")) (mutex_addr original)).
  Intros_p Hvalid.
  dump_pre_spatial.
  pose proof (mutex_field_offset_axiom _ PreH30) as Hlayout.
  unfold mutex_field_offset_ok in Hlayout.
  destruct Hlayout as [_ [_ [_ [_ [_ [_ [_ [Hpend _]]]]]]]].
  rewrite Hpend.
  destruct Hvalid as [_ Hrange].
  apply Arch.valid_ptr_value_range in Hrange.
  unfold NULL_PTR.
  lia.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; unfold mutex_pending_head; reflexivity).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; congruence).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1.
  - Goal_apply proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2.
  - Goal_apply proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; rewrite PreH9; cbn [replace_mutexes os_mutexes]; rewrite PreH7; reflexivity).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_1 : KMutexReleaseAllByHolder_which_implies_wit_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, mutex_inv at 1.
  Intros_p Hwf. Intros_p Hctx.
  assert (Hhead : mutex_list_head (os_mutex_stable sg) = &("k_mutex_list")).
  { unfold mutex_context in Hctx. tauto. }
  set (head := mutex_list_head (os_mutex_stable sg)).
  set (w := pure_suspend_sched_link (task_desc_map (os_tasks before))).
  set (gn := (&(( &("k_mutex_list") )->ₛ "node_next"))).
  set (sn := (&(head # "SysDoubleLinklistNode" ->ₛ "node_next"))).
  assert (Hn : sn = gn).
  { unfold sn, head, gn. rewrite Hhead.
    apply CNotation.eval_addr_expr_congr, CNotation.RE_addr_of_congr, CNotation.LE_arrow_field_congr.
    - apply KTaskCNotation.eval_addr.
    - reflexivity. }
  rewrite <- Hn. unfold DLL.store_dll at 1. Intros first pt. fold sn.
  match goal with H : head <> 0 /\ pt <> 0 /\ first <> 0 /\ _ |- _ => rename H into Hgood end.
  destruct (os_mutexes before) as [|m tl] eqn:Hel.
  - cbn [map DLL.dllseg]. Intros_p Hempty. destruct Hempty as [Heq Hpt].
    Left. Exists first.
    split_pure_spatial.
    + try cancel (store_ptr sn first).
      apply_sepcon_adjoint.
      unfold os_inv, mutex_inv, DLL.store_dll.
      try rewrite Hel. Exists first pt. cbn [map DLL.dllseg].
      split_pure_spatial.
      * fold head w sn. sepcon_right_assoc; repeat progress cancel.
      * split_pures; dump_pre_spatial; try assumption; tauto.
    + split_pures; dump_pre_spatial; unfold head in *; try assumption; try congruence.
      all: try solve [rewrite <- Hhead; auto].
      all: tauto.
  - cbn [map mutex_link_node] in Hgood.
    cbn [map mutex_link_node DLL.dllseg getPtr getData]. Intros next.
    match goal with H : first = _ |- _ => rename H into Hfront end.
    prop_apply_p (distinct_next__mutex_fields sn
      (&(first # "SysDoubleLinklistNode" ->ₛ "node_next")) first next).
    Intros_p Hne.
    assert (Hneq : first <> head).
    { intro E. apply Hne. unfold sn. now rewrite E. }
    Right. Exists first m tl.
    split_pure_spatial.
    + try cancel (store_ptr sn first).
      apply_sepcon_adjoint.
      unfold os_inv, mutex_inv, DLL.store_dll.
      try rewrite Hel. Exists first pt.
      cbn [map mutex_link_node DLL.dllseg getPtr getData]. Exists next.
      split_pure_spatial.
      * fold head w sn. sepcon_right_assoc; repeat progress cancel.
      * split_pures; dump_pre_spatial; try assumption; tauto.
    + split_pures; dump_pre_spatial; unfold head in *; try assumption; try congruence.
      all: try solve [rewrite <- Hhead; auto].
      all: tauto.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  apply (borrow_os_unchanged__mutex_fields sg current (os_mutexes released) original tail _ PreH2).
  intro ptr. apply holder_payload__mutex_fields.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2 : KMutexReleaseAllByHolder_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_4 : KMutexReleaseAllByHolder_which_implies_wit_4.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_5 : KMutexReleaseAllByHolder_which_implies_wit_5.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (release_borrow_inv_next__advancing_loop sg current
    (os_mutexes released) original tail node PreH2 ltac:(rewrite PreH3, <- app_assoc; reflexivity)).
  Intros next.
  match goal with
  | H : (next = _) /\ (tail <> [] -> _) |- _ => destruct H as [Hval Hnz]
  end.
  destruct tail as [|front rest].
  - Right. Exists next.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto.
  - Left. Exists next front rest.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto; apply Hnz; discriminate.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7 : KMutexReleaseAllByHolder_which_implies_wit_7.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  apply (borrow_os_count__mutex_fields sg current (os_mutexes released) original tail 0 PreH2).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_8 : KMutexReleaseAllByHolder_which_implies_wit_8.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9 : KMutexReleaseAllByHolder_which_implies_wit_9.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex zeroed zero_state.
  eapply (borrow_os_unchanged__mutex_fields _ _ (os_mutexes released)).
  - reflexivity.
  - intro ptr.
    exact (pending_payload__mutex_fields _ ptr
      (mutex_runtime_fields original (mutex_value original) 0
        (mutex_holder original) (mutex_original_priority original))).
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10 : KMutexReleaseAllByHolder_which_implies_wit_10.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_11 : KMutexReleaseAllByHolder_which_implies_wit_11.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  destruct (mutex_pending_addrs original) as [|target rest] eqn:Hp.
  { cbn in PreH2. contradiction. }
  sep_apply (pending_head_view__waiting_handover
    (task_desc_map (os_tasks current)) (mutex_addr original) target rest (os_inv sg zero_state)).
  Intros desc.
  Exists target rest.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13 : KMutexReleaseAllByHolder_which_implies_wit_13.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_14 : KMutexReleaseAllByHolder_which_implies_wit_14.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex zero_state zeroed.
  set (prefix := os_mutexes released).
  set (old := mutex_runtime_fields original (mutex_value original) 0
    (mutex_holder original) (mutex_original_priority original)) in *.
  unfold os_inv at 1.
  Intros_p Hworld.
  assert (Hpending : mutex_pending_addrs old = target :: rest) by exact PreH2.
  pose proof (handover_waiter_present__waiting_handover
    sg current prefix old tail target rest Hpending Hworld) as Hpresent.
  destruct (task_desc_map (os_tasks current) target) as [desc|] eqn:Hlookup;
    [|contradiction].
  set (q := tsmCurPrio (tdSchedMember desc)).
  set (chosen := mutex_runtime_fields original (mutex_value original) 1 target q).
  set (handover := replace_mutexes (prefix ++ chosen :: tail) current).
  assert (Hnew : os_world_wf sg handover).
  { unfold handover, chosen.
    change (os_world_wf sg (replace_mutexes
      (prefix ++ mutex_runtime_fields old (mutex_value old) 1 target q :: tail) current)).
    eapply handover_world__waiting_handover; exact Hworld. }
  assert (Hnodes : linklist_pending_nodes
    &(((mutex_addr original)) # "Mutex" ->ₛ "pend_list") handover (mutex_pending_addrs original)).
  { unfold linklist_pending_nodes. right; left. exists chosen.
    split.
    - unfold handover. cbn [replace_mutexes os_mutexes].
      apply in_or_app. right; left; reflexivity.
    - split; reflexivity. }
  unfold task_inv at 1. Intros_p Htask.
  assert (Htasknew : task_world_wf handover).
  { unfold handover. eapply handover_task_world__waiting_handover; exact Htask. }
  unfold mutex_inv at 1. Intros_p Hctx.
  pose proof (task_prio_map__waiting_handover
    (task_desc_map (os_tasks current)) target desc Hlookup) as Hslot.
  cbv zeta in Hslot.
  sep_apply Hslot.
  pose proof (fields_dll__waiting_handover
    (pure_suspend_sched_link (task_desc_map (os_tasks current))) prefix old tail
    1 target q (mutex_list_head (os_mutex_stable sg))) as Hcells.
  cbv zeta in Hcells.
  sep_apply Hcells.
  prop_apply_p (valid_store_uchar
    (&(target # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio"))
    (tsmCurPrio (tdSchedMember desc))).
  Intros_p Hrange.
  destruct Hrange as [Hbyte _].
  change (0 <= tsmCurPrio (tdSchedMember desc) <= 255) in Hbyte.
  Exists desc chosen handover.
  split_pure_spatial.
  2: split_pures; dump_pre_spatial; try assumption; try reflexivity; lia.
  cbv beta.
  unfold old.
  cbn [poly_store mutex_runtime_fields mutex_addr mutex_holder mutex_original_priority mutex_recursive_count mutex_value].
  fold old.
  cancel (store_ptr (&(((mutex_addr original)) # "Mutex" ->ₛ "holder"))
    (mutex_holder original)).
  cancel (store_uchar (&(((mutex_addr original)) # "Mutex" ->ₛ "origin_prio"))
    (mutex_original_priority original)).
  cancel (store_uchar (&(((mutex_addr original)) # "Mutex" ->ₛ "recursive_cnt")) 0).
  cancel (store_uchar (&(target # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) q).
  apply_sepcon_adjoint.
  unfold os_inv, task_inv, mutex_inv.
  split_pure_spatial.
  2: split_pures; dump_pre_spatial; assumption.
  unfold handover.
  cbn [replace_mutexes os_mutexes os_tasks].
  unfold chosen.
  change (mutex_runtime_fields original (mutex_value original) 1 target q)
    with (mutex_runtime_fields old (mutex_value old) 1 target q).
  rewrite (handover_manager__waiting_handover prefix old tail 1 target q).
  change (mutex_value old) with (mutex_value original).
  fold q.
  sepcon_assoc_change.
  match goal with
  | |- ?L |-- _ =>
      match L with
      | context [wand ?P (store_map store_published_task ?T)] =>
          sep_apply_r_atomic (derivable1_wand_elim2 P (store_map store_published_task T))
      end
  end.
  match goal with
  | |- ?L |-- _ =>
      match L with
      | context [wand ?P (DLL.store_dll ?A ?head ?l)] =>
          sep_apply_r_atomic (derivable1_wand_elim2 P (DLL.store_dll A head l))
      end
  end.
  cbn [poly_store replace_mutexes os_tick os_delays os_assign zombie_queue
    os_recycle os_idle os_isr os_semaphores os_events os_dataqueues].
  repeat lazymatch goal with
  | |- ?L |-- _ =>
      match L with
      | context [tick_inv sg (replace_mutexes _ current)] =>
          change (tick_inv sg (replace_mutexes (prefix ++ old :: tail) current))
            with (tick_inv sg current)
      | context [delay_inv sg (replace_mutexes _ current)] =>
          change (delay_inv sg (replace_mutexes (prefix ++ old :: tail) current))
            with (delay_inv sg current)
      | context [assign_inv sg (replace_mutexes _ current)] =>
          change (assign_inv sg (replace_mutexes (prefix ++ old :: tail) current))
            with (assign_inv sg current)
      | context [exstatus_inv sg (replace_mutexes _ current)] =>
          change (exstatus_inv sg (replace_mutexes (prefix ++ old :: tail) current))
            with (exstatus_inv sg current)
      end
  end.
  sepcon_assoc_change; cancel;
    match goal with |- ?A |-- _ => change (A |-- A); cancel end.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
  end.
  cbn [poly_store]; sepcon_assoc_change; cancel.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16 : KMutexReleaseAllByHolder_which_implies_wit_16.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17 : KMutexReleaseAllByHolder_which_implies_wit_17.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  prop_apply_p (os_world_extract__waiting_handover sg handover).
  Intros_p Hworld.
  prop_apply_p (release_pending_unique__waiting_handover sg handover _ _ PreH2).
  Intros_p Hunique.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply map_eq_nil in PreH2. exact PreH2.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (derivable1_wand_elim2
    (@store_dll Z (pure_suspend_sched_link current.(os_tasks).(task_desc_map))
       &((mutex) # "Mutex" ->ₛ "pend_list") (map mutex_wait_node original.(mutex_pending_addrs)))
    (os_inv sg zero_state)).
  subst mutex zero_state zeroed.
  sep_apply_l_atomic (triple_os_borrow__empty_payload sg
     (replace_mutexes (os_mutexes released ++
       mutex_runtime_fields original (mutex_value original) 0
          (mutex_holder original) (mutex_original_priority original) :: tail) current)
     (os_mutexes released)
     (mutex_runtime_fields original (mutex_value original) 0
          (mutex_holder original) (mutex_original_priority original)) tail
     (unsigned_last_nbits (mutex_value original + 1) 16) 0 255 eq_refl).
  cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count mutex_holder
    mutex_original_priority replace_mutexes os_mutexes].
  sepcon_right_assoc; cancel.
  lazymatch goal with
  | |- wand _ (os_inv sg ?updated) |-- wand _ (os_inv sg ?cleared) =>
      replace updated with cleared by reflexivity
  end.
  cancel.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18 : KMutexReleaseAllByHolder_which_implies_wit_18.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial.
  - Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
  end.
  cbn [poly_store]; sepcon_assoc_change; cancel.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20 : KMutexReleaseAllByHolder_which_implies_wit_20.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_21 : KMutexReleaseAllByHolder_which_implies_wit_21.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (release_borrow_inv_next__advancing_loop sg post
    (os_mutexes released) finished tail node
    ltac:(rewrite PreH2, PreH3; reflexivity) ltac:(rewrite PreH4, <- app_assoc; reflexivity)).
  Intros next.
  match goal with
  | H : (next = _) /\ (tail <> [] -> _) |- _ => destruct H as [Hval Hnz]
  end.
  destruct tail as [|front rest].
  - Right. Exists next.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto.
  - Left. Exists next front rest.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto; apply Hnz; discriminate.
Qed.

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

