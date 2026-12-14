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
