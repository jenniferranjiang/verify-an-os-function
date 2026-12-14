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


From Coq Require Import String.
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
