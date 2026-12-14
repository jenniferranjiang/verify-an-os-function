From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
From SimpleC.SL Require Import Mem IntLib.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import MonadErr Monad MonadNotation.
Local Open Scope monad.

(** The continuation following the first status observation retains both
    possible post-schedule paths of the approved abstract program. *)
Definition mutex_obtain_after_observed (sg : StableGlobalState) (p task observed : Z)
    : program (VarGlobalState -> Prop) Z :=
  IF (observed <> KOK)
    (abs_mutex_read_status sg task)
    (assertS (mutex_runtime_entry sg p task) ;;
     task_atomic_cmd (mutex_obtain_recheck_locked p task)).

Definition mutex_obtain_after_schedule (sg : StableGlobalState) (p task : Z)
    : program (VarGlobalState -> Prop) Z :=
  observed <- abs_mutex_read_status sg task ;;
  mutex_obtain_after_observed sg p task observed.

Definition mutex_obtain_after_get (sg : StableGlobalState) (p msec task : Z)
    : program (VarGlobalState -> Prop) Z :=
  let ticks := mutex_wait_ticks msec in
  assertS (mutex_obtain_entry sg p task ticks) ;;
  action <- task_atomic_cmd (mutex_obtain_locked p task ticks) ;;
  match action with
  | MutexObtainReturn result => ret result
  | MutexObtainWait => abs_ktask_assign ;; mutex_obtain_after_schedule sg p task
  end.

(** Callee postconditions specialize the safeExec bind continuation to
    each observed abstract result and its post-state set. *)
Definition mutex_obtain_get_post (sg : StableGlobalState) (p msec : Z)
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (task : Z) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (mutex_obtain_after_get sg p msec task) X.

Definition mutex_obtain_schedule_post (sg : StableGlobalState) (p task : Z)
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (_ : unit) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (mutex_obtain_after_schedule sg p task) X.

(** Updates the concrete scalar fields while preserving object identity
    and pending order, using the shared mutex runtime update. *)
Definition mutex_obtain_write (p value count holder priority : Z)
    (st : VarGlobalState) : VarGlobalState :=
  mutex_runtime_write p (fun m => mutex_runtime_fields m value count holder priority) st.

From Coq Require Import Strings.String Lia.

Lemma rec_write_projections__recursive_acquire :
  forall (A : Type) (proj : MutexAbs -> A) p m count objects,
    (forall a, proj (mutex_runtime_fields a (mutex_value m) count
             (mutex_holder m) (mutex_original_priority m)) = proj a) ->
    map proj (mutex_runtime_update p (fun a =>
      mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
        (mutex_original_priority m)) objects) = map proj objects.
Proof.
  intros A proj p m count objects Hproj.
  induction objects as [|a rest IH]; simpl; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p); simpl; [rewrite Hproj|rewrite IH]; reflexivity.
Qed.

Lemma rec_manager__recursive_acquire : forall p m count objects,
  mutex_manager (mutex_runtime_update p (fun a =>
      mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
        (mutex_original_priority m)) objects) = mutex_manager objects.
Proof.
  intros p m count objects.
  unfold mutex_manager. f_equal.
  - apply rec_write_projections__recursive_acquire; reflexivity.
  - apply map_ext. intro n.
    induction objects as [|a rest IH]; simpl; [reflexivity|].
    destruct (Z.eq_dec (mutex_addr a) p); simpl;
      destruct (Z.eqb (mutex_id a mod 16) (Z.of_nat n)); simpl;
      try rewrite IH; reflexivity.
Qed.

Lemma rec_world__recursive_acquire : forall sg st p m count,
  os_world_wf sg st ->
  os_world_wf sg (mutex_obtain_write p (mutex_value m) count
                  (mutex_holder m) (mutex_original_priority m) st).
Proof.
  intros sg st p m count [Hctx Hrecycler Hidle Hnodup Hdomain].
  assert (Howners :
    os_sched_owners (mutex_obtain_write p (mutex_value m) count
                        (mutex_holder m) (mutex_original_priority m) st) =
    os_sched_owners st).
  { unfold os_sched_owners, mutex_waiters, mutex_obtain_write, mutex_runtime_write.
    cbn [replace_mutexes os_tasks os_assign zombie_queue os_semaphores os_mutexes os_events].
    rewrite (rec_write_projections__recursive_acquire _ mutex_pending_addrs p m count) by reflexivity.
    reflexivity. }
  constructor.
  - exact Hctx.
  - unfold service_slot_wf in *. simpl in *.
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrecycler as [d Hd]. exists d. destruct Hd. constructor; assumption.
  - eapply Forall_impl; [|exact Hidle]. intros a Ha.
    unfold service_slot_wf in *. destruct (service_phase a); try assumption.
    destruct Ha as [d Hd]. exists d. destruct Hd. constructor; assumption.
  - rewrite Howners; exact Hnodup.
  - rewrite Howners; exact Hdomain.
Qed.

Lemma rec_dll__recursive_acquire : forall wait objects p m count x px y py,
  mutex_addr m = p ->
  mutex_delete_find_addr p objects = Some m ->
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node objects) |--
  (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) # UChar |-> mutex_recursive_count m **
  (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string)))) count -*
   DLL.dllseg (store_mutex wait) x px y py
     (map mutex_link_node (mutex_runtime_update p (fun a =>
        mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
          (mutex_original_priority m)) objects))))%sac.
Proof.
  intros wait objects. induction objects as [|a rest IH];
    intros p m count x px y py Haddr Hfind; [discriminate|].
  cbn [mutex_delete_find_addr] in Hfind.
  cbn [mutex_runtime_update].
  destruct (Z.eq_dec (mutex_addr a) p) as [Heq | Hneq].
  - inversion Hfind; subst a. subst p.
    cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z.
    unfold store_mutex at 1. Intros.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node rest)).
    cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) # UChar |-> mutex_recursive_count m)%sac).
    apply_sepcon_adjoint.
    Exists z.
    unfold store_mutex. cbn [mutex_runtime_fields mutex_addr mutex_value mutex_holder mutex_original_priority mutex_recursive_count mutex_pending_addrs].
    split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; intuition].
    all: change (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node rest) |-- DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node rest))%sac; cancel.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node rest)).
    sep_apply_l_atomic (IH p m count z x y py Haddr Hfind).
    cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) # UChar |-> mutex_recursive_count m)%sac).
    apply_sepcon_adjoint.
    sep_apply_l_atomic (derivable1_wand_elim2
      ((store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string)))) count)%sac)
      (DLL.dllseg (store_mutex wait) z x y py
        (map mutex_link_node (mutex_runtime_update p (fun a =>
           mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
             (mutex_original_priority m)) rest)))).
    Exists z.
    fold (DLL.dllseg (store_mutex wait) z x y py
        (map mutex_link_node (mutex_runtime_update p (fun a =>
           mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
             (mutex_original_priority m)) rest))).
    split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
Qed.

Lemma rec_identity__recursive_acquire : forall objects p m,
  mutex_delete_find_addr p objects = Some m ->
  mutex_runtime_update p (fun a =>
       mutex_runtime_fields a (mutex_value m) (mutex_recursive_count m)
         (mutex_holder m) (mutex_original_priority m)) objects = objects.
Proof.
  induction objects as [|a rest IH]; intros p m Hfind; [discriminate|].
  simpl in *. destruct (Z.eq_dec (mutex_addr a) p).
  - inversion Hfind; subst a. destruct m; reflexivity.
  - rewrite (IH _ _ Hfind). reflexivity.
Qed.

Lemma rec_nodes__recursive_acquire : forall objects p m count,
  DLL.dll_nodes_nonzero (map mutex_link_node objects) ->
  DLL.dll_nodes_nonzero
    (map mutex_link_node (mutex_runtime_update p (fun a =>
        mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
          (mutex_original_priority m)) objects)).
Proof.
  induction objects as [|a rest IH]; intros p m count Hnz; [exact Hnz|].
  unfold DLL.dll_nodes_nonzero in *. simpl in *.
  inversion Hnz; subst. destruct (Z.eq_dec (mutex_addr a) p); simpl; constructor; auto.
Qed.

Lemma rec_borrow_dll__recursive_acquire : forall wait objects p m count head,
  mutex_addr m = p ->
  mutex_delete_find_addr p objects = Some m ->
  let addr_count := CNotation.eval_addr_expr (CNotation.RE_addr_of
    (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string))
      "recursive_cnt"%string)) in
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node objects) |--
   store_uchar addr_count (mutex_recursive_count m) **
   (store_uchar addr_count count -*
     DLL.store_dll (store_mutex wait) head
       (map mutex_link_node (mutex_runtime_update p (fun a =>
          mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
            (mutex_original_priority m)) objects))))%sac.
Proof.
  intros wait objects p m count head Haddr Hfind addr_count.
  unfold DLL.store_dll. Intros h pt.
  sep_apply_l_atomic (rec_dll__recursive_acquire wait objects p m count h head head pt Haddr Hfind).
  fold addr_count.
  cancel (store_uchar addr_count (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2
    (store_uchar addr_count count)
    (DLL.dllseg (store_mutex wait) h head head pt
      (map mutex_link_node (mutex_runtime_update p (fun a =>
          mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
            (mutex_original_priority m)) objects)))).
  Exists h pt.
  split_pure_spatial.
  - sepcon_right_assoc; cancel.
  - split_pures; dump_pre_spatial; try assumption.
    destruct H as [Hhead [Hpt [Hh Hnodes]]].
    repeat split; try assumption. apply rec_nodes__recursive_acquire; assumption.
Qed.

Lemma rec_borrow_world__recursive_acquire : forall sg st p m count,
  mutex_addr m = p ->
  mutex_delete_find_addr p st.(os_mutexes) = Some m ->
  let addr_count := CNotation.eval_addr_expr (CNotation.RE_addr_of
    (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string))
      "recursive_cnt"%string)) in
  (os_inv sg st |--
    store_uchar addr_count (mutex_recursive_count m) **
    (store_uchar addr_count count -*
      os_inv sg (mutex_obtain_write p (mutex_value m) count (mutex_holder m)
        (mutex_original_priority m) st)))%sac.
Proof.
  intros sg st p m count Haddr Hfind addr_count.
  set (out := mutex_obtain_write p (mutex_value m) count (mutex_holder m)
      (mutex_original_priority m) st).
  unfold os_inv at 1. unfold mutex_inv at 1.
  Intros_p Hworld. Intros_p Hmutex.
  pose proof (rec_borrow_dll__recursive_acquire
    (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
    st.(os_mutexes) p m count sg.(os_mutex_stable).(mutex_list_head) Haddr Hfind) as Hdll.
  cbn zeta in Hdll. sep_apply_l_atomic Hdll.
  fold addr_count. fold out.
  cancel (store_uchar addr_count (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  match goal with |- context [(?cell -* ?restore)%sac] =>
    sep_apply_l_atomic (derivable1_wand_elim2 cell restore)
  end.
  assert (Hw' : os_world_wf sg out) by (unfold out; apply rec_world__recursive_acquire; exact Hworld).
  assert (Hm' : mutex_manager out.(os_mutexes) = mutex_manager st.(os_mutexes)).
  { unfold out, mutex_obtain_write, mutex_runtime_write.
    change (mutex_manager (mutex_runtime_update p (fun a =>
      mutex_runtime_fields a (mutex_value m) count (mutex_holder m)
        (mutex_original_priority m)) st.(os_mutexes)) = mutex_manager st.(os_mutexes)).
    apply rec_manager__recursive_acquire. }
  assert (Htask : task_world_wf st -> task_world_wf out).
  { intros H. destruct H. constructor; assumption. }
  unfold os_inv, mutex_inv. rewrite Hm'.
  assert (Hsame_tick : tick_inv sg out = tick_inv sg st) by reflexivity.
  assert (Hsame_delay : delay_inv sg out = delay_inv sg st) by reflexivity.
  assert (Hsame_assign : assign_inv sg out = assign_inv sg st) by reflexivity.
  assert (Hsame_ex : exstatus_inv sg out = exstatus_inv sg st) by reflexivity.
  rewrite Hsame_tick, Hsame_delay, Hsame_assign, Hsame_ex.
  unfold task_inv at 1. Intros_p Htask_in.
  unfold task_inv.
  split_pure_spatial.
  - sepcon_right_assoc; cancel.
    cbn [out mutex_obtain_write mutex_runtime_write replace_mutexes os_tasks os_mutexes os_semaphores os_dataqueues os_events os_isr os_idle os_recycle zombie_queue]; sepcon_right_assoc; cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma rec_write_selection__recursive_acquire : forall objects p m f g,
  mutex_delete_find_addr p objects = Some m ->
  f m = g m ->
  mutex_runtime_update p f objects = mutex_runtime_update p g objects.
Proof.
  induction objects as [|a rest IH]; intros p m f g Hfind Heq; [discriminate|].
  simpl in *. destruct (Z.eq_dec (mutex_addr a) p).
  - inversion Hfind; subst a. rewrite Heq. reflexivity.
  - rewrite (IH _ _ _ _ Hfind Heq). reflexivity.
Qed.

Lemma rec_success__recursive_acquire : forall sg p msec cached seen held original X,
  mutex_delete_find_addr p held.(os_mutexes) = Some original ->
  mutex_holder original = cached ->
  mutex_recursive_count original <> 255 ->
  Crtos_RTrans seen held ->
  current_task_running held ->
  safeExec (LastSeen seen) (mutex_obtain_after_get sg p msec cached) X ->
  safeExec (LastSeen
      (mutex_obtain_write p (mutex_value original)
        (unsigned_last_nbits (mutex_recursive_count original + 1) 8)
        (mutex_holder original) (mutex_original_priority original)
        (mutex_task_status cached KOK held))) (ret KOK) X.
Proof.
  intros sg p msec cached seen held original X Hfind Hholder Hcount Hrel Hrun Hexec.
  destruct Hexec as (before & Hbefore & Hwp).
  unfold safe, mutex_obtain_after_get in Hwp.
  apply (proj1 (wp_bind _ _ _ before)) in Hwp.
  apply (proj1 (wp_assertS _ _ before)) in Hwp.
  destruct Hwp as [_ Hwp].
  apply (proj1 (wp_bind _ _ _ before)) in Hwp.
  assert (Hin : before held).
  { apply (proj2 (Hbefore held)). exact Hrel. }
  set (after := mutex_obtain_write p (mutex_value original)
      (unsigned_last_nbits (mutex_recursive_count original + 1) 8)
      (mutex_holder original) (mutex_original_priority original)
      (mutex_task_status cached KOK held)).
  assert (Hstep : (mutex_obtain_locked p cached (mutex_wait_ticks msec)).(MonadErr.nrm)
       held (MutexObtainReturn KOK) after).
  { simpl. exists original. split; [exact Hfind|].
    left. split; [exact Hholder|]. right.
    split; [exact Hcount|]. split; [reflexivity|].
    unfold after, mutex_obtain_write, mutex_runtime_write.
    f_equal. eapply rec_write_selection__recursive_acquire; [|reflexivity].
    unfold mutex_task_status. destruct (held.(os_tasks).(task_desc_map) cached);
      exact Hfind. }
  destruct Hwp as [_ Hwp].
  specialize (Hwp _ _ (task_atomic_cmd_intro
      (mutex_obtain_locked p cached (mutex_wait_ticks msec))
      before held (MutexObtainReturn KOK) after Hin Hrun Hstep)).
  exists (Crtos_RTrans after). split; [change (forall state, Crtos_RTrans after state <-> Crtos_RTrans after state); tauto|exact Hwp].
Qed.
