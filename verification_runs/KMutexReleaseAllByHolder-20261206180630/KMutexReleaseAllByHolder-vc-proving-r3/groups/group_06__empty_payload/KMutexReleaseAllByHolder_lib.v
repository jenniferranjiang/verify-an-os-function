From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.

From SimpleC.Verification Require Import VCPrelude.
From SimpleC.SL Require Import Mem SeparationLogic IntLib CNotation.
Require Import Logic.LogicGenerator.demo932.Interface.
Require Import CRTOS_Verify.lib.mutex.KMutexReleaseAllByHolder.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Import DLL KTaskCNotation.
Local Open Scope sac.


Lemma triple_manager__empty_payload pre m tail v h q :
  mutex_manager (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) =
  mutex_manager (pre ++ m :: tail).
Proof.
  unfold mutex_manager. f_equal.
  - rewrite !map_app. reflexivity.
  - apply map_ext. intro k.
    rewrite !filter_app, !map_app.
    cbn [filter mutex_runtime_fields mutex_id].
    destruct (Z.eqb (mutex_id m mod 16) (Z.of_nat k)); reflexivity.
Qed.

Lemma triple_os_wf__empty_payload sg st pre m tail v h q :
  os_mutexes st = pre ++ m :: tail ->
  os_world_wf sg st ->
  os_world_wf sg (replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st).
Proof.
  intros Hlist H.
  set (updated := replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st).
  assert (Howners : os_sched_owners updated = os_sched_owners st).
  { unfold updated, os_sched_owners, replace_mutexes, mutex_waiters.
    cbn [os_tasks os_assign zombie_queue os_semaphores os_events os_mutexes].
    rewrite Hlist, !map_app. reflexivity. }
  destruct H as [Hctx Hrec Hidle Hdup Hdom].
  constructor; try assumption.
  - unfold service_slot_wf in *. cbn [updated replace_mutexes os_recycle].
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrec as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros x Hx.
    unfold service_slot_wf in *. destruct (service_phase x); try assumption.
    destruct Hx as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - now rewrite Howners.
  - intro t. rewrite Howners. apply Hdom.
Qed.

Lemma triple_nonzero__empty_payload pre m tail v h q :
  DLL.dll_nodes_nonzero (map mutex_link_node (pre ++ m :: tail)) ->
  DLL.dll_nodes_nonzero (map mutex_link_node
    (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail)).
Proof.
  unfold DLL.dll_nodes_nonzero.
  rewrite !map_app, !Forall_app.
  cbn [map]. intros [Hpre Htail]. split; [exact Hpre|].
  inversion Htail as [|? ? Hfirst Hrest]; constructor; assumption.
Qed.

Lemma triple_dllseg__empty_payload wait pre m tail v h q x px y py :
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node (pre ++ m :: tail)) |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
      store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
      store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (DLL.dllseg (store_mutex wait) x px y py
      (map mutex_link_node
        (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail))))%sac.
Proof.
  revert x px y py.
  induction pre as [|a pre IH]; intros x px y py.
  - cbn [app]. cbn [map DLL.dllseg mutex_link_node getPtr getData]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail)).
    unfold store_mutex at 1. Intros_p Hpayload.
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    apply_sepcon_adjoint.
    Exists z. unfold store_mutex.
    cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count mutex_holder
      mutex_original_priority mutex_pending_addrs].
    split_pure_spatial.
    + idtac.
      fold (store_mutex wait).
      fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail)).
      sepcon_right_assoc; cancel.
      change (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail) |--
              DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail))%sac.
      cancel.
    + split_pures; dump_pre_spatial; tauto.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData app]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node (pre ++ m :: tail))).
    sep_apply_l_atomic (IH z x y py).
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    apply_sepcon_adjoint.
    Exists z. split_pure_spatial.
    + fold (DLL.dllseg (store_mutex wait) z x y py
        (map mutex_link_node
          (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail))).
      sep_apply_r_atomic (derivable1_wand_elim2
        (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
          store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
          store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
        (DLL.dllseg (store_mutex wait) z x y py
          (map mutex_link_node
            (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail)))).
      sepcon_right_assoc; cancel.
    + split_pures; dump_pre_spatial; assumption.
Qed.
Lemma triple_os_borrow__empty_payload sg st pre m tail v h q :
  os_mutexes st = pre ++ m :: tail ->
  (os_inv sg st |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
     store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (os_inv sg (replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st)))%sac.
Proof.
  intro Hlist.
  unfold os_inv at 1. Intros_p Hwf.
  unfold mutex_inv at 1. Intros_p Hctx.
  unfold DLL.store_dll at 1. Intros nh pt.
  set (wait := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  rewrite Hlist.
  sep_apply_l_atomic (triple_dllseg__empty_payload wait pre m tail v h q nh hd hd pt).
  cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
  cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
  apply_sepcon_adjoint.
  unfold os_inv, mutex_inv.
  cbn [mutex_runtime_write replace_mutexes os_mutexes os_tasks os_events
       os_semaphores os_dataqueues os_tick os_assign os_delays zombie_queue
       os_recycle os_idle os_isr os_exstatus].
  rewrite (triple_manager__empty_payload pre m tail v h q).
  unfold DLL.store_dll at 1.
  Exists nh pt.
  split_pure_spatial.
  - fold wait hd. sepcon_right_assoc. sep_apply_r_atomic (derivable1_wand_elim2
      (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
       store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
       store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
      (DLL.dllseg (store_mutex wait) nh hd hd pt
        (map mutex_link_node (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail)))).
    set (updated := replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st).
    change (tick_inv sg updated) with (tick_inv sg st).
    change (delay_inv sg updated) with (delay_inv sg st).
    change (assign_inv sg updated) with (assign_inv sg st).
    change (exstatus_inv sg updated) with (exstatus_inv sg st).
    unfold task_inv.
    Intros_p Htask.
    split_pure_spatial.
    + cbn [updated mutex_runtime_write replace_mutexes os_tasks].
      sepcon_right_assoc; cancel.
    + split_pures; dump_pre_spatial.
      destruct Htask. constructor; assumption.
  - split_pures; dump_pre_spatial;
    try assumption; try solve [apply triple_os_wf__empty_payload; assumption];
    destruct H as [Hhd [Hpt [Hnh Hnon]]].
    split; [exact Hhd|]. split; [exact Hpt|]. split; [exact Hnh|].
    apply triple_nonzero__empty_payload. now rewrite <- Hlist.
Qed.
