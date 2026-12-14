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

From Coq Require Import micromega.Lia Strings.String.
Lemma dll_borrow_field__mutex_fields : forall w head pre old new suf
  (cell_before cell_after : Assertion),
  mutex_addr new = mutex_addr old ->
  (forall ptr, (store_mutex w ptr old |--
     cell_before ** (cell_after -* store_mutex w ptr new))%sac) ->
  (DLL.store_dll (store_mutex w) head (map mutex_link_node (pre ++ old :: suf)) |--
  cell_before ** (cell_after -*
    DLL.store_dll (store_mutex w) head (map mutex_link_node (pre ++ new :: suf))))%sac.
Proof.
  intros w head pre old new suf B A Haddr Hpayload.
  do 2 rewrite map_app.
  change (map mutex_link_node (old :: suf)) with (mutex_link_node old :: map mutex_link_node suf).
  change (map mutex_link_node (new :: suf)) with (mutex_link_node new :: map mutex_link_node suf).
  unfold DLL.store_dll.
  Intros h pt.
  rename H into Hgood.
  sep_apply_l_atomic (DLL.dllseg_split (store_mutex w) h head head pt (map mutex_link_node pre)
    (mutex_link_node old :: map mutex_link_node suf)).
  Intros y py.
  change (mutex_link_node old) with (Build_DL_Node old ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link"))))).
  simpl DLL.dllseg at 2.
  Intros z.
  match goal with H : y = _ |- _ => rename H into Hy end.
  cbn [getPtr getData] in Hy.
  subst y.
  sep_apply_l_atomic (Hpayload ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link"))))).
  cancel B.
  apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 A (store_mutex w ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) new)).
  Exists h pt.
  assert (Hptr : getPtr (mutex_link_node new) = getPtr (mutex_link_node old)) by
    (unfold mutex_link_node; cbn; now rewrite Haddr).
  assert (Hgood' : head <> 0 /\ pt <> 0 /\ h <> 0 /\
    DLL.dll_nodes_nonzero (map mutex_link_node pre ++ mutex_link_node new :: map mutex_link_node suf)).
  { unfold DLL.dll_nodes_nonzero in *. rewrite Forall_app in Hgood |- *.
    rewrite Forall_cons_iff in Hgood |- *.
    rewrite Hptr. exact Hgood. }
  split_pure_spatial.
  - replace (mutex_link_node new) with (Build_DL_Node new (getPtr (mutex_link_node old)))
      by (unfold mutex_link_node; cbn; now rewrite Haddr).
    sep_apply_l_atomic (DLL.dllseg_head_insert MutexAbs (store_mutex w)
      py ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) z head pt new (map mutex_link_node suf)).
    sep_apply_l_atomic (DLL.dllseg_concat (store_mutex w) h head
      ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) py head pt
      (map mutex_link_node pre)
      (Build_DL_Node new ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) :: map mutex_link_node suf)).
    sepcon_right_assoc; repeat progress cancel.
    match goal with |- (?P |-- ?Q)%sac => change (P |-- P)%sac end.
    cancel.
  - dump_pre_spatial. exact Hgood'.
Qed.
Lemma holder_payload__mutex_fields : forall w l m,
  (store_mutex w l m |--
  store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder m) **
    (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder m) -* store_mutex w l m))%sac.
Proof.
  intros w l m.
  unfold store_mutex at 1. cbn zeta.
  Intros_p H.
  cancel (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder m)).
  apply_sepcon_adjoint.
  unfold store_mutex. cbn zeta.
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - dump_pre_spatial. exact H.
Qed.
Lemma count_payload__mutex_fields : forall w l m c,
  (store_mutex w l m |--
  store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) (mutex_recursive_count m) **
    (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) c -*
     store_mutex w l (mutex_runtime_fields m (mutex_value m) c (mutex_holder m) (mutex_original_priority m))))%sac.
Proof.
  intros w l m c.
  unfold store_mutex at 1. cbn zeta.
  Intros_p H.
  cancel (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  unfold store_mutex. cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count
    mutex_holder mutex_original_priority mutex_pending_addrs].
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - dump_pre_spatial. exact H.
Qed.
Lemma count_manager__mutex_fields : forall pre m suf c,
  mutex_manager (pre ++ mutex_runtime_fields m (mutex_value m) c
    (mutex_holder m) (mutex_original_priority m) :: suf) =
  mutex_manager (pre ++ m :: suf).
Proof.
  intros pre m suf c.
  unfold mutex_manager.
  assert (Hids : map mutex_id (pre ++ mutex_runtime_fields m (mutex_value m) c
    (mutex_holder m) (mutex_original_priority m) :: suf) = map mutex_id (pre ++ m :: suf)).
  { rewrite !map_app. reflexivity. }
  rewrite Hids. f_equal. apply map_ext. intros i.
  rewrite !filter_app, !map_app.
  cbn [filter mutex_runtime_fields mutex_id].
  destruct (Z.eqb (mutex_id m mod 16) (Z.of_nat i)); reflexivity.
Qed.
Lemma count_world__mutex_fields : forall sg st pre m suf c,
  os_mutexes st = pre ++ m :: suf ->
  os_world_wf sg st ->
  os_world_wf sg
    (replace_mutexes (pre ++ mutex_runtime_fields m (mutex_value m) c
      (mutex_holder m) (mutex_original_priority m) :: suf) st).
Proof.
  intros sg st pre m suf c Hlist [Hctx Hrecycle Hidle Hnd Hdom].
  assert (Hsched : os_sched_owners
    (replace_mutexes (pre ++ mutex_runtime_fields m (mutex_value m) c
      (mutex_holder m) (mutex_original_priority m) :: suf) st) =
    os_sched_owners st).
  { unfold os_sched_owners, mutex_waiters, replace_mutexes. cbn.
    rewrite Hlist, !map_app. reflexivity. }
  constructor; try assumption.
  - unfold service_slot_wf in *. simpl.
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrecycle as [desc Hd]. exists desc.
    destruct Hd. constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros a Ha.
    unfold service_slot_wf in *. destruct (service_phase a); try assumption.
    destruct Ha as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - rewrite Hsched. exact Hnd.
  - intros task. rewrite Hsched. apply Hdom.
Qed.
Lemma task_frame__mutex_fields : forall sg st ms,
  (task_inv sg st |-- task_inv sg (replace_mutexes ms st))%sac.
Proof.
  intros sg st ms. unfold task_inv.
  Intros_p Htask.
  apply derivable1s_coq_prop_andp_r.
  - match goal with |- (?P |-- ?Q)%sac => change (P |-- P)%sac end. cancel.
  - destruct Htask. constructor; assumption.
Qed.

Lemma pending_payload__mutex_fields : forall w l m,
  (store_mutex w l m |--
    store_dll w (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "pend_list")))
      (map mutex_wait_node (mutex_pending_addrs m)) **
    (store_dll w (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "pend_list")))
      (map mutex_wait_node (mutex_pending_addrs m)) -* store_mutex w l m))%sac.
Proof.
  intros w l m. unfold store_mutex at 1. cbn zeta.
  Intros_p H.
  match goal with |- (_ |-- ?P ** _)%sac => cancel P end.
  apply_sepcon_adjoint. unfold store_mutex. cbn zeta.
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - dump_pre_spatial. exact H.
Qed.

Lemma borrow_os_unchanged__mutex_fields : forall sg st pre m suf B,
  os_mutexes st = pre ++ m :: suf ->
  (forall ptr, (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))) ptr m |--
       B ** (B -* store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))) ptr m))%sac) ->
  (os_inv sg st |-- B ** (B -* os_inv sg st))%sac.
Proof.
  intros sg st pre m suf B Hel Hpayload.
  set (w := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  unfold os_inv at 1. unfold mutex_inv at 1. Intros_p Hwf. Intros_p Hctx.
  rewrite Hel. fold w hd.
  sep_apply_l_atomic (dll_borrow_field__mutex_fields w hd pre m m suf B B eq_refl Hpayload).
  cancel B. apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 B
    (store_dll (store_mutex w) hd (map mutex_link_node (pre ++ m :: suf)))).
  unfold os_inv, mutex_inv. rewrite Hel. fold w hd.
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma borrow_os_count__mutex_fields : forall sg st pre m suf c,
  os_mutexes st = pre ++ m :: suf ->
  let field := (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt"))) in
  let new := mutex_runtime_fields m (mutex_value m) c (mutex_holder m) (mutex_original_priority m) in
  (os_inv sg st |-- store_uchar field (mutex_recursive_count m) **
    (store_uchar field c -* os_inv sg (replace_mutexes (pre ++ new :: suf) st)))%sac.
Proof.
  intros sg st pre m suf c Hel. cbn zeta.
  set (w := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  set (f := (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))).
  set (new := mutex_runtime_fields m (mutex_value m) c (mutex_holder m) (mutex_original_priority m)).
  set (st' := replace_mutexes (pre ++ new :: suf) st).
  unfold os_inv at 1. unfold mutex_inv at 1. Intros_p Hwf. Intros_p Hctx.
  rewrite Hel. fold w hd.
  sep_apply_l_atomic (dll_borrow_field__mutex_fields w hd pre m new suf
    (store_uchar f (mutex_recursive_count m)) (store_uchar f c) eq_refl
    (fun ptr => count_payload__mutex_fields w ptr m c)).
  cancel (store_uchar f (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 (store_uchar f c)
    (store_dll (store_mutex w) hd (map mutex_link_node (pre ++ new :: suf)))).
  sep_apply_l_atomic (task_frame__mutex_fields sg st (pre ++ new :: suf)).
  unfold os_inv, mutex_inv.
  cbn [st' replace_mutexes os_tasks os_mutexes os_tick os_delays os_assign os_recycle os_idle
    os_isr os_exstatus os_semaphores os_events os_dataqueues zombie_queue].
  fold w hd.
  change (tick_inv sg st') with (tick_inv sg st).
  change (delay_inv sg st') with (delay_inv sg st).
  change (assign_inv sg st') with (assign_inv sg st).
  change (exstatus_inv sg st') with (exstatus_inv sg st).
  assert (Hm : mutex_manager (os_mutexes st') = mutex_manager (pre ++ m :: suf)).
  { unfold st', new. apply count_manager__mutex_fields. }
  first [rewrite Hm | unfold new; rewrite (count_manager__mutex_fields pre m suf c)].
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
    change (task_inv sg st' |-- task_inv sg st')%sac. cancel.
  - split_pures; dump_pre_spatial; try assumption.
    apply (count_world__mutex_fields sg st pre m suf c Hel Hwf).
Qed.

Lemma payload_alignment__mutex_fields w pre m suf x px y py :
  (DLL.dllseg (store_mutex w) x px y py (map mutex_link_node (pre ++ m :: suf)) |--
    “ addr_aligned (mutex_addr m) ALIGN_SIZE ”)%sac.
Proof.
  rewrite map_app.
  change (map mutex_link_node (m :: suf)) with (mutex_link_node m :: map mutex_link_node suf).
  sep_apply_l_atomic (DLL.dllseg_split (store_mutex w) x px y py
     (map mutex_link_node pre) (mutex_link_node m :: map mutex_link_node suf)).
  Intros a b.
  simpl DLL.dllseg at 2. Intros n.
  unfold store_mutex at 1. Intros_p Hpayload.
  dump_pre_spatial. unfold ALIGN_SIZE. tauto.
Qed.

Lemma os_payload_alignment__mutex_fields sg st pre m suf :
  os_mutexes st = pre ++ m :: suf ->
  (os_inv sg st |-- “ addr_aligned (mutex_addr m) ALIGN_SIZE ”)%sac.
Proof.
  intro Hel.
  unfold os_inv, mutex_inv, DLL.store_dll.
  Intros h pt.
  rewrite Hel.
  prop_apply_p (payload_alignment__mutex_fields (pure_suspend_sched_link (task_desc_map (os_tasks st)))
    pre m suf h (mutex_list_head (os_mutex_stable sg)) (mutex_list_head (os_mutex_stable sg)) pt).
  Intros_p Ha. dump_pre_spatial. exact Ha.
Qed.


Lemma distinct_next__mutex_fields : forall u v a b,
  (store_ptr u a ** store_ptr v b |-- “ u <> v ”)%sac.
Proof.
  intros u v a b.
  destruct (Z.eq_dec u v) as [->|H].
  - intros h Hheap. exfalso. exact (dup_store_ptr v a b h Hheap).
  - dump_pre_spatial. exact H.
Qed.
