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


From Coq Require Import Strings.String micromega.Lia.

Lemma acquire_dll_nodes_nonzero__positive_acquire :
  forall p v c h q ms,
  DLL.dll_nodes_nonzero (map mutex_link_node ms) ->
  DLL.dll_nodes_nonzero (map mutex_link_node
    (mutex_runtime_update p (fun m => mutex_runtime_fields m v c h q) ms)).
Proof.
  intros p v c h q ms.
  unfold DLL.dll_nodes_nonzero.
  induction ms as [|m ms IH].
  - cbn. auto.
  - cbn [map mutex_runtime_update].
    intro H. apply Forall_cons_iff in H as [Hhead Htail].
    destruct (Z.eq_dec (mutex_addr m) p).
    + cbn [map]. constructor; assumption.
    + cbn [map]. constructor; [exact Hhead | exact (IH Htail)].
Qed.

Lemma acquire_update_projections__positive_acquire :
  forall p v c h q ms,
  let ms' := mutex_runtime_update p (fun m => mutex_runtime_fields m v c h q) ms in
  map mutex_id ms' = map mutex_id ms /\
  (forall i, map mutex_idnode (filter (fun m => Z.eqb (mutex_id m mod 16) i) ms') =
             map mutex_idnode (filter (fun m => Z.eqb (mutex_id m mod 16) i) ms)) /\
  map mutex_pending_addrs ms' = map mutex_pending_addrs ms.
Proof.
  intros p v c h q ms.
  induction ms as [|m ms [IHid [IHbucket IHwait]]].
  - cbn. auto.
  - cbn [mutex_runtime_update].
    destruct (Z.eq_dec (mutex_addr m) p);
      repeat split; try reflexivity; try (cbn [map]; congruence).
    all: intros i; cbn [filter mutex_runtime_fields mutex_id];
      destruct (Z.eqb (mutex_id m mod 16) i);
      cbn [map mutex_idnode mutex_runtime_fields mutex_addr mutex_id];
      try reflexivity; rewrite IHbucket; reflexivity.
Qed.

Lemma acquire_world_wf__positive_acquire : forall sg st p v c h q,
  os_world_wf sg st ->
  os_world_wf sg (mutex_obtain_write p v c h q st).
Proof.
  intros sg st p v c h q H.
  pose proof (acquire_update_projections__positive_acquire p v c h q (os_mutexes st))
    as [_ [_ Hwaiting]].
  assert (Heq : os_sched_owners (mutex_obtain_write p v c h q st) = os_sched_owners st).
  { unfold os_sched_owners, mutex_obtain_write, mutex_runtime_write, mutex_waiters.
    cbn [replace_mutexes os_tasks os_assign zombie_queue os_semaphores os_mutexes os_events].
    rewrite Hwaiting. reflexivity. }
  destruct H as [Hcontext Hrecycle Hidle Hnodes Hdomain].
  constructor; try assumption.
  - unfold service_slot_wf in *. simpl.
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrecycle as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros a Ha.
    unfold service_slot_wf in *. destruct (service_phase a); try assumption.
    destruct Ha as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - now rewrite Heq.
  - intro task. rewrite Heq. apply Hdomain.
Qed.

Lemma acquire_cleared_lookup__positive_acquire : forall st cached desc,
  task_desc_map (os_tasks st) cached = Some desc ->
  task_desc_map (os_tasks (mutex_task_status cached KOK st)) cached =
    Some (set_task_desc_exstatus desc KOK).
Proof.
  intros st cached desc H. unfold mutex_task_status. rewrite H.
  cbn [replace_task_desc_map os_tasks task_desc_map].
  unfold update_task_desc_map.
  destruct (Z.eq_dec cached cached); congruence.
Qed.


Lemma acquire_dllseg__positive_acquire : forall wait ms m p v c h q x px y py,
  mutex_delete_find_addr p ms = Some m ->
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ms) |--
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "val"%string))) # UShort |-> mutex_value m) **
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) # Ptr |-> mutex_holder m) **
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) # UChar |-> mutex_original_priority m) **
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) # UChar |-> mutex_recursive_count m) **
    wand (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "val"%string))) # UShort |-> v) **
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) # Ptr |-> h) **
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) # UChar |-> q) **
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) # UChar |-> c))
      (DLL.dllseg (store_mutex wait) x px y py
        (map mutex_link_node (mutex_runtime_update p
          (fun a => mutex_runtime_fields a v c h q) ms))))%sac.
Proof.
  intros wait ms.
  induction ms as [|head rest IH]; intros m p v c h q x px y py Hfind.
  - discriminate.
  - cbn [mutex_delete_find_addr mutex_runtime_update] in *.
    destruct (Z.eq_dec (mutex_addr head) p) as [Heq|Hneq].
    + injection Hfind as Hm. subst m p.
      cbn [map DLL.dllseg mutex_link_node getPtr getData].
      Intros next. subst x.
      unfold store_mutex at 1; cbn [mutex_link_node getPtr getData] in *.
      Intros.
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr head) (CNotation.FET_alias "Mutex"%string)) "val"%string))) # UShort |-> mutex_value head)%sac).
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr head) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) # Ptr |-> mutex_holder head)%sac).
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr head) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) # UChar |-> mutex_original_priority head)%sac).
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr head) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) # UChar |-> mutex_recursive_count head)%sac).
      apply_sepcon_adjoint.
      Exists next.
      unfold store_mutex; cbn [mutex_link_node getPtr getData] in *.
      cbn [mutex_runtime_fields mutex_addr mutex_value mutex_holder mutex_original_priority
        mutex_recursive_count mutex_pending_addrs].
      split_pure_spatial; [sepcon_right_assoc; repeat progress cancel | split_pures; dump_pre_spatial; intuition].
    + cbn [map DLL.dllseg mutex_link_node getPtr getData].
      Intros next. subst x.
      fold (DLL.dllseg (store_mutex wait)).
      sep_apply_l_atomic (IH m p v c h q next ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr head) (CNotation.FET_alias "Mutex"%string)) "link"%string))))%sac y py Hfind).
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "val"%string))) # UShort |-> mutex_value m)%sac).
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) # Ptr |-> mutex_holder m)%sac).
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) # UChar |-> mutex_original_priority m)%sac).
      cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) # UChar |-> mutex_recursive_count m)%sac).
      apply_sepcon_adjoint.
      Exists next.
      split_pure_spatial.
      * fold (DLL.dllseg (store_mutex wait)). sepcon_right_assoc.
        match goal with
        | |- context [wand ?A ?B] => let R := (eval unfold DLL.dllseg in B) in change R with B; sep_apply_r_atomic (derivable1_wand_elim2 A B)
        end.
        sepcon_right_assoc. repeat progress cancel.
      * split_pures; dump_pre_spatial; reflexivity.
Qed.


Lemma acquire_prio_published__positive_acquire : forall p d,
  (store_published_task p d |--
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) # UChar
      |-> tsmCurPrio (tdSchedMember d)) **
    wand ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) # UChar
      |-> tsmCurPrio (tdSchedMember d)) (store_published_task p d))%sac.
Proof.
  intros p d.
  unfold store_published_task at 1. cbn zeta.
  unfold store_task_descriptor at 1. Intros.
  unfold store_task_sched_member at 1. Intros p0.
  set (member := fun p => CNotation.LE_arrow_field
    (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor"%string))
    "task_dync_sched_member"%string).
  assert (Hdot : forall p field,
    CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (member p) field)) =
    CNotation.eval_addr_expr (CNotation.RE_addr_of
      (CNotation.LE_arrow_field (CNotation.RE_addr_of (member p)) field))).
  { intros. exact (CNotation.eval_addr_expr_congr _ _ (addr_of_arrow_field _ _)). }
  pose proof H1 as Hsched.
  change (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (member p) "sched_link"%string)) = CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (member p0) "sched_link"%string))) in H1.
  rewrite !Hdot in H1.
  apply CNotation.addr_of_arrow_field_inv in H1.
  assert (Hmember : CNotation.rvalue_expr_equiv
    (CNotation.RE_addr_of (member p)) (CNotation.RE_addr_of (member p0))).
  { eapply CNotation.rvalue_expr_equiv_trans with
      (y := CNotation.RE_const (CNotation.eval_addr_expr (CNotation.RE_addr_of (member p))) CNotation.FET_ptr).
    - apply CNotation.rvalue_expr_equiv_sym. apply eval_addr.
    - rewrite H1. apply eval_addr. }
  assert (Hprio : CNotation.eval_addr_expr
      (CNotation.RE_addr_of (CNotation.LE_dot_field (member p0) "cur_prio"%string)) =
    CNotation.eval_addr_expr
      (CNotation.RE_addr_of (CNotation.LE_dot_field (member p) "cur_prio"%string))).
  { rewrite !Hdot.
    apply CNotation.eval_addr_expr_congr.
    apply CNotation.RE_addr_of_congr.
    apply CNotation.LE_arrow_field_congr; [|reflexivity].
    apply CNotation.rvalue_expr_equiv_sym. exact Hmember. }
  unfold member in Hprio. rewrite Hprio.
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string)))
    # UChar |-> tsmCurPrio (tdSchedMember d))%sac).
  apply_sepcon_adjoint.
  unfold store_published_task, store_task_descriptor, store_task_sched_member.
  Exists p0. rewrite Hprio.
  split_pure_spatial; [sepcon_right_assoc; repeat progress cancel | split_pures; dump_pre_spatial; intuition].
Qed.

Lemma acquire_task_inv__positive_acquire : forall sg st p d,
  task_desc_map (os_tasks st) p = Some d ->
  (task_inv sg st |--
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) # UChar
      |-> tsmCurPrio (tdSchedMember d)) **
    wand ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) # UChar
      |-> tsmCurPrio (tdSchedMember d)) (task_inv sg st))%sac.
Proof.
  intros sg st p d Hd.
  unfold task_inv at 1. Intros_p Hwf.
  sep_apply_l_atomic (store_map_split store_published_task p d (task_desc_map (os_tasks st)) Hd).
  sep_apply_l_atomic (acquire_prio_published__positive_acquire p d).
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string)))
    # UChar |-> tsmCurPrio (tdSchedMember d))%sac).
  apply_sepcon_adjoint.
  unfold task_inv.
  split_pure_spatial.
  - sepcon_right_assoc.
    sep_apply_r_atomic (store_map_merge store_published_task p d (task_desc_map (os_tasks st)) Hd).
    sepcon_right_assoc.
    match goal with
    | |- context [wand ?A ?B] => sep_apply_r_atomic (derivable1_wand_elim2 A B)
    end.
    sepcon_right_assoc. repeat progress cancel.
  - dump_pre_spatial. exact Hwf.
Qed.



Lemma acquire_update_find__positive_acquire : forall p ms m f,
  mutex_delete_find_addr p ms = Some m ->
  mutex_runtime_update p f ms =
  mutex_runtime_update p (fun _ => f m) ms.
Proof.
  intros p ms. induction ms as [|a ms IH]; intros m f H.
  - discriminate.
  - cbn [mutex_delete_find_addr mutex_runtime_update] in *.
    destruct (Z.eq_dec (mutex_addr a) p).
    + now injection H as <-.
    + now rewrite (IH m f H).
Qed.

Lemma acquire_safe__positive_acquire : forall sg p msec cached seen held m d X,
  mutex_delete_find_addr p (os_mutexes held) = Some m ->
  task_desc_map (os_tasks held) cached = Some d ->
  current_task_running held ->
  Crtos_RTrans seen held ->
  mutex_holder m <> cached ->
  0 < mutex_value m ->
  safeExec (LastSeen seen) (mutex_obtain_after_get sg p msec cached) X ->
  safeExec (LastSeen (mutex_obtain_write p (mutex_value m - 1)
     (unsigned_last_nbits (mutex_recursive_count m + 1) 8) cached
     (tsmCurPrio (tdSchedMember d)) (mutex_task_status cached KOK held))) (ret KOK) X.
Proof.
  intros sg p msec cached seen held m d X Hfind Hlookup Hrunning Hrely Hholder Hval Hsafe.
  unfold mutex_obtain_after_get in Hsafe.
  apply safeExec_assertS_seq in Hsafe.
  set (final := mutex_obtain_write p (mutex_value m - 1)
     (unsigned_last_nbits (mutex_recursive_count m + 1) 8) cached
     (tsmCurPrio (tdSchedMember d)) (mutex_task_status cached KOK held)).
  eapply (highstependret_derive _ _ KOK (fun _ => LastSeen final)); [ | exact Hsafe].
  intros states [_ Hseen].
  exists (Crtos_RTrans final).
  split.
  2: { change (forall s, Crtos_RTrans final s <-> Crtos_RTrans final s). intro s; split; exact (fun H => H). }
  cbn [Monad.bind MonadErr.bind MonadErr.nrm MonadErr.nrm_nrm].
  exists (MutexObtainReturn KOK), (Crtos_RTrans final).
  split; [|cbn [Monad.ret MonadErr.ret MonadErr.nrm]; split; reflexivity].
  apply task_atomic_cmd_intro with (before := held).
  - unfold LastSeen in Hseen. apply (proj2 (Hseen held)). exact Hrely.
  - exact Hrunning.
  - cbn [mutex_obtain_locked MonadErr.nrm].
    exists m. split; [exact Hfind|].
    right. split; [exact Hholder|].
    left. split; [exact Hval|]. split; [reflexivity|].
    exists d. split; [exact Hlookup|].
    unfold final, mutex_obtain_write, mutex_runtime_write.
    unfold mutex_task_status. rewrite Hlookup.
    cbn [replace_task_desc_map os_mutexes].
    rewrite (acquire_update_find__positive_acquire p (os_mutexes held) m
      (fun old => mutex_runtime_fields old (mutex_value old - 1)
         (unsigned_last_nbits (mutex_recursive_count old + 1) 8) cached
         (tsmCurPrio (tdSchedMember d))) Hfind).
    rewrite (acquire_update_find__positive_acquire p (os_mutexes held) m
      (fun old => mutex_runtime_fields old (mutex_value m - 1)
         (unsigned_last_nbits (mutex_recursive_count m + 1) 8) cached
         (tsmCurPrio (tdSchedMember d))) Hfind).
    reflexivity.
Qed.



Lemma acquire_preserve_task_inv__positive_acquire : forall sg st ms,
  (task_inv sg st |-- task_inv sg (replace_mutexes ms st))%sac.
Proof.
  intros sg st ms. unfold task_inv.
  cbn [replace_mutexes os_tasks].
  Intros_p Hwf.
  split_pure_spatial.
  - sepcon_right_assoc. repeat progress cancel.
  - dump_pre_spatial. destruct Hwf. constructor; assumption.
Qed.

