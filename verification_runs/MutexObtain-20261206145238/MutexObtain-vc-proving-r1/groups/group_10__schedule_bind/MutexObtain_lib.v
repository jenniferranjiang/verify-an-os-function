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
