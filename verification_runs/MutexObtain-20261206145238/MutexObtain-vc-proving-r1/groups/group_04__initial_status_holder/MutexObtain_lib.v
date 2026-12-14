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
