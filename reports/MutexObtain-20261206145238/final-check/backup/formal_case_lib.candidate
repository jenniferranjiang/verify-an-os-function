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
From Coq Require Import Strings.String Lia.
Require Import Coq.micromega.Lia Coq.Strings.String.
From Coq Require Import Lia Strings.String.
From Coq Require Import Strings.String Sorting.Permutation micromega.Lia.
From Coq Require Import String.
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
Lemma borrow_mutex_seg__initial_status_holder :
  forall wait (slot : MutexAbs -> Assertion),
  (forall x m, (store_mutex wait x m |--
    slot m ** (slot m -* store_mutex wait x m))%sac) ->
  forall ms x px y py p m,
    mutex_delete_find_addr p ms = Some m ->
    (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ms) |--
    slot m ** (slot m -* DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ms)))%sac.
Proof.
  intros wait slot Hslot ms. induction ms as [|a rest IH]; intros x px y py p m Hfind.
  - discriminate.
  - cbn [mutex_delete_find_addr] in Hfind.
    destruct (Z.eq_dec (mutex_addr a) p) as [Hp | Hne].
    + injection Hfind as <-.
      cbn [map DLL.dllseg]. Intros z.
      fold (@DLL.dllseg MutexAbs (store_mutex wait)).
      sep_apply_l_atomic (Hslot x a).
      cancel (slot a).
      apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim2 (slot a) (store_mutex wait x a)).
      Exists z. cbn [mutex_link_node getData getPtr]. split_pure_spatial; [sepcon_assoc_change; cancel|split_pures; dump_pre_spatial; assumption].
    + cbn [map DLL.dllseg]. Intros z.
      fold (@DLL.dllseg MutexAbs (store_mutex wait)).
      sep_apply_l_atomic (IH z x y py p m Hfind).
      cancel (slot m).
      apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim2 (slot m)
        (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node rest))).
      Exists z. cbn [mutex_link_node getData getPtr]. split_pure_spatial; [sepcon_assoc_change; cancel|split_pures; dump_pre_spatial; assumption].
      match goal with |- (?P |-- _)%sac => change (P |-- P)%sac; cancel end.
Qed.
Lemma borrow_mutex_list__initial_status_holder :
  forall wait (slot : MutexAbs -> Assertion),
  (forall x m, (store_mutex wait x m |--
    slot m ** (slot m -* store_mutex wait x m))%sac) ->
  forall ms h p m,
    mutex_delete_find_addr p ms = Some m ->
    (DLL.store_dll (store_mutex wait) h (map mutex_link_node ms) |--
    slot m ** (slot m -* DLL.store_dll (store_mutex wait) h (map mutex_link_node ms)))%sac.
Proof.
  intros wait slot Hslot ms head p m Hfind.
  unfold DLL.store_dll. Intros h pt.
  sep_apply_l_atomic (borrow_mutex_seg__initial_status_holder wait slot Hslot ms
    h head head pt p m Hfind).
  cancel (slot m).
  apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 (slot m)
    (DLL.dllseg (store_mutex wait) h head head pt (map mutex_link_node ms))).
  Exists h pt. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma borrow_mutex_slot__initial_status_holder :
  forall sg st (slot : MutexAbs -> Assertion) p m,
  (forall x a,
    (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))) x a |--
    slot a ** (slot a -* store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))) x a))%sac) ->
  mutex_delete_find_addr p (os_mutexes st) = Some m ->
  (os_inv sg st |-- slot m ** (slot m -* os_inv sg st))%sac.
Proof.
  intros sg st slot p m Hslot Hfind.
  unfold os_inv at 1; unfold mutex_inv at 1. Intros.
  sep_apply_l_atomic (borrow_mutex_list__initial_status_holder _ slot Hslot _
    (mutex_list_head (os_mutex_stable sg)) p m Hfind).
  cancel (slot m).
  apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 (slot m)
    (DLL.store_dll (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))))
      (mutex_list_head (os_mutex_stable sg)) (map mutex_link_node (os_mutexes st)))).
  unfold os_inv, mutex_inv. split_pure_spatial; [sepcon_assoc_change; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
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
Lemma borrow_exstatus__early_status_failures :
  (forall sg held (p : addr) desc new,
    task_desc_map (os_tasks held) p = Some desc ->
    os_inv sg held |--
      (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> tdExstatus desc **
      wand (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string))))) new)
        (os_inv sg (mutex_task_status p new held)))%sac.
Proof.
  intros sg0 held0 p0 desc0 new Hlookup0.
  unfold mutex_task_status; rewrite Hlookup0.
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d new) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d new); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d new) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st)).
  { intros st p d   Hlookup Hwf.
    unfold replace_task_desc_map; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d  a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d new) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d new) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall sg st p d,
    st.(os_tasks).(task_desc_map) p = Some d -> os_world_wf sg st ->
    os_world_wf sg (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st)).
  { intros sg st p d Hlookup Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      destruct (Z.eq_dec q p) as [->|Hne].
      - rewrite Hlookup in He. inversion He; subst e.
        exists (set_task_desc_exstatus d new). constructor; simpl; try assumption.
        unfold replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
      - exists e. constructor; try assumption.
        unfold replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec q p); congruence. }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st)
        (os_idle_entry sg)) (os_idle st)).
      rewrite Forall_forall. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (set_task_desc_exstatus d new)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : ( forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, DLL.dllseg P x px y py nodes |-- DLL.dllseg Q x px y py nodes)%sac).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [DLL.dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [DLL.dllseg]. fold (@DLL.dllseg A P) (@DLL.dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change ((DLL.dllseg Q z x y py rest |-- DLL.dllseg Q z x y py rest)%sac). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : ( forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes)%sac).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : ( forall T p d  status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d new) T) status l q)%sac).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : ( forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d new) T) tasks)%sac).
  { intros T p d  tasks Hl.
    assert (Hdet : ( forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d new) T) q)%sac).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems)%sac).
  { intros P Q HP sst sems.
    assert (Hpay : ( forall l v, store_semaphore P l v |-- store_semaphore Q l v)%sac).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Semaphore"%string))) ("pend_list"%string)))))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Semaphore"%string))) ("pend_list"%string))))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Semaphore"%string))) ("pend_list"%string))))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : ( forall l v, store_mutex P l v |-- store_mutex Q l v)%sac).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Mutex"%string))) ("pend_list"%string)))))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Mutex"%string))) ("pend_list"%string))))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Mutex"%string))) ("pend_list"%string))))) (map mutex_wait_node (mutex_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : ( forall l v, store_event P l v |-- store_event Q l v)%sac).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Event"%string))) ("pend_list"%string)))))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Event"%string))) ("pend_list"%string))))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Event"%string))) ("pend_list"%string))))) (map event_wait_node (event_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : ( forall T p d  head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d new) T) head vals)%sac).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : ( forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st))%sac).
  { intros sg st p d   Hl.
    unfold assign_inv, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : ( forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st))%sac).
  { intros sg st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold replace_task_desc_map; cbn; cancel|]. split_pures; dump_pre_spatial.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d new)
      (task_desc_map (os_tasks st))) (delay_inactive_map (os_delays st))
      (delay_active_nodes (os_delays st)) (os_tick st)).
    destruct Hw as [Hz Hi Ha Hsorted Hstatus Hwindow]. constructor; auto.
    - intros q e He. unfold update_task_desc_map in He.
      destruct (Z.eq_dec q p) as [->|Hne].
      + inversion He; subst e. exact (Hz p d Hl).
      + exact (Hz q e He).
    - intros a info Hinfo. destruct (Hi a info Hinfo) as [e [He Hd]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr info) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d new); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d new); simpl; tauto.
      + exists e; tauto.
  }
 set (Drest := ( fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + sizeof(("StackRegisterContext"%string)) <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("task_dync_sched_member"%string)) ("sched_link"%string))))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("stack_point"%string)))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("event_id_trigger"%string)))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("event_mode"%string)))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("task_dync_sched_member"%string)) ("delay"%string)))) # Ptr |-> d.(tdDelay) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("Done"%string)))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : ( forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> d.(tdExstatus) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : ( forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> new ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d new))%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
set (R := (
    “ os_world_wf sg0 held0 /\ task_world_wf held0 ” &&
    IDNode.store_idmanager sg0.(os_task_stable).(task_stable_ids)
      held0.(os_tasks).(task_idmanager_abs) sg0.(os_task_stable).(task_idmanager_ptr) **
    DLL.store_dll pure_task_link_member sg0.(os_task_stable).(task_list_head)
      (task_link_nodes held0.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task held0.(os_tasks).(task_desc_map) p0 **
    Drest p0 desc0 **
    store_owned_sched_nodes held0.(os_tasks).(task_desc_map) held0.(os_tasks).(sched_owned_tasks) **
    store_task_done sg0.(os_task_stable).(task_done_ptr)
      sg0.(os_task_stable).(task_done_abs) **
    tick_inv sg0 held0 **
    delay_inv sg0 held0 **
    assign_inv sg0 held0 **
    store_prio_lookup_table **
    store_zombie_queue held0.(os_tasks).(task_desc_map)
      sg0.(os_zombie_head) held0.(zombie_queue) **
    sg0.(os_recycler_slot) # Int |-> held0.(os_recycle).(service_id) **
    IntArray.full sg0.(os_idle_array) CORE_COUNT (map service_id held0.(os_idle)) **
    isrmanager_inv sg0.(os_isr_stable) held0.(os_isr) **
    exstatus_inv sg0 held0 **
    semaphore_inv (pure_suspend_sched_link held0.(os_tasks).(task_desc_map))
      sg0.(os_semaphore_stable) held0.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link held0.(os_tasks).(task_desc_map))
      sg0.(os_mutex_stable) held0.(os_mutexes) **
    event_inv (pure_suspend_sched_link held0.(os_tasks).(task_desc_map))
      sg0.(os_event_stable) held0.(os_events) **
    dataqueue_inv held0.(os_semaphores) held0.(os_dataqueues))%sac).
  assert (Hcut : ( os_inv sg0 held0 |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p0 (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> desc0.(tdExstatus) ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p0 desc0
      (task_desc_map (os_tasks held0)) Hlookup0).
    sep_apply_l_atomic (Hdescsplit p0 desc0).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p0 (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> new ** R
    |-- os_inv sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0))%sac).
  { unfold R. Intros.
    assert (How : os_world_wf sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p0 (set_task_desc_exstatus desc0 new)
        (task_desc_map (os_tasks held0)) p0 = Some (set_task_desc_exstatus desc0 new)).
      { unfold update_task_desc_map. destruct (Z.eq_dec p0 p0); congruence. }

      assert (Hmiss : ( store_map_missing_i store_published_task (task_desc_map (os_tasks held0)) p0 |--
        store_map_missing_i store_published_task
          (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) p0)%sac).
      { assert (Heq : forall q, q <> p0 -> task_desc_map (os_tasks held0) q =
          update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p0); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held0))
          (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))
          p0 Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew p0 desc0 ).
      sep_apply_l_atomic (store_map_merge store_published_task p0 (set_task_desc_exstatus desc0 new)
        (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held0)) p0 desc0 
        (sched_owned_tasks (os_tasks held0)) Hlookup0).

      sep_apply_l_atomic (Hassign sg0 held0 p0 desc0   Hlookup0).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held0)) p0 desc0 
        (os_zombie_head sg0) (zombie_queue held0) Hlookup0).

      assert (Hwait : ( forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held0)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) l q)%sac).
      { intros; apply Hpub; exact Hlookup0. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg0) (os_semaphores held0)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg0) (os_mutexes held0)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg0) (os_events held0)).

      sep_apply_l_atomic (Hdelay sg0 held0 p0 desc0 Hlookup0).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change ((L |--
IDNode.store_idmanager sg0.(os_task_stable).(task_stable_ids)
    held0.(os_tasks).(task_idmanager_abs)
    sg0.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg0.(os_task_stable).(task_list_head)
    (task_link_nodes held0.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) **
  store_owned_sched_nodes (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))
    held0.(os_tasks).(sched_owned_tasks) **
  store_task_done sg0.(os_task_stable).(task_done_ptr)
    sg0.(os_task_stable).(task_done_abs) **
tick_inv sg0 held0 **
  delay_inv sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0) **
  assign_inv sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))
    sg0.(os_zombie_head) held0.(zombie_queue) **
  sg0.(os_recycler_slot) # Int |-> held0.(os_recycle).(service_id) **
  IntArray.full sg0.(os_idle_array) CORE_COUNT (map service_id held0.(os_idle)) **
  isrmanager_inv sg0.(os_isr_stable) held0.(os_isr) **
  exstatus_inv sg0 held0 **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))) sg0.(os_semaphore_stable) held0.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))) sg0.(os_mutex_stable) held0.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))) sg0.(os_event_stable) held0.(os_events) **
  dataqueue_inv held0.(os_semaphores) held0.(os_dataqueues))%sac) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  sep_apply_l_atomic Hcut.
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p0 (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> tdExstatus desc0)%sac).
  apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
Qed.
Lemma borrow_cleared_exstatus__early_status_failures :
  (forall sg held (p : addr) desc new,
    task_desc_map (os_tasks held) p = Some desc ->
    os_inv sg (mutex_task_status p KOK held) |--
      (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> KOK **
      wand (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string))))) new)
        (os_inv sg (mutex_task_status p new (mutex_task_status p KOK held))))%sac.
Proof.
  intros sg held p desc new Hl.
  pose proof (borrow_exstatus__early_status_failures sg
    (mutex_task_status p KOK held) p (set_task_desc_exstatus desc KOK) new) as H.
  cbn [set_task_desc_exstatus] in H.
  apply H.
  unfold mutex_task_status. rewrite Hl.
  change (update_task_desc_map p (set_task_desc_exstatus desc KOK)
    (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc KOK)).
  unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
Qed.
Lemma status_preserves_mutexes__early_status_failures (task v : Z) st :
  os_mutexes (mutex_task_status task v st) = os_mutexes st.
Proof.
  unfold mutex_task_status. destruct (task_desc_map (os_tasks st) task); reflexivity.
Qed.
Lemma failure_obtain_exec__early_status_failures sg ptr msec task seen held v X :
  Crtos_RTrans seen held -> current_task_running held ->
  MonadErr.nrm (mutex_obtain_locked ptr task (mutex_wait_ticks msec))
    held (MutexObtainReturn v)
    (mutex_task_status task v (mutex_task_status task KOK held)) ->
  safeExec (LastSeen seen) (mutex_obtain_after_get sg ptr msec task) X ->
  safeExec (LastSeen (mutex_task_status task v (mutex_task_status task KOK held)))
    (ret v) X.
Proof.
  intros Hrel Hrun Hstep (obs & Hobs & Hsafe).
  change (weakestpre (mutex_obtain_after_get sg ptr msec task) X obs) in Hsafe.
  unfold mutex_obtain_after_get in Hsafe.
  prog_nf in Hsafe.
  apply (proj1 (wp_bind _ _ _ obs)) in Hsafe.
  apply (proj1 (wp_assertS _ _ obs)) in Hsafe.
  destruct Hsafe as [_ Hsafe].
  apply (proj1 (wp_bind _ _ _ obs)) in Hsafe.
  unfold weakestpre in Hsafe.
  specialize (proj2 Hsafe (MutexObtainReturn v)
    (Crtos_RTrans (mutex_task_status task v (mutex_task_status task KOK held)))
    (task_atomic_cmd_intro _ _ held _ _ ((proj2 (Hobs held)) Hrel) Hrun Hstep)) as Hret.
  exists (Crtos_RTrans (mutex_task_status task v (mutex_task_status task KOK held))).
  split; [unfold LastSeen; intros st; split; auto|exact Hret].
Qed.
Lemma find_mutex_value_nonneg__early_status_failures wait ptr m xs
    (H : mutex_delete_find_addr ptr xs = Some m) x px y py :
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node xs) |--
    “ 0 <= mutex_value m ”)%sac.
Proof.
  revert x px y py H.
  induction xs as [|a rest IH]; intros x px y py H; cbn [mutex_delete_find_addr] in H;
    [discriminate|].
  cbn [map DLL.dllseg]; Intros z.
  destruct (Z.eq_dec (mutex_addr a) ptr) as [Heq|Hne].
  - inversion H; subst a.
    unfold store_mutex. Intros.
    prop_apply_p (store_ushort_range
      (CNotation.eval_addr_expr (CNotation.RE_addr_of
        (CNotation.LE_arrow_field
          (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias ("Mutex"%string))) ("val"%string))))
      (mutex_value m)).
    Intros_p Hbounds. dump_pre_spatial. lia.
  - fold (@DLL.dllseg MutexAbs (store_mutex wait)).
    prop_apply_p (IH z x y py H).
    Intros_p Hvalue. dump_pre_spatial. exact Hvalue.
Qed.
Lemma dll_mutex_value_nonneg__early_status_failures wait head xs ptr m :
  mutex_delete_find_addr ptr xs = Some m ->
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node xs) |--
    “ 0 <= mutex_value m ”)%sac.
Proof.
  intro H. unfold DLL.store_dll. Intros h pt.
  prop_apply_p (find_mutex_value_nonneg__early_status_failures wait ptr m xs H h head head pt).
  Intros_p Hv. dump_pre_spatial. exact Hv.
Qed.
Lemma mutex_value_nonneg__early_status_failures sg st ptr m :
  mutex_delete_find_addr ptr (os_mutexes st) = Some m ->
  (os_inv sg st |-- “ 0 <= mutex_value m ”)%sac.
Proof.
  intro H. unfold os_inv, mutex_inv. Intros.
  prop_apply_p (dll_mutex_value_nonneg__early_status_failures
      (pure_suspend_sched_link (task_desc_map (os_tasks st)))
      (mutex_list_head (os_mutex_stable sg)) (os_mutexes st) ptr m H).
  Intros_p Hv. dump_pre_spatial. exact Hv.
Qed.
Lemma mutex_find_member__pend_setup : forall p xs m,
  mutex_delete_find_addr p xs = Some m -> In m xs.
Proof.
  intros p xs. induction xs as [|a xs IH]; intros m H; cbn in H.
  - discriminate.
  - destruct (Z.eq_dec (mutex_addr a) p); [inversion H; subst; left; reflexivity|].
    right. eapply IH; eauto.
Qed.
Lemma mutex_seg_val_nonneg__pend_setup : forall wait xs m x px y py,
  In m xs ->
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node xs)
  |-- “ 0 <= mutex_value m ”)%sac.
Proof.
  intros wait xs. induction xs as [|a xs IH]; intros m x px y py H.
  - contradiction.
  - cbn [map DLL.dllseg]. Intros z.
    destruct H as [->|Hm].
    + cbn [mutex_link_node getData]. unfold store_mutex. try (Intros_p Hlink).
      lazymatch goal with |- context [store_ushort ?p (mutex_value m)] =>
        prop_apply_p (valid_store_ushort p (mutex_value m)) end.
      Intros_p Hrange. dump_pre_spatial. lia.
    + prop_apply_p (IH m z x y py Hm).
      Intros_p Hrange. dump_pre_spatial. exact Hrange.
Qed.
Lemma mutex_inv_val_nonneg__pend_setup : forall sg st m,
  In m st.(os_mutexes) -> (os_inv sg st |-- “ 0 <= mutex_value m ”)%sac.
Proof.
  intros sg st m Hm. unfold os_inv, mutex_inv, DLL.store_dll at 1.
  Intros h pt.
  prop_apply_p (mutex_seg_val_nonneg__pend_setup
    (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
    st.(os_mutexes) m h sg.(os_mutex_stable).(mutex_list_head)
    sg.(os_mutex_stable).(mutex_list_head) pt Hm).
  Intros_p Hrange. dump_pre_spatial. exact Hrange.
Qed.
Lemma mutex_clear_running__pend_setup : forall st task v,
  current_task_running st ->
  current_task_running (mutex_task_status task v st).
Proof.
  intros st task v [Hnz [rd [Hrd Hrun]]].
  unfold mutex_task_status.
  destruct (task_desc_map (os_tasks st) task) as [d|] eqn:Hd;
    [|split; [exact Hnz|exists rd; auto]].
  unfold current_task_running.
  cbn [replace_task_desc_map os_assign os_tasks task_desc_map].
  split; [exact Hnz|].
  unfold update_task_desc_map.
  destruct (Z.eq_dec (assignRunningTask (os_assign st)) task) as [Heq|Hne].
  - rewrite Heq in Hrd. rewrite Hd in Hrd. inversion Hrd; subst rd.
    exists (set_task_desc_exstatus d v). split; [reflexivity|exact Hrun].
  - eauto.
Qed.
Lemma mutex_entry_safe__pend_setup : forall sg p msec task seen X cleared,
  safeExec (LastSeen seen) (mutex_obtain_after_get sg p msec task) X ->
  Crtos_RTrans seen cleared ->
  current_task_running cleared ->
  (os_inv sg cleared |--
    “ mutex_present p cleared /\
      (exists d, cleared.(os_tasks).(task_desc_map) task = Some d) /\
      (forall m, mutex_delete_find_addr p cleared.(os_mutexes) = Some m ->
        m.(mutex_holder) <> task -> m.(mutex_value) = 0 ->
        mutex_wait_ticks msec <> 0 ->
        task = cleared.(os_assign).(assignRunningTask) /\ ktask_not_os_service task cleared) ”)%sac.
Proof.
  intros sg p msec task seen X cleared [states [Hstates Hwp]] Hr Hrun.
  unfold safe, mutex_obtain_after_get in Hwp.
  change (weakestpre
    (assertS (mutex_obtain_entry sg p task (mutex_wait_ticks msec)) ;;
     (action <- task_atomic_cmd (mutex_obtain_locked p task (mutex_wait_ticks msec)) ;;
      match action with
      | MutexObtainReturn result => ret result
      | MutexObtainWait => abs_ktask_assign ;; mutex_obtain_after_schedule sg p task
      end)) X states) in Hwp.
  apply (proj1 (wp_bind _ _ _ states)) in Hwp.
  apply (proj1 (wp_assertS _ _ states)) in Hwp.
  destruct Hwp as [Hentry _].
  apply Hentry; [|exact Hrun].
  change (forall t, states t <-> Crtos_RTrans seen t) in Hstates.
  apply Hstates. exact Hr.
Qed.
Lemma mutex_prio_step_success__pend_setup : forall p task before retval after,
  task = before.(os_assign).(assignRunningTask) ->
  current_task_running before ->
  linklist_mutex_suspend_step p task 1 before retval after ->
  retval = KOK /\ linklist_mutex_suspend_prio p task before after.
Proof.
  intros p task before retval after Htask [_ [rd [Hrd Hrun]]] Hstep.
  destruct Hstep as [[Hbad _]|[Hflag [staged [rc [Hs Hr]]]]].
  - lia.
  - assert (Hok : rc = KOK).
    { destruct Hs as [_ [[Hne _]|[He [d [Hd [[Hnr [Hnrun _]]|[Hrc _]]]]]]].
      - contradiction.
      - rewrite <- Htask in Hrd. rewrite Hrd in Hd. inversion Hd; subst d. contradiction.
      - exact Hrc. }
    assert (Hv : retval = KOK) by (destruct Hr as [[Hneq _]|[_ [Hv _]]]; congruence).
    subst retval. split; [reflexivity|].
    right. split; [exact Hflag|]. exists staged, rc. auto.
Qed.
Lemma cut_delay__timed_delay_frame : forall sg suspended task sd wait_time,
  task_desc_map (os_tasks suspended) task = Some sd ->
  sd.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
  ~ In task (sched_owned_tasks (os_tasks suspended)) ->
  (os_inv sg suspended |--
  EX R : Assertion,
  “ delay_list_window (os_tick suspended) (delay_active_nodes (os_delays suspended)) ” &&
  “ os_global_context sg ” &&
  “ forall delayed dp rc,
    ktask_set_delay_step task sd wait_time dp suspended rc delayed ->
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> dp **
    (delay_inv sg delayed ** (tick_inv sg delayed ** R)) |-- os_inv sg delayed)%sac ” &&
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> sd.(tdDelay) **
  delay_inv sg suspended ** tick_inv sg suspended ** R))%sac.
Proof.
  intros sg suspended task sd wait_time HsdLookup Hsuspended HsdNotowned.
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (replace_descriptor_delay dp d); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d ->
    update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (ktask_set_delay_updated_state p ticks d dp st)).
  { intros st p d dp ticks Hlookup Hwf.
    unfold ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d dp a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (replace_descriptor_delay dp d) T) a).
  { intros T p d dp a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (replace_descriptor_delay dp d) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall sg st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    d.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
    ~ In p st.(os_tasks).(sched_owned_tasks) ->
    os_world_wf sg st ->
    os_world_wf sg (ktask_set_delay_updated_state p ticks d dp st)).
  { intros sg0 st p d dp ticks Hlookup Hstat Hnot Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (ktask_set_delay_updated_state p ticks d dp st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      assert (Hneq : q <> p).
      { intro E; subst q. rewrite Hlookup in He. inversion He; subst e.
        apply Hnot; apply Hown. rewrite Hstat; discriminate. }
      exists e. constructor;
        cbn [ktask_set_delay_updated_state replace_delay_active_nodes
          replace_delay_inactive_map replace_task_desc_map].
      - change (update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q = Some e).
        unfold update_task_desc_map. destruct (Z.eq_dec q p); [contradiction|exact He].
      - exact Hentry.
      - exact Hdelay.
      - exact Hown.
      - exact Hid.
    }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (ktask_set_delay_updated_state p ticks d dp st)
        (os_idle_entry sg0)) (os_idle st)).
      rewrite Forall_forall in *. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, DLL.dllseg P x px y py nodes |-- DLL.dllseg Q x px y py nodes)%sac).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [DLL.dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [DLL.dllseg]. fold (@DLL.dllseg A P) (@DLL.dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change ((DLL.dllseg Q z x y py rest |-- DLL.dllseg Q z x y py rest)%sac). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes)%sac).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : (forall T p d dp status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (replace_descriptor_delay dp d) T) status l q)%sac).
  { intros T p d dp status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : (forall T p d dp tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (replace_descriptor_delay dp d) T) tasks)%sac).
  { intros T p d dp tasks Hl.
    assert (Hdet : (forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (replace_descriptor_delay dp d) T) q)%sac).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems)%sac).
  { intros P Q HP sst sems.
    assert (Hpay : (forall l v, store_semaphore P l v |-- store_semaphore Q l v)%sac).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Semaphore")) "pend_list"))))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_mutex P l v |-- store_mutex Q l v)%sac).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex")) "pend_list"))))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_event P l v |-- store_event Q l v)%sac).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Event")) "pend_list"))))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : (forall T p d dp head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (replace_descriptor_delay dp d) T) head vals)%sac).
  { intros T p d dp head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : (forall sg st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (ktask_set_delay_updated_state p ticks d dp st))%sac).
  { intros sg0 st p d dp ticks Hl.
    unfold assign_inv, ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }
 set (Drest := (fun (p : CNotation.addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + CNotation.sizeof_alias_type "StackRegisterContext" <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "sched_link")))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "stack_point"))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "event_id_trigger"))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "event_mode"))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> d.(tdExstatus) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "Done"))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : (forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> d.(tdDelay) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescsame : (forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> d.(tdDelay) ** Drest p d
    |-- store_published_task p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : (forall p d dp,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> dp ** Drest p d
    |-- store_published_task p (replace_descriptor_delay dp d))%sac).
  { intros p d dp. unfold Drest, store_published_task, store_task_descriptor, replace_descriptor_delay; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
set (R :=
    (“ os_world_wf sg suspended /\ task_world_wf suspended ” &&
    IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
      suspended.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
      (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task suspended.(os_tasks).(task_desc_map) task **
    Drest task sd **
    store_owned_sched_nodes suspended.(os_tasks).(task_desc_map) suspended.(os_tasks).(sched_owned_tasks) **
    store_task_done sg.(os_task_stable).(task_done_ptr)
      sg.(os_task_stable).(task_done_abs) **
    assign_inv sg suspended **
    store_prio_lookup_table **
    store_zombie_queue suspended.(os_tasks).(task_desc_map)
      sg.(os_zombie_head) suspended.(zombie_queue) **
    sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
    IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
    isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
    exstatus_inv sg suspended **
    semaphore_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_semaphore_stable) suspended.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_mutex_stable) suspended.(os_mutexes) **
    event_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_event_stable) suspended.(os_events) **
    dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues))%sac).
  assert (Hcut : (os_inv sg suspended |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> sd.(tdDelay) **
    delay_inv sg suspended ** tick_inv sg suspended ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task task sd
      (task_desc_map (os_tasks suspended)) HsdLookup).
    sep_apply_l_atomic (Hdescsplit task sd).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : (forall delayed dp rc,
    ktask_set_delay_step task sd wait_time dp suspended rc delayed ->
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> dp **
    (delay_inv sg delayed ** (tick_inv sg delayed ** R))
    |-- os_inv sg delayed)%sac).
  { intros delayed dp rc Hstep. destruct Hstep as [[Hrc [Hd [Hdp ->]]] | [Hrc [Hdp [Hsame ->]]]].
    - subst dp. rewrite <- Hd. unfold R. Intros.
      sep_apply_l_atomic (Hdescsame task sd).
      sep_apply_l_atomic (store_map_merge store_published_task task sd
        (task_desc_map (os_tasks suspended)) HsdLookup).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial; [sepcon_assoc_change; cancel|].
      split_pures; dump_pre_spatial; tauto.
    - unfold R. Intros.
      assert (How : os_world_wf sg
          (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Hworld; auto; tauto. }
      assert (Htw : task_world_wf (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map task (replace_descriptor_delay dp sd)
        (task_desc_map (os_tasks suspended)) task = Some (replace_descriptor_delay dp sd)).
      { unfold update_task_desc_map. destruct (Z.eq_dec task task); congruence. }

      assert (Hmiss : (store_map_missing_i store_published_task (task_desc_map (os_tasks suspended)) task |--
        store_map_missing_i store_published_task
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) task)%sac).
      { assert (Heq : forall q, q <> task -> task_desc_map (os_tasks suspended) q =
          update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q task); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks suspended))
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
          task Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew task sd dp).
      sep_apply_l_atomic (store_map_merge store_published_task task (replace_descriptor_delay dp sd)
        (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks suspended)) task sd dp
        (sched_owned_tasks (os_tasks suspended)) HsdLookup).

      sep_apply_l_atomic (Hassign sg suspended task sd dp wait_time HsdLookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks suspended)) task sd dp
        (os_zombie_head sg) (zombie_queue suspended) HsdLookup).

      assert (Hwait : (forall l q, pure_suspend_sched_link (task_desc_map (os_tasks suspended)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) l q)%sac).
      { intros; apply Hpub; exact HsdLookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores suspended)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes suspended)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events suspended)).

      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change ((L |--
IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
    suspended.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) **
  store_owned_sched_nodes (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    suspended.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  delay_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  assign_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    sg.(os_zombie_head) suspended.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
  exstatus_inv sg suspended **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_semaphore_stable) suspended.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_mutex_stable) suspended.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_event_stable) suspended.(os_events) **
  dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues))%sac) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  assert (Hwindow : (os_inv sg suspended |--
    “ delay_list_window (os_tick suspended) (delay_active_nodes (os_delays suspended)) ”)%sac).
  { sep_apply_l_atomic (os_inv_delay_window sg suspended).
    Intros. dump_pre_spatial. assumption. }
  prop_apply_p Hwindow. Intros.
  assert (Hcontext : (os_inv sg suspended |-- “ os_global_context sg ”)%sac).
  { unfold os_inv. Intros. dump_pre_spatial. eapply os_wf_context; eassumption. }
  prop_apply_p Hcontext. Intros.
  Exists R. sep_apply_l_atomic Hcut.
  split_pure_spatial; [cancel|].
  split_pures; dump_pre_spatial; assumption.
Qed.
Lemma mutex_suspend_notowned__timed_delay_frame : forall p task before after,
  linklist_mutex_suspend_prio p task before after ->
  ~ In task (sched_owned_tasks (os_tasks after)).
Proof.
  intros p task before after H.
  unfold linklist_mutex_suspend_prio, linklist_mutex_suspend_step in H.
  destruct H as [[[_ Hbad] _] | [_ [staged [rc [_ [Hfailure | Hsuccess]]]]]].
  - exfalso. apply Hbad. reflexivity.
  - destruct Hfailure as [Hbad [Hrc _]]. exfalso.
    apply Hbad. symmetry. exact Hrc.
  - destruct Hsuccess as [_ [_ Hq]].
    unfold linklist_mutex_enqueue in Hq.
    destruct Hq as [obj [desc [nodes [_ [_ [_ [_ [_ [_ ->]]]]]]]]].
    cbn [replace_sched_owned_tasks]. apply remove_In.
Qed.
Lemma dll_focus__rollback : (forall {A} (P : addr -> A -> Assertion) l n x px y py,
 In n l ->
 DLL.dllseg P x px y py l |--
 P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.dllseg P x px y py l))%sac.
Proof.
 intros A P l. induction l as [|a l IH]; intros n x px y py H; simpl in H; [contradiction|].
 destruct H as [<-|H].
 - cbn [DLL.dllseg]. Intros z. subst x.
   cancel (P (getPtr a) (getData a)).
   apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
   Exists z. split_pure_spatial; [fold (DLL.dllseg P z (getPtr a) y py l); cancel (P (getPtr a) (getData a)); cancel (DLL.dllseg P z (getPtr a) y py l); cancel| split_pures; dump_pre_spatial; auto].
 - cbn [DLL.dllseg]. Intros z. subst x.
   sep_apply_l_atomic (IH n z (getPtr a) y py H).
   cancel (P (getPtr n) (getData n)).
   apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
   sep_apply_l_atomic (derivable1_wand_elim2 (P (getPtr n) (getData n)) (DLL.dllseg P z (getPtr a) y py l)).
   Exists z. split_pure_spatial; [fold (DLL.dllseg P z (getPtr a) y py l); cancel (P (getPtr a) (getData a)); cancel (DLL.dllseg P z (getPtr a) y py l); cancel| split_pures; dump_pre_spatial; auto].
Qed.
Lemma bucket_focus__rollback : (forall head nodes node,
 In node nodes ->
 IDNode.store_idbucket head nodes |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket head nodes))%sac.
Proof.
 intros head nodes node Hin. destruct nodes as [|a ns]; [contradiction|].
 unfold IDNode.store_idbucket, IDNode.store_idnodes, DLL.store_dll.
 Intros x y.
 sep_apply (dll_focus__rollback IDNode.store_idnode (IDNode.idnodes_to_dll (a::ns))
   (IDNode.idnode_to_dll node) x head head y (in_map _ _ _ Hin)).
 cbn [getPtr getData IDNode.idnode_to_dll].
 cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
 apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
 sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
   (DLL.dllseg IDNode.store_idnode x head head y (IDNode.idnodes_to_dll (a::ns)))).
 Exists x y. split_pure_spatial.
 - cancel (DLL.dllseg IDNode.store_idnode x head head y (IDNode.idnodes_to_dll (a::ns))). cancel.
 - split_pures; dump_pre_spatial; auto.
Qed.
Lemma buckets_focus__rollback : (forall ht i bs node,
 In node (List.concat bs) ->
 IDNode.store_idbucket_list ht i bs |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket_list ht i bs))%sac.
Proof.
 intros ht i bs. revert i. induction bs as [|b bs IH]; intros i node H.
 - contradiction.
 - simpl in H. apply in_app_iff in H. unfold IDNode.store_idbucket_list at 1; fold IDNode.store_idbucket_list.
   destruct H as [H|H].
   + sep_apply (bucket_focus__rollback (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
   + sep_apply (IH (i+1) node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket_list ht (i+1) bs)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
Qed.
Lemma in_Znth__rollback : forall {A} (l:list A) a d,
 In a l -> exists i, 0<=i<Zlength l /\ Znth i l d = a.
Proof.
 intros A l. induction l as [|b l IH]; intros a d H; [contradiction|].
 destruct H as [<-|H].
 - exists 0. split; [rewrite Zlength_cons; pose proof (Zlength_nonneg l); lia|reflexivity].
 - destruct (IH a d H) as [i [Hr He]]. exists (i+1).
   split; [rewrite Zlength_cons; lia|].
   rewrite Znth_cons by lia. replace (i+1-1) with i by lia. exact He.
Qed.
Lemma bucket_pure__rollback : forall sm m n,
 IDNode.idbuckets_ok (idmax sm) (hoffset sm) (idlist m) (idbuckets m) ->
 In n (List.concat (idbuckets m)) ->
 0 <= idnode_id n < idmax sm /\
 IDNode.idmanager_query m (idnode_id n) = true /\
 In n (Znth (IDNode.idmanager_bucket_index sm (idnode_id n)) (idbuckets m) nil).
Proof.
 intros sm m n Hok Hin.
 destruct Hok as [Hoff [Hlen [Hids [Hnodes [Hidx Hperm]]]]].
 assert (HidIn : In (idnode_id n) (idlist m)).
 { eapply Permutation_in; [exact Hperm|]. apply in_map. exact Hin. }
 split.
 - destruct Hids as [Hb _]. apply (proj1 (Forall_forall _ _) Hb _ HidIn).
 - split.
   + unfold IDNode.idmanager_query. apply IDNode.id_in_ids_true_iff. exact HidIn.
   + apply in_concat in Hin. destruct Hin as [bucket [Hb Hn]].
     destruct (in_Znth__rollback _ bucket nil Hb) as [i [Hi He]].
     pose proof (IDNode.idbuckets_index_ok_Znth (hoffset sm) 0 (idbuckets m) i Hi Hidx) as Hfor.
     rewrite He in Hfor. apply (proj1 (Forall_forall _ _) Hfor) in Hn as Heq.
     unfold IDNode.idmanager_bucket_index. rewrite Heq. replace (0+i) with i by lia. rewrite He. exact Hn.
Qed.
Lemma id_addr__rollback : (forall t, (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (t) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string))) (CNotation.FET_alias "IdNode"%string)) "id"%string))) = (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (t) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string))))%sac.
Proof.
  intros t.
  apply CNotation.eval_addr_expr_congr.
  eapply CNotation.rvalue_expr_equiv_trans.
  - apply CNotation.RE_addr_of_congr.
    apply CNotation.LE_arrow_field_congr; [apply eval_addr | reflexivity].
  - apply CNotation.rvalue_expr_equiv_sym. apply addr_of_arrow_field.
Qed.
Lemma node_close__rollback : (forall node,
 idnode_addr node <> 0 ->
 ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (idnode_addr node) (CNotation.FET_alias "IdNode"%string)) "id"%string))) # UShort |-> idnode_id node) |--
 IDNode.store_idnode (IDNode.idnode_link node) node)%sac.
Proof. intros. unfold IDNode.store_idnode. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; auto]. Qed.
Lemma borrow_registered_task_id__rollback : (forall sg st task d,
  task_desc_map (os_tasks st) task = Some d ->
  os_inv sg st |--
  EX task_id : Z,
    “ 0 <= task_id ” && “ task_id < 65536 ” &&
    “ get_task_with_idnode_success sg st task_id task ” &&
    (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string))) # UShort |-> task_id) **
     wand (store_ushort ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string)))) task_id) (os_inv sg st)))%sac.
Proof.
  intros sg st target desc Hlookup.
  unfold os_inv at 1. Intros.
  unfold task_inv at 1. Intros.
  pose proof (task_wf_map_present st H0 target desc Hlookup) as Ht.
  assert (Haddr : (In ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (target) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string)))) (map idnode_addr (task_id_nodes st)))%sac).
  { eapply Permutation.Permutation_in; [apply Permutation.Permutation_sym; exact (task_wf_id_nodes st H0)|].
    apply in_map_iff. exists target. split; [reflexivity|exact Ht]. }
  apply in_map_iff in Haddr. destruct Haddr as [node [Haddr Hnode]].
  unfold IDNode.store_idmanager at 1. Intros.
  pose proof (bucket_pure__rollback _ _ node H1 Hnode) as [Hbounds [Hquery Hbucket]].
  unfold IDNode.store_idbuckets at 1.
  sep_apply_l_atomic (buckets_focus__rollback (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st))) node Hnode).
  unfold IDNode.store_idnode at 1. Intros.
  prop_apply_p ((store_ushort_range ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (idnode_addr node) (CNotation.FET_alias "IdNode"%string)) "id"%string)))) (idnode_id node))%sac).
  Intros.
  Exists (idnode_id node).
  split_pure_spatial.
  - rewrite Haddr, id_addr__rollback.
    cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (target) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string))) # UShort |-> idnode_id node)%sac).
    apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
    rewrite <- id_addr__rollback, <- Haddr.
    sep_apply_l_atomic (node_close__rollback node (proj1 H2)).
    sep_apply_l_atomic (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
      (IDNode.store_idbucket_list (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st))))).
    unfold os_inv, task_inv, IDNode.store_idmanager, IDNode.store_idbuckets.
    split_pure_spatial.
    + cancel (IDNode.store_idbucket_list (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st)))). cancel.
    + split_pures; dump_pre_spatial; auto.
  - split_pures; dump_pre_spatial; try assumption; try lia.
    unfold get_task_with_idnode_success.
    split; [exact Hbounds|]. split; [exact Hquery|].
    exists (idnode_addr node). split; [exact Haddr|].
    split; [destruct node; exact Hbucket|exact Ht].
Qed.
Lemma borrow_exstatus__rollback : (forall sg held p desc value,
  task_desc_map (os_tasks held) p = Some desc ->
  os_inv sg held |--
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> tdExstatus desc) **
  wand (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string)))) value)
    (os_inv sg (mutex_task_status p value held)))%sac.
Proof.
  intros global initial target0 descriptor value Htarget.
  set (up := fun p d st => replace_task_desc_map
     (update_task_desc_map p (set_task_desc_exstatus d value)
       (task_desc_map (os_tasks st))) st).
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d value) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d value); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d value) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (up p d st)).
  { intros st p d   Hlookup Hwf.
    unfold up, replace_task_desc_map; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d  a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d value) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d value) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall sg st p d,
    st.(os_tasks).(task_desc_map) p = Some d -> os_world_wf sg st ->
    os_world_wf sg (up p d st)).
  { intros sg st p d Hlookup Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (up p d st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      destruct (Z.eq_dec q p) as [->|Hne].
      - rewrite Hlookup in He. inversion He; subst e.
        exists (set_task_desc_exstatus d value). constructor; simpl; try assumption.
        unfold up, replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
      - exists e. constructor; try assumption.
        unfold up, replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec q p); congruence. }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (up p d st)
        (os_idle_entry sg)) (os_idle st)).
      rewrite Forall_forall. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (set_task_desc_exstatus d value)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, DLL.dllseg P x px y py nodes |-- DLL.dllseg Q x px y py nodes)%sac).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [DLL.dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [DLL.dllseg]. fold (@DLL.dllseg A P) (@DLL.dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change (DLL.dllseg Q z x y py rest |-- DLL.dllseg Q z x y py rest)%sac. cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes)%sac).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : (forall T p d  status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d value) T) status l q)%sac).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : (forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d value) T) tasks)%sac).
  { intros T p d  tasks Hl.
    assert (Hdet : (forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d value) T) q)%sac).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems)%sac).
  { intros P Q HP sst sems.
    assert (Hpay : (forall l v, store_semaphore P l v |-- store_semaphore Q l v)%sac).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))%sac
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change (DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac. cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_mutex P l v |-- store_mutex Q l v)%sac).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))%sac
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change (DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) (map mutex_wait_node (mutex_pending_addrs v)))%sac. cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_event P l v |-- store_event Q l v)%sac).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))%sac
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change (DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) (map event_wait_node (event_pending_addrs v)))%sac. cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : (forall T p d  head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d value) T) head vals)%sac).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : (forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (up p d st))%sac).
  { intros sg st p d   Hl.
    unfold assign_inv, up, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : (forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (up p d st))%sac).
  { intros sg st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold up, replace_task_desc_map; cbn; cancel|]. split_pures; dump_pre_spatial.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d value)
      (task_desc_map (os_tasks st))) (delay_inactive_map (os_delays st))
      (delay_active_nodes (os_delays st)) (os_tick st)).
    destruct Hw as [Hz Hi Ha Hsorted Hstatus Hwindow]. constructor; auto.
    - intros q e He. unfold update_task_desc_map in He.
      destruct (Z.eq_dec q p) as [->|Hne].
      + inversion He; subst e. exact (Hz p d Hl).
      + exact (Hz q e He).
    - intros a info Hinfo. destruct (Hi a info Hinfo) as [e [He Hd]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr info) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d value); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d value); simpl; tauto.
      + exists e; tauto.
  }
  set (Drest := (fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + (KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "StackRegisterContext"%string)) <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "sched_link"%string)))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "stack_point"%string))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "event_id_trigger"%string))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "event_mode"%string))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "delay"%string))) # Ptr |-> d.(tdDelay) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "Done"%string))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : (forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> d.(tdExstatus) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : (forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> value ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d value))%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  rename global into sg; rename initial into held; rename target0 into p; rename descriptor into desc; rename Htarget into Hlookup.
  unfold mutex_task_status. rewrite Hlookup.
  fold (up p desc held).
  set (R := (“ os_world_wf sg held /\ task_world_wf held ” &&
    IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
      held.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
      (task_link_nodes held.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task held.(os_tasks).(task_desc_map) p **
    Drest p desc **
    store_owned_sched_nodes held.(os_tasks).(task_desc_map) held.(os_tasks).(sched_owned_tasks) **
    store_task_done sg.(os_task_stable).(task_done_ptr)
      sg.(os_task_stable).(task_done_abs) **
    tick_inv sg held **
    delay_inv sg held **
    assign_inv sg held **
    store_prio_lookup_table **
    store_zombie_queue held.(os_tasks).(task_desc_map)
      sg.(os_zombie_head) held.(zombie_queue) **
    sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
    IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
    isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
    exstatus_inv sg held **
    semaphore_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_semaphore_stable) held.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_mutex_stable) held.(os_mutexes) **
    event_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_event_stable) held.(os_events) **
    dataqueue_inv held.(os_semaphores) held.(os_dataqueues))%sac).
  assert (Hcut : (os_inv sg held |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> desc.(tdExstatus) ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p desc
      (task_desc_map (os_tasks held)) Hlookup).
    sep_apply_l_atomic (Hdescsplit p desc).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> value ** R
    |-- os_inv sg (up p desc held))%sac).
  { unfold R. Intros.
    assert (How : os_world_wf sg (up p desc held)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (up p desc held)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p (set_task_desc_exstatus desc value)
        (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc value)).
      { unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence. }

      assert (Hmiss : (store_map_missing_i store_published_task (task_desc_map (os_tasks held)) p |--
        store_map_missing_i store_published_task
          (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) p)%sac).
      { assert (Heq : forall q, q <> p -> task_desc_map (os_tasks held) q =
          update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held))
          (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))
          p Heq)). }

      sep_apply_l_atomic Hmiss.

      sep_apply_l_atomic (Hdescnew p desc ).
      sep_apply_l_atomic (store_map_merge store_published_task p (set_task_desc_exstatus desc value)
        (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held)) p desc
        (sched_owned_tasks (os_tasks held)) Hlookup).

      sep_apply_l_atomic (Hassign sg held p desc   Hlookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held)) p desc
        (os_zombie_head sg) (zombie_queue held) Hlookup).

      assert (Hwait : (forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) l q)%sac).
      { intros; apply Hpub; exact Hlookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores held)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes held)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events held)).

      sep_apply_l_atomic (Hdelay sg held p desc Hlookup).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change (L |--
IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
    held.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes held.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) **
  store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))
    held.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg held **
  delay_inv sg (up p desc held) **
  assign_inv sg (up p desc held) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))
    sg.(os_zombie_head) held.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
  exstatus_inv sg held **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))) sg.(os_semaphore_stable) held.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))) sg.(os_mutex_stable) held.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))) sg.(os_event_stable) held.(os_events) **
  dataqueue_inv held.(os_semaphores) held.(os_dataqueues))%sac end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  sep_apply_l_atomic Hcut.
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> tdExstatus desc)%sac).
  apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
Qed.
Lemma safe_failure__rollback : forall sg p msec cached seen held m X suspended sd ticks dp rc delayed dd woken,
  ticks = mutex_wait_ticks msec ->
  mutex_delete_find_addr p (os_mutexes held) = Some m ->
  mutex_holder m <> cached ->
  mutex_value m = 0 ->
  0 < ticks ->
  linklist_mutex_suspend_prio p cached (mutex_task_status cached KOK held) suspended ->
  task_desc_map (os_tasks suspended) cached = Some sd ->
  ktask_set_delay_step cached sd ticks dp suspended rc delayed ->
  rc <> KOK ->
  task_desc_map (os_tasks delayed) cached = Some dd ->
  ktask_wakeup_step cached dd delayed woken ->
  Crtos_RTrans seen held ->
  current_task_running held ->
  safeExec (LastSeen seen) (mutex_obtain_after_get sg p msec cached) X ->
  safeExec (LastSeen (mutex_task_status cached rc woken)) (ret rc) X.
Proof.
  intros sg p msec cached seen held m X suspended sd ticks dp rc delayed dd woken
    Hticks Hfind Howner Hval Hpositive Hsuspend Hlookup Hdelay Hfailure Hdd Hwake Hrely Hrunning Hsafe.
  subst ticks.
  unfold mutex_obtain_after_get in Hsafe.
  apply safeExec_assertS_seq in Hsafe.
  set (final := mutex_task_status cached rc woken).
  eapply (highstependret_derive _ _ rc (fun _ => LastSeen final)); [ | exact Hsafe].
  intros states [_ Hseen].
  exists (Crtos_RTrans final).
  split.
  2: { change (forall s, Crtos_RTrans final s <-> Crtos_RTrans final s). intro s; split; exact (fun H => H). }
  cbn [Monad.bind MonadErr.bind MonadErr.nrm MonadErr.nrm_nrm].
  exists (MutexObtainReturn rc), (Crtos_RTrans final).
  split; [|cbn [Monad.ret MonadErr.ret MonadErr.nrm]; split; reflexivity].
  apply task_atomic_cmd_intro with (before := held).
  - unfold LastSeen in Hseen. apply (proj2 (Hseen held)). exact Hrely.
  - exact Hrunning.
  - cbn [mutex_obtain_locked MonadErr.nrm].
    exists m. split; [exact Hfind|].
    right. split; [exact Howner|].
    right. split; [exact Hval|].
    right. split; [lia|].
    unfold mutex_obtain_wait_setup.
    exists suspended. split; [exact Hsuspend|].
    right. split; [exact Hpositive|].
    exists sd, dp, rc, delayed. split; [exact Hlookup|].
    split; [exact Hdelay|].
    right. split; [exact Hfailure|]. split; [reflexivity|].
    exists dd, woken. split; [exact Hdd|]. split; [exact Hwake|reflexivity].
Qed.
Lemma obtain_schedule_prefix__schedule_bind sg p msec task seen held prepared X :
  Crtos_RTrans seen held ->
  current_task_running held ->
  MonadErr.nrm (mutex_obtain_locked p task (mutex_wait_ticks msec))
    held MutexObtainWait prepared ->
  safeExec (LastSeen seen) (mutex_obtain_after_get sg p msec task) X ->
  safeExec (LastSeen prepared) abs_ktask_assign
    (mutex_obtain_schedule_post sg p task X).
Proof.
  intros Hreach Hrunning Hstep Hsafe.
  unfold mutex_obtain_after_get in Hsafe at 1.
  prog_nf in Hsafe.
  destruct Hsafe as [states [Hseen Hwp]].
  unfold monadesafe_lib.safe in Hwp.
  apply (proj1 (wp_bind _ _ _ states)) in Hwp.
  apply (proj1 (wp_assertS _ _ states)) in Hwp.
  destruct Hwp as [_ Hwp].
  apply (proj1 (wp_bind _ _ _ states)) in Hwp.
  assert (Hchosen : states held) by (apply (Hseen held); exact Hreach).
  pose proof (task_atomic_cmd_intro _ _ _ _ _ Hchosen Hrunning Hstep) as Hatomic.
  pose proof (wp_spec _ _ _ _ Hatomic _ Hwp) as Htail.
  change (weakestpre (abs_ktask_assign ;; mutex_obtain_after_schedule sg p task) X
     (Crtos_RTrans prepared)) in Htail.
  apply (proj1 (wp_bind _ _ _ (Crtos_RTrans prepared))) in Htail.
  exists (Crtos_RTrans prepared). split; [unfold LastSeen; intro st; split; trivial|].
  unfold monadesafe_lib.safe.
  eapply wp_conseq; [|exact Htail].
  intros [] states' Hrest.
  unfold mutex_obtain_schedule_post, safeExec, monadesafe_lib.safe.
  exists states'. split; [reflexivity|exact Hrest].
Qed.
Lemma obtain_schedule_return__schedule_bind sg p task after X :
  safeExec (LastSeen after) (ret tt) (mutex_obtain_schedule_post sg p task X) ->
  safeExec (LastSeen after) (mutex_obtain_after_schedule sg p task) X.
Proof.
  intros [states [Hseen Hret]].
  unfold monadesafe_lib.safe in Hret.
  apply (proj1 (wp_ret _ _ states)) in Hret.
  destruct Hret as [states' [Heq Hsafe]].
  subst states'. exists states. split; assumption.
Qed.
Lemma read_exstatus_cell__status_reads task desc :
  let C := store_int (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) desc.(tdExstatus) in
  derivable1 (store_published_task task desc)
    (sepcon C (wand C (store_published_task task desc))).
Proof.
  cbv zeta.
  unfold store_published_task at 1.
  Intros.
  unfold store_task_descriptor at 1.
  Intros.
  match goal with |- derivable1 _ (sepcon ?C _) => cancel C end.
  apply_sepcon_adjoint.
  unfold store_published_task, store_task_descriptor.
  split_pure_spatial.
  - cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; tauto.
Qed.
Lemma read_exstatus_map__status_reads T task desc :
  T task = Some desc ->
  let C := store_int (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) desc.(tdExstatus) in
  derivable1 (store_map store_published_task T)
    (sepcon C (wand C (store_map store_published_task T))).
Proof.
  intros Hlookup; cbv zeta.
  match goal with |- derivable1 _ (sepcon _ ?W) => set (retmap := W) at 1 end.
  sep_apply (store_map_split store_published_task task desc T Hlookup).
  pose proof (read_exstatus_cell__status_reads task desc) as Hcell.
  cbv zeta in Hcell.
  sep_apply Hcell.
  unfold retmap; clear retmap.
  match goal with |- derivable1 _ (sepcon ?C _) => cancel C end.
  apply_sepcon_adjoint.
  sep_apply_r_atomic (store_map_merge store_published_task task desc T Hlookup).
  match goal with
  | |- derivable1 ?pre _ =>
      match pre with
      | context [wand ?C (store_published_task task desc)] =>
          sep_apply_r_atomic (derivable1_wand_elim2 C (store_published_task task desc))
      end
  end.
  cbn [poly_store]; sepcon_assoc_change; cancel.
Qed.
Lemma read_exstatus_slot__status_reads sg st task desc :
  st.(os_tasks).(task_desc_map) task = Some desc ->
  let C := store_int (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) desc.(tdExstatus) in
  derivable1 (os_inv sg st) (sepcon C (wand C (os_inv sg st))).
Proof.
  intros Hmap; cbv zeta.
  unfold os_inv, task_inv at 1.
  Intros.
  pose proof (read_exstatus_map__status_reads st.(os_tasks).(task_desc_map) task desc Hmap) as Hopen.
  cbv zeta in Hopen. sep_apply_l_atomic Hopen.
  match goal with |- derivable1 _ (sepcon ?C _) => cancel C end.
  apply_sepcon_adjoint.
  match goal with |- context [wand ?C ?I] => sep_apply_l_atomic (derivable1_wand_elim2 C I) end.
  unfold os_inv, task_inv.
  repeat split_pure_spatial; try (sepcon_assoc_change; cancel);
    split_pures; dump_pre_spatial; tauto.
Qed.
Lemma read_status_checked__status_reads sg task old cur {A : Type}
    (cont : Z -> program (VarGlobalState -> Prop) A) X :
  Crtos_RTrans old cur -> current_task_running cur ->
  safeExec (LastSeen old) (v <- abs_mutex_read_status sg task ;; cont v) X ->
  derivable1 (os_inv sg cur)
    (coq_prop (exists desc, cur.(os_tasks).(task_desc_map) task = Some desc /\
        safeExec (LastSeen cur) (cont desc.(tdExstatus)) X)).
Proof.
  intros Htrans Hrunning [states [Hseen Hwp]].
  assert (Hcur : states cur).
  { apply (proj2 (Hseen cur)), Htrans. }
  apply (proj1 (MonadErrHoare.wp_bind _ _ _ states)) in Hwp.
  unfold abs_mutex_read_status in Hwp.
  apply (proj1 (MonadErrHoare.wp_bind _ _ _ states)) in Hwp.
  apply (proj1 (MonadErrHoare.wp_assertS _ _ states)) in Hwp.
  destruct Hwp as [Hentry Hread].
  prop_apply_p (Hentry cur Hcur Hrunning).
  Intros_p Hdesc.
  destruct Hdesc as [desc Hmap].
  dump_pre_spatial.
  exists desc. split; [exact Hmap|].
  exists (Crtos_RTrans cur). split; [unfold LastSeen; intro x; split; trivial|].
  eapply (MonadErrHoare.wp_spec (task_atomic_cmd (mutex_read_status_locked task))
    states (Crtos_RTrans cur) desc.(tdExstatus)).
  - apply (task_atomic_cmd_intro _ states cur desc.(tdExstatus) cur Hcur Hrunning).
    split; [reflexivity|]. exists desc; auto.
  - exact Hread.
Qed.
Lemma read_status_error_checked__status_reads sg mutex task old cur status X :
  Crtos_RTrans old cur -> current_task_running cur -> status <> KOK ->
  safeExec (LastSeen old) (mutex_obtain_after_observed sg mutex task status) X ->
  derivable1 (os_inv sg cur)
    (coq_prop (exists desc, cur.(os_tasks).(task_desc_map) task = Some desc /\
        safeExec (LastSeen cur) (ret desc.(tdExstatus)) X)).
Proof.
  intros Htrans Hrunning Hstatus Hexec.
  unfold mutex_obtain_after_observed in Hexec.
  rewrite if_pure_cond_true in Hexec by exact Hstatus.
  eapply (read_status_checked__status_reads sg task old cur
    (fun v => ret v) X Htrans Hrunning).
  destruct Hexec as [states [Hseen Hwp]].
  exists states. split; [exact Hseen|].
  unfold safe in *.
  apply (proj2 (MonadErrHoare.wp_bind _ _ _ states)).
  eapply (MonadErrHoare.wp_conseq (abs_mutex_read_status sg task) X).
  - intros v s Hv. apply (proj2 (MonadErrHoare.wp_ret v X s)); exact Hv.
  - exact Hwp.
Qed.
Lemma dllseg_payload__holder_recheck : (forall {A} (P:addr -> A -> Assertion) l n x px y py,
 In n l -> DLL.dllseg P x px y py l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.dllseg P x px y py l))%sac.
Proof.
 intros A P l. induction l as [|a l IH]; intros n x px y py Hin; [contradiction|].
 simpl in Hin. simpl DLL.dllseg. Intros z. subst x.
 destruct Hin as [Heq|Hin].
 - subst a. cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
   Exists z. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; reflexivity].
 - sep_apply_l_atomic (IH n z (getPtr a) y py Hin).
   cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
   sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P z (getPtr a) y py l)).
   Exists z. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; reflexivity].
Qed.
Lemma dll_payload__holder_recheck : (forall {A} (P:addr -> A -> Assertion) l n head,
 In n l -> DLL.store_dll P head l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.store_dll P head l))%sac.
Proof.
 intros A P l n head Hin. unfold DLL.store_dll at 1. Intros h pt.
 sep_apply_l_atomic (dllseg_payload__holder_recheck P l n h head head pt Hin).
 cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
 sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P h head head pt l)).
 unfold DLL.store_dll. Exists h pt. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; tauto].
Qed.
Lemma mutex_find_member__holder_recheck : (forall p ms m,
  mutex_delete_find_addr p ms = Some m -> In m ms /\ mutex_addr m = p)%sac.
Proof.
  intros p ms. induction ms as [|a ms IH]; intros m Hfind; simpl in Hfind; [discriminate|].
  destruct (Z.eq_dec (mutex_addr a) p); [inversion Hfind; subst; simpl; auto|].
  destruct (IH m Hfind); simpl; auto.
Qed.
Lemma mutex_holder_cut__holder_recheck sg st p m :
  (mutex_delete_find_addr p st.(os_mutexes) = Some m ->
  os_inv sg st |--
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "holder"))) # Ptr |-> m.(mutex_holder)) **
  (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "holder")))) m.(mutex_holder) -* os_inv sg st))%sac.
Proof.
  intro Hfind. destruct (mutex_find_member__holder_recheck _ _ _ Hfind) as [Hin Hp].
  subst p. unfold os_inv at 1. Intros_p Hworld.
  unfold mutex_inv at 1. Intros_p Hctx.
  pose (wait := pure_suspend_sched_link st.(os_tasks).(task_desc_map)).
  cbv beta iota zeta. fold wait.

  assert (Hnode : In (mutex_link_node m) (map mutex_link_node st.(os_mutexes))) by (apply in_map; exact Hin).
  sep_apply_l_atomic (dll_payload__holder_recheck (store_mutex wait)
    (map mutex_link_node st.(os_mutexes)) (mutex_link_node m)
    sg.(os_mutex_stable).(mutex_list_head) Hnode).
  set (cell := ( store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (m.(mutex_addr)) (CNotation.FET_alias "Mutex")) "holder")))) m.(mutex_holder))%sac).
  set (link := getPtr (mutex_link_node m)).
  change (getData (mutex_link_node m)) with m.
  assert (Hpay : (store_mutex wait link m |-- cell ** (cell -* store_mutex wait link m))%sac).
  { unfold cell, store_mutex at 1. Intros_p Hobj.
    unfold cell. sepcon_assoc_change. cancel.
    apply_sepcon_adjoint.
    unfold store_mutex. split_pure_spatial; [sepcon_assoc_change; cancel|].
    split_pures; dump_pre_spatial; tauto. }
  change (getPtr (mutex_link_node m)) with link.
  rewrite Hpay at 1. sepcon_assoc_change.
  cancel cell. apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 cell (store_mutex wait link m)).
  unfold link.
  sep_apply_l_atomic (derivable1_wand_elim1
    (store_mutex wait (getPtr (mutex_link_node m)) m)
    (DLL.store_dll (store_mutex wait) sg.(os_mutex_stable).(mutex_list_head)
      (map mutex_link_node st.(os_mutexes)))).
  unfold os_inv, mutex_inv. cbv beta iota zeta. fold wait. split_pure_spatial; [sepcon_assoc_change; cancel|].
  split_pures; dump_pre_spatial; tauto.
Qed.
Lemma borrow_exstatus_for_error__holder_recheck : (forall sg held p desc,
  task_desc_map (os_tasks held) p = Some desc ->
  os_inv sg held |--
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> tdExstatus desc) **
  (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus")))) (-KERROR) -* os_inv sg (mutex_task_status p (-KERROR) held)))%sac.
Proof.
  intros global initial target0 descriptor Htarget.
  set (up := fun p d st => replace_task_desc_map
     (update_task_desc_map p (set_task_desc_exstatus d (-KERROR))
       (task_desc_map (os_tasks st))) st).
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d (-KERROR)); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (up p d st)).
  { intros st p d   Hlookup Hwf.
    unfold up, replace_task_desc_map; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d  a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall sg st p d,
    st.(os_tasks).(task_desc_map) p = Some d -> os_world_wf sg st ->
    os_world_wf sg (up p d st)).
  { intros sg st p d Hlookup Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (up p d st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      destruct (Z.eq_dec q p) as [->|Hne].
      - rewrite Hlookup in He. inversion He; subst e.
        exists (set_task_desc_exstatus d (-KERROR)). constructor; simpl; try assumption.
        unfold up, replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
      - exists e. constructor; try assumption.
        unfold up, replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec q p); congruence. }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (up p d st)
        (os_idle_entry sg)) (os_idle st)).
      rewrite Forall_forall. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (set_task_desc_exstatus d (-KERROR))
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : ( forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, DLL.dllseg P x px y py nodes |-- DLL.dllseg Q x px y py nodes)%sac).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [DLL.dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [DLL.dllseg]. fold (@DLL.dllseg A P) (@DLL.dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change ((DLL.dllseg Q z x y py rest |-- DLL.dllseg Q z x y py rest)%sac). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : ( forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes)%sac).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : ( forall T p d  status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) status l q)%sac).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : ( forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) tasks)%sac).
  { intros T p d  tasks Hl.
    assert (Hdet : ( forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) q)%sac).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems)%sac).
  { intros P Q HP sst sems.
    assert (Hpay : ( forall l v, store_semaphore P l v |-- store_semaphore Q l v)%sac).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore")) "pend_list"))))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : ( forall l v, store_mutex P l v |-- store_mutex Q l v)%sac).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "pend_list"))))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : ( forall l v, store_event P l v |-- store_event Q l v)%sac).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event")) "pend_list"))))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : ( forall T p d  head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) head vals)%sac).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : ( forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (up p d st))%sac).
  { intros sg st p d   Hl.
    unfold assign_inv, up, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : ( forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (up p d st))%sac).
  { intros sg st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold up, replace_task_desc_map; cbn; cancel|]. split_pures; dump_pre_spatial.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d (-KERROR))
      (task_desc_map (os_tasks st))) (delay_inactive_map (os_delays st))
      (delay_active_nodes (os_delays st)) (os_tick st)).
    destruct Hw as [Hz Hi Ha Hsorted Hstatus Hwindow]. constructor; auto.
    - intros q e He. unfold update_task_desc_map in He.
      destruct (Z.eq_dec q p) as [->|Hne].
      + inversion He; subst e. exact (Hz p d Hl).
      + exact (Hz q e He).
    - intros a info Hinfo. destruct (Hi a info Hinfo) as [e [He Hd]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr info) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d (-KERROR)); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d (-KERROR)); simpl; tauto.
      + exists e; tauto.
  }
  set (Drest := ( fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + (KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "StackRegisterContext")) <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "sched_link")))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "stack_point"))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "event_id_trigger"))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "event_mode"))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> d.(tdDelay) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "Done"))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : ( forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> d.(tdExstatus) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : ( forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> (-KERROR) ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d (-KERROR)))%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  rename global into sg; rename initial into held; rename target0 into p; rename descriptor into desc; rename Htarget into Hlookup.
  unfold mutex_task_status. rewrite Hlookup.
  fold (up p desc held).
  set (R := (
    “ os_world_wf sg held /\ task_world_wf held ” &&
    IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
      held.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
      (task_link_nodes held.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task held.(os_tasks).(task_desc_map) p **
    Drest p desc **
    store_owned_sched_nodes held.(os_tasks).(task_desc_map) held.(os_tasks).(sched_owned_tasks) **
    store_task_done sg.(os_task_stable).(task_done_ptr)
      sg.(os_task_stable).(task_done_abs) **
    tick_inv sg held **
    delay_inv sg held **
    assign_inv sg held **
    store_prio_lookup_table **
    store_zombie_queue held.(os_tasks).(task_desc_map)
      sg.(os_zombie_head) held.(zombie_queue) **
    sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
    IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
    isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
    exstatus_inv sg held **
    semaphore_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_semaphore_stable) held.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_mutex_stable) held.(os_mutexes) **
    event_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_event_stable) held.(os_events) **
    dataqueue_inv held.(os_semaphores) held.(os_dataqueues))%sac).
  assert (Hcut : ( os_inv sg held |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> desc.(tdExstatus) ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p desc
      (task_desc_map (os_tasks held)) Hlookup).
    sep_apply_l_atomic (Hdescsplit p desc).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> (-KERROR) ** R
    |-- os_inv sg (up p desc held))%sac).
  { unfold R. Intros.
    assert (How : os_world_wf sg (up p desc held)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (up p desc held)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p (set_task_desc_exstatus desc (-KERROR))
        (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc (-KERROR))).
      { unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence. }

      assert (Hmiss : ( store_map_missing_i store_published_task (task_desc_map (os_tasks held)) p |--
        store_map_missing_i store_published_task
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) p)%sac).
      { assert (Heq : forall q, q <> p -> task_desc_map (os_tasks held) q =
          update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held))
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))
          p Heq)). }

      sep_apply_l_atomic Hmiss.

      sep_apply_l_atomic (Hdescnew p desc ).
      sep_apply_l_atomic (store_map_merge store_published_task p (set_task_desc_exstatus desc (-KERROR))
        (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held)) p desc
        (sched_owned_tasks (os_tasks held)) Hlookup).

      sep_apply_l_atomic (Hassign sg held p desc   Hlookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held)) p desc
        (os_zombie_head sg) (zombie_queue held) Hlookup).

      assert (Hwait : ( forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) l q)%sac).
      { intros; apply Hpub; exact Hlookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores held)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes held)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events held)).

      sep_apply_l_atomic (Hdelay sg held p desc Hlookup).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change ((L |--
IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
    held.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes held.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) **
  store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))
    held.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg held **
  delay_inv sg (up p desc held) **
  assign_inv sg (up p desc held) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))
    sg.(os_zombie_head) held.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
  exstatus_inv sg held **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))) sg.(os_semaphore_stable) held.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))) sg.(os_mutex_stable) held.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))) sg.(os_event_stable) held.(os_events) **
  dataqueue_inv held.(os_semaphores) held.(os_dataqueues))%sac) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  sep_apply_l_atomic Hcut.
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> tdExstatus desc)%sac).
  apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
Qed.
Lemma recheck_success_wp__holder_recheck sg p task seen X :
  (safeExec (LastSeen seen) (mutex_obtain_after_observed sg p task KOK) X ->
  exists S, LastSeen seen S /\ mutex_runtime_entry sg p task S /\
    safe S (task_atomic_cmd (mutex_obtain_recheck_locked p task)) X)%sac.
Proof.
  intro H. unfold mutex_obtain_after_observed in H.
  erewrite if_pure_cond_false in H by tauto.
  apply safeExec_assertS_seq in H.
  destruct H as [S [[HS Hseen] Hwp]]. exists S. tauto.
Qed.
Lemma recheck_finish__holder_recheck sg p task seen cur ans out X :
  (Crtos_RTrans seen cur ->
  current_task_running cur ->
  (mutex_obtain_recheck_locked p task).(nrm) cur ans out ->
  safeExec (LastSeen seen) (mutex_obtain_after_observed sg p task KOK) X ->
  safeExec (LastSeen out) (ret ans) X)%sac.
Proof.
  intros Hrel Hrun Hstep Hsafe.
  destruct (recheck_success_wp__holder_recheck _ _ _ _ _ Hsafe)
    as [S [Hs [_ Hwp]]].
  exists (Crtos_RTrans out). split.
  - unfold LastSeen. intro st; split; intro H; exact H.
  - unfold safe. apply (proj2 (wp_ret ans X (Crtos_RTrans out))).
    unfold safe, weakestpre in Hwp. destruct Hwp as [_ Hwp]. eapply Hwp.
    apply (task_atomic_cmd_intro (mutex_obtain_recheck_locked p task) S cur ans out).
    + apply (proj2 (Hs cur)); exact Hrel.
    + exact Hrun.
    + exact Hstep.
Qed.
Lemma recheck_lookups__holder_recheck sg p task seen cur X :
  (Crtos_RTrans seen cur -> current_task_running cur ->
  safeExec (LastSeen seen) (mutex_obtain_after_observed sg p task KOK) X ->
  os_inv sg cur |-- “ mutex_present p cur /\
    exists d, cur.(os_tasks).(task_desc_map) task = Some d ”)%sac.
Proof.
  intros Hrel Hrun Hsafe.
  destruct (recheck_success_wp__holder_recheck _ _ _ _ _ Hsafe)
    as [S [Hs [Hentry _]]].
  apply (Hentry cur); [apply (proj2 (Hs cur)); exact Hrel|exact Hrun].
Qed.
