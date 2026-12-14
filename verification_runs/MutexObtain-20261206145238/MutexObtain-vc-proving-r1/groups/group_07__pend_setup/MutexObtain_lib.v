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
(* pend_setup helpers *)
From Coq Require Import Lia Strings.String.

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
