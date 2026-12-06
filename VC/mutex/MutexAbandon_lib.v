From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
From SimpleC.SL Require Import Mem IntLib.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import MonadErr Monad MonadNotation.
Local Open Scope monad.

(** The continuation after obtaining the cached task.  This factors the approved
    abstract operation at its external getter call, without adding assumptions. *)
Definition mutex_abandon_after_get (sg : StableGlobalState) (p task : addr)
    : program (VarGlobalState -> Prop) Z :=
  assertS (mutex_runtime_entry sg p task) ;;
  outcome <- task_atomic_cmd (mutex_abandon_locked p task) ;;
  IF (snd outcome = true)
    (abs_ktask_assign ;; ret (fst outcome)) (ret (fst outcome)).

(** Encoding of the four concrete scalar fields after a local write; pending
    order and identity are kept by the existing mutex_runtime_fields operation. *)
Definition mutex_abandon_write (p value count holder priority : Z)
    (st : VarGlobalState) : VarGlobalState :=
  mutex_runtime_write p
    (fun m => mutex_runtime_fields m value count holder priority) st.

(** Continuation predicates for the two outside-critical calls. The intermediate
    state set is fixed by equality, as in the ordinary safeExec bind rule. *)
Definition mutex_abandon_get_post (sg : StableGlobalState) (p : addr)
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (task : addr) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (mutex_abandon_after_get sg p task) X.
Definition mutex_abandon_schedule_post
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (_ : unit) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (ret KOK) X.


Require Import Coq.Strings.String Coq.micromega.Lia.
From Coq Require Import Lia Strings.String.
From Coq Require Import micromega.Lia Strings.String.
Lemma found_prefix__holder_counter : forall p l m,
  mutex_delete_find_addr p l = Some m ->
  exists pre suf, l = pre ++ m :: suf /\ mutex_addr m = p /\
    Forall (fun n => mutex_addr n <> p) pre.
Proof.
  intros p l; induction l as [|a l IH]; intros m H; simpl in H; try discriminate.
  destruct (Z.eq_dec (mutex_addr a) p) as [Ha|Ha].
  - inversion H; subst a; exists nil, l; repeat split; auto.
  - destruct (IH _ H) as (pre & suf & -> & Hm & Hpre).
    exists (a :: pre), suf. repeat split; auto.
Qed.
Lemma update_prefix__holder_counter : forall p pre m suf f,
  mutex_addr m = p ->
  Forall (fun n => mutex_addr n <> p) pre ->
  mutex_runtime_update p f (pre ++ m :: suf) = pre ++ f m :: suf.
Proof.
  intros p pre; induction pre as [|a pre IH]; intros m suf f Hm Hp; simpl.
  - destruct (Z.eq_dec (mutex_addr m) p); congruence.
  - apply Forall_cons_iff in Hp as [Hne Htail]. destruct (Z.eq_dec (mutex_addr a) p); try contradiction.
    f_equal. auto.
Qed.
Lemma dll_borrow_field__holder_counter : forall w head pre old new suf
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
Lemma holder_payload__holder_counter : forall w l m,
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
Lemma count_payload__holder_counter : forall w l m c,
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
Lemma count_manager__holder_counter : forall pre m suf c,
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
Lemma count_world__holder_counter : forall sg st pre m suf c,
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
Lemma task_frame__holder_counter : forall sg st ms,
  (task_inv sg st |-- task_inv sg (replace_mutexes ms st))%sac.
Proof.
  intros sg st ms. unfold task_inv.
  Intros_p Htask.
  apply derivable1s_coq_prop_andp_r.
  - match goal with |- (?P |-- ?Q)%sac => change (P |-- P)%sac end. cancel.
  - destruct Htask. constructor; assumption.
Qed.
Lemma addr_eval_const__queued_spatial : forall p t,
  CNotation.eval_addr_expr (CNotation.RE_const p t) = p.
Proof.
  intros p t.
  pose proof (proj1 (assign_field_offset_axiom p)) as Hrepr.
  lazymatch type of Hrepr with
  | CNotation.eval_addr_expr ?R = _ =>
      pose proof (StructFieldOffsetAxiom.KTaskCNotation.eval_addr R t) as Hcast
  end.
  rewrite Hrepr in Hcast.
  apply CNotation.eval_addr_expr_congr in Hcast.
  now rewrite Hrepr in Hcast.
Qed.
Lemma dot_addr__queued_spatial : forall l f t,
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field l f)) =
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (CNotation.eval_addr_expr (CNotation.RE_addr_of l)) t) f)).
Proof.
  intros l f t.
  transitivity (CNotation.eval_addr_expr
    (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_addr_of l) f))).
  - apply CNotation.eval_addr_expr_congr.
    apply StructFieldOffsetAxiom.KTaskCNotation.addr_of_arrow_field.
  - symmetry.
    apply CNotation.eval_addr_expr_congr.
    apply CNotation.RE_addr_of_congr.
    apply CNotation.LE_arrow_field_congr; [apply StructFieldOffsetAxiom.KTaskCNotation.eval_addr|reflexivity].
Qed.
Lemma next_address__queued_spatial : forall a,
  addr_aligned a ALIGN_SIZE ->
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) = a + 16.
Proof.
  intros a Ha.
  pose proof (task_descriptor_field_offset_axiom a Ha) as H.
  unfold ktask_descriptor_field_offset_ok in H.
  assert (Hnext : (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const a (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "sched_link"%string) "node_next"%string))) = a + 16) by tauto.
  unfold sched_link_of.
  rewrite (dot_addr__queued_spatial _ "node_next"%string
    (CNotation.FET_alias "SysDoubleLinklistNode"%string)) in Hnext.
  exact Hnext.
Qed.
Lemma sched_link_inv__queued_spatial : forall a b,
  sched_link_of a = sched_link_of b -> a = b.
Proof.
  intros a b H.
  unfold sched_link_of in H.
  rewrite !(dot_addr__queued_spatial _ "sched_link"%string
    (CNotation.FET_alias "TaskDyncSchedMember"%string)) in H.
  apply CNotation.addr_of_arrow_field_inv in H.
  rewrite !addr_eval_const__queued_spatial in H.
  apply CNotation.addr_of_arrow_field_inv in H.
  now rewrite !addr_eval_const__queued_spatial in H.
Qed.
Lemma next_address_inv__queued_spatial : forall a b,
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) =
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of b) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) -> a = b.
Proof.
  intros a b H. apply sched_link_inv__queued_spatial.
  apply CNotation.addr_of_arrow_field_inv in H.
  now rewrite !addr_eval_const__queued_spatial in H.
Qed.
Lemma valid_next_implies_task_alignment__queued_spatial : forall a v,
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string))) # Ptr |-> v |--
    “ addr_aligned a ALIGN_SIZE ”)%sac.
Proof.
  intros a v.
  prop_apply_p (valid_store_ptr
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string)))) v).
  Intros_p Hv.
  set (x := (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string)))) in *.
  assert (Hx : x mod 4 = 0) by exact (proj2 (proj1 Hv)).
  assert (Ha : addr_aligned (x - 16) ALIGN_SIZE).
  { unfold addr_aligned, ALIGN_SIZE.
    replace (x - 16) with (x + (-4) * 4) by lia.
    now rewrite Z.mod_add by lia. }
  pose proof (next_address__queued_spatial (x - 16) Ha) as He.
  replace (x - 16 + 16) with x in He by lia.
  assert (Heq : a = x - 16).
  { apply next_address_inv__queued_spatial.
    change (x = (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of (x - 16)) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string)))).
    symmetry; exact He. }
  dump_pre_spatial. rewrite Heq. exact Ha.
Qed.
Lemma pending_head_extract__queued_spatial : forall T mutex waiter rest,
  (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest)) |--
  EX desc : TaskDescriptorAbs,
    “ T waiter = Some desc ” && “ addr_aligned waiter ALIGN_SIZE ” &&
    (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string)))) # Ptr |-> sched_link_of waiter) **
    wand (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string))))
      (sched_link_of waiter))  (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest))))%sac.
Proof.
  intros T mutex waiter rest.
  unfold DLL.store_dll at 1.
  Intros h pt.
  cbn [map mutex_wait_node DLL.dllseg getData getPtr].
  Intros z.
  subst h.
  change (object_wait_link_of waiter) with (sched_link_of waiter) in *.
  unfold pure_suspend_sched_link, pure_published_slink at 1.
  Intros desc.
  prop_apply_p (valid_next_implies_task_alignment__queued_spatial waiter z).
  Intros_p Hwa.
  rewrite (dot_addr__queued_spatial _ "node_next"%string
    (CNotation.FET_alias "SysDoubleLinklistNode"%string)).
  Exists desc.
  split_pure_spatial.
  2: split_pures; dump_pre_spatial; tauto.
  match goal with
  | |- (_ |-- (?cell ** _))%sac => cancel cell
  end.
  apply_sepcon_adjoint.
  unfold DLL.store_dll.
  Exists (sched_link_of waiter) pt.
  split_pure_spatial.
  2: dump_pre_spatial; tauto.
  cbn [map mutex_wait_node DLL.dllseg getData getPtr].
  Exists z.
  unfold pure_suspend_sched_link, pure_published_slink.
  Exists desc.
  split_pure_spatial.
  - cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; tauto.
Qed.
Lemma pending_head_view__queued_spatial : forall T mutex waiter rest (Q : Assertion),
  (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest)) **
  wand (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest))) Q |--
  EX desc : TaskDescriptorAbs,
    “ T waiter = Some desc ” && “ addr_aligned waiter ALIGN_SIZE ” &&
    (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string)))) # Ptr |-> sched_link_of waiter) **
    wand (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string))))
      (sched_link_of waiter)) Q)%sac.
Proof.
  intros T mutex waiter rest Q.
  match goal with |- (_ ** ?W |-- _)%sac => set (frame := W) at 1 end.
  sep_apply (pending_head_extract__queued_spatial T mutex waiter rest).
  unfold frame; clear frame.
  Intros desc.
  Exists desc.
  split_pure_spatial.
  - match goal with |- (_ |-- (?cell ** _))%sac => cancel cell end.
    apply_sepcon_adjoint.
    sep_apply_r_atomic (derivable1_wand_elim2
       (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest))) Q).
    match goal with
    | |- (_ |-- (?A ** _))%sac =>
        match goal with
        | |- (?pre |-- _)%sac =>
            match pre with
            | context [wand ?P A] => sep_apply_r_atomic (derivable1_wand_elim2 P A)
            end
        end
    end.
    cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.
Lemma pend_seg__queued_spatial : forall wait objects p m x px y py,
  mutex_delete_find_addr p objects = Some m ->
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node objects) |--
   DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)) **
   wand (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)))
    (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node objects)))%sac.
Proof.
  intros wait objects. induction objects as [|n ns IH];
    intros p m x px y py Hfind; cbn [mutex_delete_find_addr] in Hfind; [discriminate|].
  destruct (Z.eq_dec (mutex_addr n) p) as [Heq | Hneq].
  - inversion Hfind; subst n.
    cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z. subst x.
    unfold store_mutex at 1.
    Intros_p Hm.
    cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
      (map mutex_wait_node (mutex_pending_addrs m))).
    apply_sepcon_adjoint.
    Exists z.
    unfold store_mutex.
    split_pure_spatial.
    + cbn [poly_store]; sepcon_assoc_change; cancel.
    + split_pures; dump_pre_spatial; tauto.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z. subst x.
    fold (DLL.dllseg (store_mutex wait) z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string)))) y py (map mutex_link_node ns)).
    sep_apply (IH p m z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string)))) y py Hfind).
    cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
      (map mutex_wait_node (mutex_pending_addrs m))).
    apply_sepcon_adjoint.
    Exists z.
    split_pure_spatial.
    + sep_apply (derivable1_wand_elim2
        (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
          (map mutex_wait_node (mutex_pending_addrs m)))
        (DLL.dllseg (store_mutex wait) z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))))
          y py (map mutex_link_node ns))).
      fold (DLL.dllseg (store_mutex wait) z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string)))) y py (map mutex_link_node ns)).
      cbn [poly_store]; sepcon_assoc_change; cancel.
    + dump_pre_spatial; reflexivity.
Qed.
Lemma pend_dll__queued_spatial : forall wait objects p m head,
  mutex_delete_find_addr p objects = Some m ->
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node objects) |--
   DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)) **
   wand (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)))
    (DLL.store_dll (store_mutex wait) head (map mutex_link_node objects)))%sac.
Proof.
  intros wait objects p m head Hfind.
  unfold DLL.store_dll at 1.
  Intros h pt.
  sep_apply (pend_seg__queued_spatial wait objects p m h head head pt Hfind).
  cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m))).
  apply_sepcon_adjoint.
  sep_apply (derivable1_wand_elim2
    (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
      (map mutex_wait_node (mutex_pending_addrs m)))
    (DLL.dllseg (store_mutex wait) h head head pt (map mutex_link_node objects))).
  unfold DLL.store_dll.
  Exists h pt.
  split_pure_spatial; [cancel|dump_pre_spatial; tauto].
Qed.
Lemma mutex_find_new_fields__queued_spatial :
  forall objects p m v c h q,
  mutex_delete_find_addr p objects = Some m ->
  mutex_delete_find_addr p
    (mutex_runtime_update p (fun m0 => mutex_runtime_fields m0 v c h q) objects) =
    Some (mutex_runtime_fields m v c h q).
Proof.
  induction objects as [|a l IH]; intros p m v c h q H; cbn in H; [discriminate|].
  cbn [mutex_runtime_update mutex_delete_find_addr].
  destruct (Z.eq_dec (mutex_addr a) p) as [Ha|Ha].
  - inversion H; subst a.
    cbn [mutex_delete_find_addr mutex_runtime_fields mutex_addr].
    destruct (Z.eq_dec (mutex_addr m) p); congruence.
  - cbn [mutex_delete_find_addr].
    destruct (Z.eq_dec (mutex_addr a) p); [contradiction|].
    exact (IH p m v c h q H).
Qed.
Lemma update_fields_compose__queued_spatial : forall objects p v c h q v' c' h' q',
  mutex_runtime_update p (fun a => mutex_runtime_fields a v' c' h' q')
    (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
  mutex_runtime_update p (fun a => mutex_runtime_fields a v' c' h' q') objects.
Proof.
  induction objects as [|a l IH]; intros; [reflexivity|].
  cbn [mutex_runtime_update].
  destruct (Z.eq_dec (mutex_addr a) p) as [Ha|Ha].
  - cbn [mutex_runtime_update mutex_runtime_fields mutex_addr].
    destruct (Z.eq_dec (mutex_addr a) p); [reflexivity|contradiction].
  - cbn [mutex_runtime_update].
    destruct (Z.eq_dec (mutex_addr a) p); [contradiction|].
    now rewrite IH.
Qed.
Lemma write_fields_compose__queued_spatial : forall st p v c h q v' c' h' q',
  mutex_abandon_write p v' c' h' q' (mutex_abandon_write p v c h q st) =
  mutex_abandon_write p v' c' h' q' st.
Proof.
  intros; unfold mutex_abandon_write, mutex_runtime_write.
  cbn [replace_mutexes os_mutexes].
  now rewrite update_fields_compose__queued_spatial.
Qed.
Lemma update_preserves_waiters__queued_spatial : forall objects p v c h q,
   mutex_waiters (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
   mutex_waiters objects.
Proof.
  unfold mutex_waiters; induction objects as [|a l IH]; intros; [reflexivity|].
  cbn [mutex_runtime_update]. destruct (Z.eq_dec (mutex_addr a) p);
    cbn [map List.concat mutex_runtime_fields mutex_pending_addrs]; [reflexivity|].
  now rewrite IH.
Qed.
Lemma update_ids__queued_spatial : forall objects p v c h q,
  map mutex_id (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
  map mutex_id objects.
Proof.
  induction objects as [|a l IH]; intros; cbn [mutex_runtime_update]; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p);
    cbn [map mutex_runtime_fields mutex_id]; [reflexivity|].
  now rewrite IH.
Qed.
Lemma update_bucket__queued_spatial : forall objects p v c h q i,
  map mutex_idnode (filter (fun m => Z.eqb (mutex_id m mod 16) (Z.of_nat i))
    (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects)) =
  map mutex_idnode (filter (fun m => Z.eqb (mutex_id m mod 16) (Z.of_nat i)) objects).
Proof.
  induction objects as [|a l IH]; intros; cbn [mutex_runtime_update]; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p); cbn [filter mutex_runtime_fields mutex_id];
    destruct (Z.eqb (mutex_id a mod 16) (Z.of_nat i)); cbn [map].
  - reflexivity.
  - reflexivity.
  - now rewrite IH.
  - apply IH.
Qed.
Lemma update_manager__queued_spatial : forall objects p v c h q,
  mutex_manager (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
  mutex_manager objects.
Proof.
  intros. unfold mutex_manager. rewrite update_ids__queued_spatial.
  f_equal. apply map_ext. intro i. apply update_bucket__queued_spatial.
Qed.
Lemma update_world__queued_spatial : forall sg st p v c h q,
  os_world_wf sg st -> os_world_wf sg (mutex_abandon_write p v c h q st).
Proof.
  intros sg st p v c h q [Hc Hr Hi Hnd Hd].
  unfold mutex_abandon_write, mutex_runtime_write.
  assert (Hown :
    os_sched_owners (replace_mutexes
      (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) (os_mutexes st)) st) =
    os_sched_owners st).
  { unfold os_sched_owners. cbn [replace_mutexes os_mutexes os_assign os_tasks zombie_queue os_semaphores os_events].
    now rewrite update_preserves_waiters__queued_spatial. }
  constructor.
  - exact Hc.
  - unfold service_slot_wf in *. cbn [replace_mutexes os_recycle].
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hr as [desc Hdsc]. exists desc. destruct Hdsc; constructor; assumption.
  - eapply Forall_impl; [|exact Hi].
    intros a Ha. unfold service_slot_wf in *.
    destruct (service_phase a); try assumption.
    destruct Ha as [desc Hdsc]. exists desc. destruct Hdsc; constructor; assumption.
  - now rewrite Hown.
  - intro a. rewrite Hown. apply Hd.
Qed.
Lemma fields_seg__queued_spatial : forall wait objects p m v c h q x px y py,
  mutex_delete_find_addr p objects = Some m ->
  v = mutex_value m ->
  let F := fun a =>
    (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count a))%sac in
  let f := fun a => mutex_runtime_fields a v c h q in
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node objects) |--
   F m ** wand (F (f m))
     (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node (mutex_runtime_update p f objects))))%sac.
Proof.
  intros wait objects. induction objects as [|n ns IH];
    intros p m v c h q x px y py Hfind Hv;
    cbn [mutex_delete_find_addr] in Hfind; [discriminate|].
  cbn [mutex_runtime_update].
  destruct (Z.eq_dec (mutex_addr n) p) as [Heq|Hneq].
  - inversion Hfind; subst n v.
    cbn [map DLL.dllseg mutex_runtime_fields mutex_link_node mutex_addr getPtr getData].
    Intros z. subst x.
    unfold store_mutex at 1.
    Intros_p Hm.
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count m)).
    apply_sepcon_adjoint.
    Exists z.
    unfold store_mutex.
    split_pure_spatial.
    + cbn [poly_store mutex_runtime_fields mutex_addr mutex_value mutex_holder mutex_recursive_count mutex_original_priority mutex_pending_addrs]; sepcon_assoc_change; cancel.
    + split_pures; dump_pre_spatial; tauto.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z. subst x.
    fold (DLL.dllseg (store_mutex wait) z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py (map mutex_link_node ns)).
    pose proof (IH p m v c h q z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py Hfind Hv) as Hcells.
    cbv zeta in Hcells.
    sep_apply Hcells.
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count m)).
    apply_sepcon_adjoint.
    Exists z.
    split_pure_spatial.
    + fold (DLL.dllseg (store_mutex wait) z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py (map mutex_link_node (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) ns))).
      match goal with
      | |- (?pre |-- _)%sac =>
          match pre with
          | context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
          end
      end.
      cbn [poly_store]; sepcon_assoc_change; cancel.
    + dump_pre_spatial; reflexivity.
Qed.
Lemma fields_dll__queued_spatial : forall wait objects p m v c h q head,
  mutex_delete_find_addr p objects = Some m ->
  v = mutex_value m ->
  let F := fun a =>
    (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count a))%sac in
  let f := fun a => mutex_runtime_fields a v c h q in
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node objects) |--
   F m ** wand (F (f m))
     (DLL.store_dll (store_mutex wait) head (map mutex_link_node (mutex_runtime_update p f objects))))%sac.
Proof.
  intros wait objects p m v c h q head Hfind Hv.
  cbv zeta.
  unfold DLL.store_dll at 1.
  Intros first last.
  pose proof (fields_seg__queued_spatial wait objects p m v c h q first head head last Hfind Hv) as Hcells.
  cbv zeta in Hcells.
  sep_apply Hcells.
  cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  unfold DLL.store_dll.
  Exists first last.
  split_pure_spatial.
  - match goal with
  | |- (?pre |-- _)%sac => match pre with
       | context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
       end
  end.
    cbn [poly_store]; sepcon_assoc_change; cancel.
  - dump_pre_spatial.
    (* Physical link addresses and thus their nonzero facts are preserved. *)
    match goal with
    | H : _ /\ _ /\ _ /\ _ |- _ =>
        let Hshape := fresh "Hshape" in
        pose proof H as Hshape; destruct Hshape as [Ha [Hb [Hc Hnz]]]
    end.
    repeat split; try assumption.
    clear - Hnz.
    induction objects as [|n ns IH]; cbn [mutex_runtime_update map] in *; [constructor|].
    destruct (Z.eq_dec (mutex_addr n) p).
    + inversion Hnz; subst. constructor; assumption.
    + inversion Hnz; subst. constructor.
      * assumption.
      * fold (map mutex_link_node (mutex_runtime_update p
          (fun a => mutex_runtime_fields a v c h q) ns)).
        apply IH. assumption.
Qed.
Lemma task_prio_cell__queued_spatial : forall task desc,
  let P := store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) (tsmCurPrio (tdSchedMember desc)) in
  (store_published_task task desc |--
    P ** wand P (store_published_task task desc))%sac.
Proof.
  intros task desc; cbv zeta.
  unfold store_published_task at 1.
  Intros.
  unfold store_task_descriptor at 1.
  Intros.
  unfold store_task_sched_member at 1.
  Intros task0.
  assert (Heq : task0 = task).
  { apply sched_link_inv__queued_spatial. symmetry. assumption. }
  subst task0.
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) (tsmCurPrio (tdSchedMember desc))).
  apply_sepcon_adjoint.
  unfold store_published_task, store_task_descriptor, store_task_sched_member.
  Exists task.
  split_pure_spatial.
  - cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; tauto.
Qed.
Lemma task_prio_map__queued_spatial : forall T task desc,
  T task = Some desc ->
  let P := store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) (tsmCurPrio (tdSchedMember desc)) in
  (store_map store_published_task T |--
    P ** wand P (store_map store_published_task T))%sac.
Proof.
  intros T task desc Hlookup; cbv zeta.
  match goal with
  | |- (_ |-- _ ** ?W)%sac => set (ret := W) at 1
  end.
  sep_apply (store_map_split store_published_task task desc T Hlookup).
  pose proof (task_prio_cell__queued_spatial task desc) as Hcell.
  cbv zeta in Hcell.
  sep_apply Hcell.
  unfold ret; clear ret.
  match goal with |- (_ |-- (?P ** _))%sac => cancel P end.
  apply_sepcon_adjoint.
  sep_apply_r_atomic (store_map_merge store_published_task task desc T Hlookup).
  match goal with
  | |- (?pre |-- _)%sac =>
      match pre with
      | context [wand ?P (store_published_task task desc)] =>
          sep_apply_r_atomic (derivable1_wand_elim2 P (store_published_task task desc))
      end
  end.
  cbn [poly_store]; sepcon_assoc_change; cancel.
Qed.
Lemma update_task_world__queued_spatial : forall st p v c h q,
  task_world_wf st -> task_world_wf (mutex_abandon_write p v c h q st).
Proof. intros st p v c h q H; destruct H; constructor; assumption. Qed.
Lemma safe_noschedule__empty_or_recursive sg p cached seen held released X :
  safeExec (LastSeen seen) (mutex_abandon_after_get sg p cached) X ->
  Crtos_RTrans seen held ->
  current_task_running held ->
  mutex_abandon_step p cached held KOK false released ->
  safeExec (LastSeen released) (ret KOK) X.
Proof.
  intros [states [Hseen Hsafe]] Hrel Hrun Hstep.
  change (weakestpre (mutex_abandon_after_get sg p cached) X states) in Hsafe.
  unfold mutex_abandon_after_get in Hsafe.
  apply (proj1 (@wp_bind _ unit Z _ _ X states)) in Hsafe.
  apply (proj1 (@wp_assertS _ _ _ states)) in Hsafe.
  destruct Hsafe as [_ Hsafe].
  change (weakestpre
    (outcome <- task_atomic_cmd (mutex_abandon_locked p cached) ;;
      IF (snd outcome = true) (abs_ktask_assign ;; ret (fst outcome)) (ret (fst outcome))) X states)
    in Hsafe.
  apply (proj1 (@wp_bind _ (Z * bool) Z _ _ X states)) in Hsafe.
  assert (Hs : states held) by (apply (proj2 (Hseen held)); exact Hrel).
  pose proof (task_atomic_cmd_intro (mutex_abandon_locked p cached)
    states held (KOK, false) released Hs Hrun Hstep) as Hnormal.
  destruct Hsafe as [_ Hall].
  specialize (Hall _ _ Hnormal).
  cbn [fst snd] in Hall.
  change (weakestpre
     (if_else (fun _ : VarGlobalState -> Prop => false = true)
       (abs_ktask_assign ;; ret KOK) (ret KOK))
     X (Crtos_RTrans released)) in Hall.
  pose proof (program_wp_equiv _ _ (if_pure_cond_false (false = true)
       (abs_ktask_assign ;; ret KOK) (ret KOK) ltac:(discriminate))
       X X eq_refl (Crtos_RTrans released) (Crtos_RTrans released) eq_refl) as Hiff.
  apply (proj1 Hiff) in Hall.
  exists (Crtos_RTrans released).
  split; [unfold LastSeen; intro st; reflexivity|].
  exact Hall.
Qed.
Lemma runtime_fields_agree__empty_or_recursive p m ms f g :
  mutex_delete_find_addr p ms = Some m ->
  f m = g m ->
  mutex_runtime_update p f ms = mutex_runtime_update p g ms.
Proof.
  induction ms as [|a ms IH]; simpl; [discriminate|].
  destruct (Z.eq_dec (mutex_addr a) p).
  - intros H F. injection H as H; subst a. now rewrite F.
  - intros H F. f_equal. now apply IH.
Qed.
Lemma triple_dllseg__empty_or_recursive wait ms p m v h q x px y py :
  mutex_delete_find_addr p ms = Some m ->
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ms) |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
      store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
      store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (DLL.dllseg (store_mutex wait) x px y py
      (map mutex_link_node
        (mutex_runtime_update p
          (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms))))%sac.
Proof.
  revert x px y py.
  induction ms as [|a ms IH]; intros x px y py Hfind; [discriminate|].
  cbn [mutex_delete_find_addr mutex_runtime_update] in *.
  destruct (Z.eq_dec (mutex_addr a) p) as [Heq|Hneq].
  - injection Hfind as Hfind; subst m.
    cbn [map DLL.dllseg mutex_link_node getPtr getData]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms)).
    unfold store_mutex at 1. Intros_p Hpayload.
    rewrite Heq in *.
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value a)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a)).
    apply_sepcon_adjoint.
    Exists z. unfold store_mutex.
    cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count mutex_holder
      mutex_original_priority mutex_pending_addrs].
    split_pure_spatial.
    + rewrite Heq.
      fold (store_mutex wait).
      fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms)).
      sepcon_right_assoc; cancel.
      change (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms) |--
              DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms))%sac.
      cancel.
    + split_pures; dump_pre_spatial; rewrite ?Heq; tauto.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms)).
    sep_apply_l_atomic (IH z x y py Hfind).
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    apply_sepcon_adjoint.
    Exists z. split_pure_spatial.
    + fold (DLL.dllseg (store_mutex wait) z x y py
        (map mutex_link_node
          (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms))).
      sep_apply_r_atomic (derivable1_wand_elim2
        (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
          store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
          store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
        (DLL.dllseg (store_mutex wait) z x y py
          (map mutex_link_node
            (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms)))).
      sepcon_right_assoc; cancel.
    + split_pures; dump_pre_spatial; assumption.
Qed.
Lemma triple_find__empty_or_recursive ms p m v c h q :
  mutex_delete_find_addr p ms = Some m ->
  mutex_delete_find_addr p
    (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) ms) =
  Some (mutex_runtime_fields m v c h q).
Proof.
  induction ms as [|a ms IH]; simpl; [discriminate|].
  destruct (Z.eq_dec (mutex_addr a) p) as [E|E].
  - intro H. injection H as <-. simpl.
    destruct (Z.eq_dec (mutex_addr a) p); congruence.
  - intro H. simpl. destruct (Z.eq_dec (mutex_addr a) p); [congruence|].
    now apply IH.
Qed.
Lemma triple_update_twice__empty_or_recursive ms p v c h q v' h' q' :
  mutex_runtime_update p
     (fun a => mutex_runtime_fields a v' (mutex_recursive_count a) h' q')
     (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) ms) =
  mutex_runtime_update p (fun a => mutex_runtime_fields a v' c h' q') ms.
Proof.
  induction ms as [|a ms IH]; simpl; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p) as [E|E];
    cbn [mutex_runtime_update mutex_runtime_fields mutex_addr mutex_recursive_count].
  - destruct (Z.eq_dec (mutex_addr a) p); [reflexivity|congruence].
  - destruct (Z.eq_dec (mutex_addr a) p); [congruence|].
    now rewrite IH.
Qed.
Lemma triple_map__empty_or_recursive
    {A : Type} (f : MutexAbs -> A) p v h q ms :
  (forall a, f (mutex_runtime_fields a v (mutex_recursive_count a) h q) = f a) ->
  map f (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms) =
  map f ms.
Proof.
  intros H. induction ms as [|a ms IH]; simpl; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p); simpl; [now rewrite H|now rewrite IH].
Qed.
Lemma triple_manager__empty_or_recursive p v h q ms :
  mutex_manager (mutex_runtime_update p
    (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms) = mutex_manager ms.
Proof.
  unfold mutex_manager. f_equal.
  - apply triple_map__empty_or_recursive. reflexivity.
  - apply map_ext. intro k.
    induction ms as [|a ms IH]; simpl; [reflexivity|].
    destruct (Z.eq_dec (mutex_addr a) p); simpl;
    destruct (Z.eqb (mutex_id a mod 16) (Z.of_nat k)); simpl;
    now try rewrite IH.
Qed.
Lemma triple_os_wf__empty_or_recursive sg st p v h q :
  os_world_wf sg st ->
  os_world_wf sg (mutex_runtime_write p
    (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st).
Proof.
  set (updated := mutex_runtime_write p
    (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st).
  assert (Howners : os_sched_owners updated = os_sched_owners st).
  { unfold updated, os_sched_owners, mutex_runtime_write, replace_mutexes, mutex_waiters.
    cbn [os_tasks os_assign zombie_queue os_semaphores os_events os_mutexes].
    rewrite triple_map__empty_or_recursive; reflexivity. }
  intros H. destruct H as [Hctx Hrec Hidle Hdup Hdom].
  constructor; try assumption.
  - unfold service_slot_wf in *. cbn [updated mutex_runtime_write replace_mutexes os_recycle].
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrec as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros a Ha.
    unfold service_slot_wf in *. destruct (service_phase a); try assumption.
    destruct Ha as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - now rewrite Howners.
  - intro t. rewrite Howners. apply Hdom.
Qed.
Lemma triple_nonzero__empty_or_recursive p v h q ms :
  DLL.dll_nodes_nonzero (map mutex_link_node ms) ->
  DLL.dll_nodes_nonzero
    (map mutex_link_node
      (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms)).
Proof.
  unfold DLL.dll_nodes_nonzero.
  induction ms as [|a ms IH]; simpl; [tauto|].
  intro H. inversion H as [|? ? Hfirst Hrest]; subst.
  destruct (Z.eq_dec (mutex_addr a) p); simpl; constructor;
    first [exact Hfirst | exact Hrest | now apply IH].
Qed.
Lemma triple_os_borrow__empty_or_recursive sg st p m v h q :
  mutex_delete_find_addr p (os_mutexes st) = Some m ->
  (os_inv sg st |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
     store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (os_inv sg (mutex_runtime_write p
      (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st)))%sac.
Proof.
  intro Hfind.
  unfold os_inv at 1. Intros_p Hwf.
  unfold mutex_inv at 1. Intros_p Hctx.
  unfold DLL.store_dll at 1. Intros nh pt.
  set (wait := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  sep_apply_l_atomic (triple_dllseg__empty_or_recursive wait (os_mutexes st)
    p m v h q nh hd hd pt Hfind).
  cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
  cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
  apply_sepcon_adjoint.
  unfold os_inv, mutex_inv.
  cbn [mutex_runtime_write replace_mutexes os_mutexes os_tasks os_events
       os_semaphores os_dataqueues os_tick os_assign os_delays zombie_queue
       os_recycle os_idle os_isr os_exstatus].
  rewrite triple_manager__empty_or_recursive.
  unfold DLL.store_dll at 1.
  Exists nh pt.
  split_pure_spatial.
  - fold wait hd. sepcon_right_assoc. sep_apply_r_atomic (derivable1_wand_elim2
      (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
       store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
       store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
      (DLL.dllseg (store_mutex wait) nh hd hd pt
        (map mutex_link_node (mutex_runtime_update p
          (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) (os_mutexes st))))).
    set (updated := mutex_runtime_write p
      (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st).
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
    try assumption; try solve [apply triple_os_wf__empty_or_recursive; assumption];
    destruct H as [Hhd [Hpt [Hnh Hnon]]].
    split; [exact Hhd|]. split; [exact Hpt|]. split; [exact Hnh|].
    apply triple_nonzero__empty_or_recursive. exact Hnon.
Qed.
Lemma update_found__wake_transition (p : addr) (objects : MutexState)
    (m : MutexAbs) (f g : MutexAbs -> MutexAbs) :
  mutex_delete_find_addr p objects = Some m ->
  In (f m) (mutex_runtime_update p f objects) /\
  (f m = g m -> mutex_runtime_update p f objects = mutex_runtime_update p g objects).
Proof.
  induction objects as [|h t IH]; simpl; [discriminate|].
  destruct (Z.eq_dec (mutex_addr h) p); intro Hfind.
  - inversion Hfind; subst. split; [left; reflexivity|].
    intro Heq. rewrite Heq. reflexivity.
  - specialize (IH Hfind). destruct IH as [Hin Heq].
    split; [right; exact Hin|]. intro Hfg. rewrite (Heq Hfg). reflexivity.
Qed.
Lemma pending_head_nonzero__wake_transition (p : addr) :
  0 <= p -> mutex_pending_head p <> NULL_PTR.
Proof.
  intros Hp Hzero.
  assert (Ha : addr_aligned (-20) ALIGN_SIZE) by reflexivity.
  pose proof (mutex_field_offset_axiom (-20) Ha) as Hlayout.
  unfold mutex_field_offset_ok in Hlayout.
  destruct Hlayout as [_ [_ [_ [_ [_ [_ [_ [Hpend _]]]]]]]].
  assert (Heq : mutex_pending_head p = mutex_pending_head (-20)).
  { unfold mutex_pending_head in *. rewrite Hpend, Hzero. reflexivity. }
  unfold mutex_pending_head in Heq.
  apply CNotation.addr_of_arrow_field_inv in Heq.
  assert (Hconst : forall q, CNotation.eval_addr_expr
      (CNotation.RE_const q (CNotation.FET_alias "Mutex"%string)) = q).
  { intro q.
    pose proof (proj1 (assign_field_offset_axiom q)) as Hassign.
    pose proof (KTaskCNotation.eval_addr
      (CNotation.RE_addr_of
        (CNotation.LE_arrow_field
          (CNotation.RE_const q (CNotation.FET_alias "Assign"%string))
          "os_assign_ready_vector"%string)) (CNotation.FET_alias "Mutex"%string)) as Heval.
    rewrite Hassign in Heval.
    apply CNotation.eval_addr_expr_congr in Heval.
    rewrite Hassign in Heval. exact Heval. }
  rewrite !Hconst in Heq. lia.
Qed.
Lemma wake_step__wake_transition p task held original waiter rest desc after :
  mutex_delete_find_addr p (os_mutexes held) = Some original ->
  task = mutex_holder original ->
  unsigned_last_nbits (mutex_recursive_count original - 1) 8 = 0 ->
  mutex_pending_addrs original = waiter :: rest ->
  task_desc_map (os_tasks held) waiter = Some desc ->
  linklist_resume_head_effect (mutex_pending_head p)
    (mutex_abandon_write p (mutex_value original) 1 waiter (tsmCurPrio (tdSchedMember desc)) held)
    after ->
  mutex_abandon_step p task held KOK true after.
Proof.
  intros Hfound Hholder Hcount Hwaiting Hdesc Heffect.
  exists original. split; [exact Hfound|].
  right. split; [exact Hholder|]. split; [reflexivity|].
  right. split; [exact Hcount|]. right.
  exists waiter, rest, desc.
  split; [exact Hwaiting|]. split; [exact Hdesc|]. split; [reflexivity|].
  unfold mutex_abandon_write, mutex_runtime_write in Heffect |- *.
  erewrite <- (proj2 (update_found__wake_transition p (os_mutexes held) original _ _ Hfound)).
  - exact Heffect.
  - reflexivity.
Qed.
Lemma schedule__wake_transition sg p task seen held after X :
  Crtos_RTrans seen held -> current_task_running held ->
  mutex_abandon_step p task held KOK true after ->
  safeExec (LastSeen seen) (mutex_abandon_after_get sg p task) X ->
  safeExec (LastSeen after) abs_ktask_assign (mutex_abandon_schedule_post X).
Proof.
  intros Hrel Hrun Hstep Hsafe.
  unfold mutex_abandon_after_get in Hsafe.
  apply safeExec_assertS_seq in Hsafe.
  eapply (highstepbind_derive _ _ _ (KOK, true) (LastSeen after)) in Hsafe.
  2:{ intros states [_ Hstates].
      exists (Crtos_RTrans after). split.
      - eapply task_atomic_cmd_intro with (before := held).
        + unfold LastSeen in Hstates. apply (proj2 (Hstates held)). exact Hrel.
        + exact Hrun.
        + exact Hstep.
      - unfold LastSeen. intro t; split; trivial. }
  cbn [fst snd] in Hsafe.
  rewrite (if_pure_cond_true _ _ _ eq_refl) in Hsafe.
  unfold safeExec, safe in Hsafe |- *.
  destruct Hsafe as [states [Hobs Hwp]].
  exists states. split; [exact Hobs|].
  change (weakestpre (abs_ktask_assign ;; ret KOK) X states) in Hwp.
  unfold seq in Hwp.
  apply (proj1 (wp_bind abs_ktask_assign (fun _ => ret KOK) X states)) in Hwp.
  change (weakestpre abs_ktask_assign (mutex_abandon_schedule_post X) states).
  eapply wp_conseq; [|exact Hwp].
  intros [] s Hret. unfold mutex_abandon_schedule_post, safeExec, safe.
  exists s. split; [reflexivity|exact Hret].
Qed.
