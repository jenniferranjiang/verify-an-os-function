From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Local Open Scope sac.

(*----- Function KSemaphoreDelete -----*)

Definition KSemaphoreDelete_return_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (OutsideCritical sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (OutsideCritical sg after_2 )
.

Definition KSemaphoreDelete_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (OutsideCritical sg before )
.

Module Type VC_Correct.


Axiom proof_of_KSemaphoreDelete_return_wit_1 : KSemaphoreDelete_return_wit_1.
Axiom proof_of_KSemaphoreDelete_partial_solve_wit_1 : KSemaphoreDelete_partial_solve_wit_1.

End VC_Correct.
