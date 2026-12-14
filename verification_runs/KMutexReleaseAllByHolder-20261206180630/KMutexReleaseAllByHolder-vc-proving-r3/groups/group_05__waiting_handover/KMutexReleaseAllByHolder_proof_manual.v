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
Proof. Admitted.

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
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2 : KMutexReleaseAllByHolder_which_implies_wit_2.
Proof. Admitted.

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
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_8 : KMutexReleaseAllByHolder_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9 : KMutexReleaseAllByHolder_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10 : KMutexReleaseAllByHolder_which_implies_wit_10.
Proof. Admitted.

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
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13 : KMutexReleaseAllByHolder_which_implies_wit_13.
Proof. Admitted.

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
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16 : KMutexReleaseAllByHolder_which_implies_wit_16.
Proof. Admitted.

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

