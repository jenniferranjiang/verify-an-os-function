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
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1 : KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null : KMutexReleaseAllByHolder_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live : KMutexReleaseAllByHolder_entail_wit_3_1_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live : KMutexReleaseAllByHolder_entail_wit_3_2_live.
Proof. Admitted.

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
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live : KMutexReleaseAllByHolder_entail_wit_5_2_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live : KMutexReleaseAllByHolder_entail_wit_6_1_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live : KMutexReleaseAllByHolder_entail_wit_6_2_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live : KMutexReleaseAllByHolder_entail_wit_6_3_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live : KMutexReleaseAllByHolder_entail_wit_6_4_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_return_wit_2_live : KMutexReleaseAllByHolder_return_wit_2_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure.
Proof. Admitted.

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
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_4 : KMutexReleaseAllByHolder_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_5 : KMutexReleaseAllByHolder_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7 : KMutexReleaseAllByHolder_which_implies_wit_7.
Proof. Admitted.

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
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9 : KMutexReleaseAllByHolder_which_implies_wit_9.
Proof. Admitted.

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
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13 : KMutexReleaseAllByHolder_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_14 : KMutexReleaseAllByHolder_which_implies_wit_14.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16 : KMutexReleaseAllByHolder_which_implies_wit_16.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17 : KMutexReleaseAllByHolder_which_implies_wit_17.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18 : KMutexReleaseAllByHolder_which_implies_wit_18.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20 : KMutexReleaseAllByHolder_which_implies_wit_20.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_21 : KMutexReleaseAllByHolder_which_implies_wit_21.
Proof. Admitted.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof. Admitted.

