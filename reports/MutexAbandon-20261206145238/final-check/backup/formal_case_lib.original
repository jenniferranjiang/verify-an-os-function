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
