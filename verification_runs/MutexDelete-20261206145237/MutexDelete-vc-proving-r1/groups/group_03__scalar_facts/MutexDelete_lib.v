From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import MonadErr Monad MonadNotation.
Local Open Scope monad.
(** Continuation after the existing OC waiter-resume call. *)
Definition mutex_delete_after_resume (sg : StableGlobalState) (p : addr)
    : program (VarGlobalState -> Prop) unit :=
  assertS (mutex_detach_entry_condition sg p) ;;
  task_atomic_cmd (abs_mutex_detach_locked p) ;;
  ret tt.
