From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.mutex.KMutexCreate.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec.
Require Import CRTOS_Verify.lib.task.KTaskWakeup.
Import DLL IDNode.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Local Open Scope sac.

(*----- Function KMutexCreate -----*)

Definition KMutexCreate_return_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = (-NOMEMORY))) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X )) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg after )
|--
  (EX (after_2: VarGlobalState) ,
  “ (retval = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after_2 ))
  ||
  (EX (after_3: VarGlobalState) ,
  “ (0 <= retval) ”
  &&  “ (retval < 128) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_3)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after_3 ))
.

Definition KMutexCreate_return_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (after: VarGlobalState)  (PreH1 : (0 <= retval)) (PreH2 : (retval < 128)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg after )
|--
  (EX (after_2: VarGlobalState) ,
  “ (retval = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after_2 ))
  ||
  (EX (after_3: VarGlobalState) ,
  “ (0 <= retval) ”
  &&  “ (retval < 128) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_3)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after_3 ))
.

Definition KMutexCreate_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (OutsideCritical sg before )
.

Module Type VC_Correct.


Axiom proof_of_KMutexCreate_return_wit_1 : KMutexCreate_return_wit_1.
Axiom proof_of_KMutexCreate_return_wit_2 : KMutexCreate_return_wit_2.
Axiom proof_of_KMutexCreate_partial_solve_wit_1 : KMutexCreate_partial_solve_wit_1.

End VC_Correct.
