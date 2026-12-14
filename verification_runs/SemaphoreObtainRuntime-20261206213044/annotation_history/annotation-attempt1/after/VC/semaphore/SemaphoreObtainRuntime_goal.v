From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.pendlist.LinklistResume.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreAbandon.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreObtain.
Require Import CRTOS_Verify.lib.mutex.MutexDeleteState.
Local Open Scope sac.

(*----- Function _SemaphoreObtain -----*)

Definition _SemaphoreObtain_safety_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "wait_time" ) )) # Int  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "sem" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "idnode" ) )) # Ptr  |->_)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((INT_MIN) <= msec)) (PreH2 : (msec <= INT_MAX)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id >= 0)) (PreH2 : ((INT_MIN) <= msec)) (PreH3 : (msec <= INT_MAX)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (65535 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 65535) ”
.

Definition _SemaphoreObtain_safety_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id > 65535)) (PreH2 : (id >= 0)) (PreH3 : ((INT_MIN) <= msec)) (PreH4 : (msec <= INT_MAX)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : ((INT_MIN) <= msec)) (PreH3 : (msec <= INT_MAX)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : ((INT_MIN) <= msec)) (PreH3 : (msec <= INT_MAX)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id > 65535)) (PreH2 : (id >= 0)) (PreH3 : ((INT_MIN) <= msec)) (PreH4 : (msec <= INT_MAX)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id <= 65535)) (PreH2 : (id >= 0)) (PreH3 : ((INT_MIN) <= msec)) (PreH4 : (msec <= INT_MAX)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec < 0)) (PreH2 : (id <= 65535)) (PreH3 : (id >= 0)) (PreH4 : ((INT_MIN) <= msec)) (PreH5 : (msec <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec < 0)) (PreH2 : (id <= 65535)) (PreH3 : (id >= 0)) (PreH4 : ((INT_MIN) <= msec)) (PreH5 : (msec <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> (-1))) (PreH2 : (msec < 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> (-1))) (PreH2 : (msec < 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_17 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec >= 0)) (PreH2 : (id <= 65535)) (PreH3 : (id >= 0)) (PreH4 : ((INT_MIN) <= msec)) (PreH5 : (msec <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_18 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec < 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_19 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec = (-1))) (PreH3 : (msec < 0)) (PreH4 : (id <= 65535)) (PreH5 : (id >= 0)) (PreH6 : ((INT_MIN) <= msec)) (PreH7 : (msec <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _SemaphoreObtain_safety_wit_20 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_21 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> 0)) (PreH2 : (msec = (-1))) (PreH3 : (msec < 0)) (PreH4 : (id <= 65535)) (PreH5 : (id >= 0)) (PreH6 : ((INT_MIN) <= msec)) (PreH7 : (msec <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_22 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_23 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_24 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> 0)) (PreH2 : (msec = (-1))) (PreH3 : (msec < 0)) (PreH4 : (id <= 65535)) (PreH5 : (id >= 0)) (PreH6 : ((INT_MIN) <= msec)) (PreH7 : (msec <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_25 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec >= 0)) (PreH4 : (id <= 65535)) (PreH5 : (id >= 0)) (PreH6 : ((INT_MIN) <= msec)) (PreH7 : (msec <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _SemaphoreObtain_safety_wit_26 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _SemaphoreObtain_safety_wit_27 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_28 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_29 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH2 : (retval = NULL_PTR)) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = 0)) (PreH10 : (sem = 0)) (PreH11 : (idnode = 0)) (PreH12 : (Crtos_RTrans before held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_30 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH2 : (retval = NULL_PTR)) (PreH3 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_31 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH2 : (retval <> 0)) (PreH3 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = true)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval id )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_32 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval <> 0)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = true)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval id )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval)
  **  (InsideCritical sg held )
|--
  “ False ”
.

Definition _SemaphoreObtain_safety_wit_33 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = 0)) (PreH7 : (idnode = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH9 : (Crtos_GTrans held held )),
  (OutsideCritical sg held )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_34 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = 0)) (PreH7 : (idnode = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH9 : (Crtos_GTrans held held )),
  (OutsideCritical sg held )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_35 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (0 < (original.(semaphore_value) ))) (PreH2 : (retval = (original.(semaphore_addr) ))) (PreH3 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 <= id)) (PreH11 : (id <= 65535)) (PreH12 : (task = 0)) (PreH13 : (sem = 0)) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_addr) ) <> 0)) (PreH17 : (0 <= (original.(semaphore_value) ))) (PreH18 : ((original.(semaphore_value) ) <= 65535)) (PreH19 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_36 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) = 0)) (PreH2 : (retval = (original.(semaphore_addr) ))) (PreH3 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 <= id)) (PreH11 : (id <= 65535)) (PreH12 : (task = 0)) (PreH13 : (sem = 0)) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_addr) ) <> 0)) (PreH17 : (0 <= (original.(semaphore_value) ))) (PreH18 : ((original.(semaphore_value) ) <= 65535)) (PreH19 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_37 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) <= 0)) (PreH2 : (0 < (original.(semaphore_value) ))) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
|--
  “ False ”
.

Definition _SemaphoreObtain_safety_wit_38 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) > 0)) (PreH2 : ((original.(semaphore_value) ) = 0)) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
|--
  “ False ”
.

Definition _SemaphoreObtain_safety_wit_39 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH9 : (Crtos_GTrans held (replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )),
  (OutsideCritical sg (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_40 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH2 : ((original.(semaphore_value) ) <= 0)) (PreH3 : ((original.(semaphore_value) ) = 0)) (PreH4 : (retval = (original.(semaphore_addr) ))) (PreH5 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH6 : (0 <= id)) (PreH7 : (id <= 65535)) (PreH8 : (KWAIT_FOREVER <= msec)) (PreH9 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH10 : (KWAIT_FOREVER <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (0 <= id)) (PreH13 : (id <= 65535)) (PreH14 : (task = 0)) (PreH15 : (sem = 0)) (PreH16 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH17 : ((original.(semaphore_id) ) = id)) (PreH18 : ((original.(semaphore_addr) ) <> 0)) (PreH19 : (0 <= (original.(semaphore_value) ))) (PreH20 : ((original.(semaphore_value) ) <= 65535)) (PreH21 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg held )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_41 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = 0)) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X )) (PreH9 : (Crtos_GTrans held held )),
  (OutsideCritical sg held )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
|--
  “ (2 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_42 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = 0)) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X )) (PreH9 : (Crtos_GTrans held held )),
  (OutsideCritical sg held )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
|--
  “ (2 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 2) ”
.

Definition _SemaphoreObtain_safety_wit_43 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (task <> 0)) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service task held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_44 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (task <> 0)) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service task held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH21 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH22 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreObtain_safety_wit_45 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (task <> 0)) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (sem = (original.(semaphore_addr) ))) (PreH12 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH13 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : ((original.(semaphore_value) ) = 0)) (PreH16 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH17 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH18 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH19 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_46 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (task <> 0)) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (sem = (original.(semaphore_addr) ))) (PreH12 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH13 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : ((original.(semaphore_value) ) = 0)) (PreH16 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH17 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH18 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH19 : ((sd.(tdDelay) ) = 0)) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_47 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (0 < wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (task <> 0)) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (sem = (original.(semaphore_addr) ))) (PreH12 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH13 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : ((original.(semaphore_value) ) = 0)) (PreH16 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH17 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH18 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH19 : ((sd.(tdDelay) ) = 0)) (PreH20 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH21 : (os_global_context sg )) (PreH22 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_48 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (0 < wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (task <> 0)) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (sem = (original.(semaphore_addr) ))) (PreH12 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH13 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : ((original.(semaphore_value) ) = 0)) (PreH16 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH17 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH18 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH19 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH20 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH21 : (os_global_context sg )) (PreH22 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreObtain_safety_wit_49 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (after_wakeup: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH6 : (Crtos_GTrans held after_wakeup )),
  (OutsideCritical sg after_wakeup )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "wakeup_id" ) )) # Int  |-> rollback_id)
|--
  “ (5 <> (INT_MIN)) ”
.

Definition _SemaphoreObtain_safety_wit_50 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (after_wakeup: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH6 : (Crtos_GTrans held after_wakeup )),
  (OutsideCritical sg after_wakeup )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "wakeup_id" ) )) # Int  |-> rollback_id)
|--
  “ (5 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 5) ”
.

Definition _SemaphoreObtain_entail_wit_1_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (0 = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= 0) ”
  &&  “ (0 < KTICK_HALF_RANGE) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  “ (0 < KTICK_HALF_RANGE) ”
  &&  “ (KWAIT_FOREVER <= 0) ”
  &&  “ (0 = (semaphore_wait_ticks (0))) ”
  &&  “ (KWAIT_FOREVER <= 0) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_1_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (0 < KTICK_HALF_RANGE)
.

Definition _SemaphoreObtain_entail_wit_1_1_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (KWAIT_FOREVER <= 0)
.

Definition _SemaphoreObtain_entail_wit_1_1_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (0 = (semaphore_wait_ticks (0)))
.

Definition _SemaphoreObtain_entail_wit_1_1_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = 0)) (PreH2 : (msec >= 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (KWAIT_FOREVER <= 0)
.

Definition _SemaphoreObtain_entail_wit_1_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ ((-1) = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= (-1)) ”
  &&  “ ((-1) < KTICK_HALF_RANGE) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  “ ((-1) < KTICK_HALF_RANGE) ”
  &&  “ (KWAIT_FOREVER <= (-1)) ”
  &&  “ ((-1) = (semaphore_wait_ticks ((-1)))) ”
  &&  “ (KWAIT_FOREVER <= (-1)) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_1_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((-1) < KTICK_HALF_RANGE)
.

Definition _SemaphoreObtain_entail_wit_1_2_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (KWAIT_FOREVER <= (-1))
.

Definition _SemaphoreObtain_entail_wit_1_2_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((-1) = (semaphore_wait_ticks ((-1))))
.

Definition _SemaphoreObtain_entail_wit_1_2_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec = (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec = (-1))) (PreH4 : (msec < 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (KWAIT_FOREVER <= (-1))
.

Definition _SemaphoreObtain_entail_wit_1_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms (msec)))) (PreH2 : (msec <> (-1))) (PreH3 : (msec <> 0)) (PreH4 : (msec >= 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ ((signed_last_nbits (retval) (32)) = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= (signed_last_nbits (retval) (32))) ”
  &&  “ ((signed_last_nbits (retval) (32)) < KTICK_HALF_RANGE) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms (msec)))) (PreH2 : (msec <> (-1))) (PreH3 : (msec <> 0)) (PreH4 : (msec >= 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  “ ((signed_last_nbits (retval) (32)) < KTICK_HALF_RANGE) ”
  &&  “ (KWAIT_FOREVER <= (signed_last_nbits (retval) (32))) ”
  &&  “ ((signed_last_nbits (retval) (32)) = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_1_3_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms (msec)))) (PreH2 : (msec <> (-1))) (PreH3 : (msec <> 0)) (PreH4 : (msec >= 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((signed_last_nbits (retval) (32)) < KTICK_HALF_RANGE)
.

Definition _SemaphoreObtain_entail_wit_1_3_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms (msec)))) (PreH2 : (msec <> (-1))) (PreH3 : (msec <> 0)) (PreH4 : (msec >= 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (KWAIT_FOREVER <= (signed_last_nbits (retval) (32)))
.

Definition _SemaphoreObtain_entail_wit_1_3_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms (msec)))) (PreH2 : (msec <> (-1))) (PreH3 : (msec <> 0)) (PreH4 : (msec >= 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((signed_last_nbits (retval) (32)) = (semaphore_wait_ticks (msec)))
.

Definition _SemaphoreObtain_entail_wit_1_3_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms (msec)))) (PreH2 : (msec <> (-1))) (PreH3 : (msec <> 0)) (PreH4 : (msec >= 0)) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : ((INT_MIN) <= msec)) (PreH8 : (msec <= INT_MAX)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (KWAIT_FOREVER <= msec)
.

Definition _SemaphoreObtain_entail_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (wait_time: Z) (lock: Z) (task: Z) (sem: Z) (idnode: Z) (st_lock: VarGlobalState)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (lock = 0)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  EX (held: VarGlobalState) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (idnode = 0) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
.

Definition _SemaphoreObtain_entail_wit_3_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (retval = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans held held ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
).

Definition _SemaphoreObtain_entail_wit_3_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held held ) ”
.

Definition _SemaphoreObtain_entail_wit_3_1_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
.

Definition _SemaphoreObtain_entail_wit_3_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  (InsideCritical sg held )
  **  (os_inv sg held )
.

Definition _SemaphoreObtain_entail_wit_3_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (retval = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans held held ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
).

Definition _SemaphoreObtain_entail_wit_3_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held held ) ”
.

Definition _SemaphoreObtain_entail_wit_3_2_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
.

Definition _SemaphoreObtain_entail_wit_3_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  (InsideCritical sg held )
  **  (os_inv sg held )
.

Definition _SemaphoreObtain_entail_wit_4_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  EX (original: SemaphoreAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : (0 <= id)) (PreH5 : (id <= 65535)) (PreH6 : (KWAIT_FOREVER <= msec)) (PreH7 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = 0)) (PreH12 : (idnode = 0)) (PreH13 : (Crtos_RTrans before held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  EX (original: SemaphoreAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
).

Definition _SemaphoreObtain_entail_wit_4_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  EX (original: SemaphoreAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = false)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  EX (original: SemaphoreAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
).

Definition _SemaphoreObtain_entail_wit_4_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval <> 0)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = true)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval id )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  EX (original: SemaphoreAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval <> 0)) (PreH4 : ((idmanager_query ((semaphore_manager ((held.(os_semaphores) )))) (id)) = true)) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : (idnode = 0)) (PreH14 : (Crtos_RTrans before held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval id )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  EX (original: SemaphoreAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
).

Definition _SemaphoreObtain_entail_wit_5 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) > 0)) (PreH2 : (0 < (original.(semaphore_value) ))) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> ((original.(semaphore_value) ) - 1 ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = 0) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans held (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) > 0)) (PreH2 : (0 < (original.(semaphore_value) ))) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> ((original.(semaphore_value) ) - 1 ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (replace_semaphores ((semaphore_set_value (retval) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value (retval) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )
).

Definition _SemaphoreObtain_entail_wit_5_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) > 0)) (PreH2 : (0 < (original.(semaphore_value) ))) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> ((original.(semaphore_value) ) - 1 ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (replace_semaphores ((semaphore_set_value (retval) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) ) ”
.

Definition _SemaphoreObtain_entail_wit_5_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) > 0)) (PreH2 : (0 < (original.(semaphore_value) ))) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> ((original.(semaphore_value) ) - 1 ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value (retval) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
.

Definition _SemaphoreObtain_entail_wit_5_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) > 0)) (PreH2 : (0 < (original.(semaphore_value) ))) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> ((original.(semaphore_value) ) - 1 ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  (InsideCritical sg held )
|--
  (InsideCritical sg held )
  **  (os_inv sg (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )
.

Definition _SemaphoreObtain_entail_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (wait_time = 0)) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : ((original.(semaphore_value) ) <= 0)) (PreH4 : ((original.(semaphore_value) ) = 0)) (PreH5 : (retval = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH7 : (0 <= id)) (PreH8 : (id <= 65535)) (PreH9 : (KWAIT_FOREVER <= msec)) (PreH10 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH11 : (KWAIT_FOREVER <= wait_time)) (PreH12 : (wait_time < KTICK_HALF_RANGE)) (PreH13 : (0 <= id)) (PreH14 : (id <= 65535)) (PreH15 : (task = 0)) (PreH16 : (sem = 0)) (PreH17 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH18 : ((original.(semaphore_id) ) = id)) (PreH19 : ((original.(semaphore_addr) ) <> 0)) (PreH20 : (0 <= (original.(semaphore_value) ))) (PreH21 : ((original.(semaphore_value) ) <= 65535)) (PreH22 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg held )
  **  (InsideCritical sg held )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = 0) ”
  &&  “ (task = 0) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X ) ”
  &&  “ (Crtos_GTrans held held ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (wait_time = 0)) (PreH2 : ((original.(semaphore_value) ) <= 0)) (PreH3 : ((original.(semaphore_value) ) = 0)) (PreH4 : (retval = (original.(semaphore_addr) ))) (PreH5 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH6 : (0 <= id)) (PreH7 : (id <= 65535)) (PreH8 : (KWAIT_FOREVER <= msec)) (PreH9 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH10 : (KWAIT_FOREVER <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (0 <= id)) (PreH13 : (id <= 65535)) (PreH14 : (task = 0)) (PreH15 : (sem = 0)) (PreH16 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH17 : ((original.(semaphore_id) ) = id)) (PreH18 : ((original.(semaphore_addr) ) <> 0)) (PreH19 : (0 <= (original.(semaphore_value) ))) (PreH20 : ((original.(semaphore_value) ) <= 65535)) (PreH21 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  “ (Crtos_GTrans held held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_6_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (wait_time = 0)) (PreH2 : ((original.(semaphore_value) ) <= 0)) (PreH3 : ((original.(semaphore_value) ) = 0)) (PreH4 : (retval = (original.(semaphore_addr) ))) (PreH5 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH6 : (0 <= id)) (PreH7 : (id <= 65535)) (PreH8 : (KWAIT_FOREVER <= msec)) (PreH9 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH10 : (KWAIT_FOREVER <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (0 <= id)) (PreH13 : (id <= 65535)) (PreH14 : (task = 0)) (PreH15 : (sem = 0)) (PreH16 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH17 : ((original.(semaphore_id) ) = id)) (PreH18 : ((original.(semaphore_addr) ) <> 0)) (PreH19 : (0 <= (original.(semaphore_value) ))) (PreH20 : ((original.(semaphore_value) ) <= 65535)) (PreH21 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (Crtos_GTrans held held )
.

Definition _SemaphoreObtain_entail_wit_6_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (wait_time = 0)) (PreH2 : ((original.(semaphore_value) ) <= 0)) (PreH3 : ((original.(semaphore_value) ) = 0)) (PreH4 : (retval = (original.(semaphore_addr) ))) (PreH5 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH6 : (0 <= id)) (PreH7 : (id <= 65535)) (PreH8 : (KWAIT_FOREVER <= msec)) (PreH9 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH10 : (KWAIT_FOREVER <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (0 <= id)) (PreH13 : (id <= 65535)) (PreH14 : (task = 0)) (PreH15 : (sem = 0)) (PreH16 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH17 : ((original.(semaphore_id) ) = id)) (PreH18 : ((original.(semaphore_addr) ) <> 0)) (PreH19 : (0 <= (original.(semaphore_value) ))) (PreH20 : ((original.(semaphore_value) ) <= 65535)) (PreH21 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X )
.

Definition _SemaphoreObtain_entail_wit_7 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : ((original.(semaphore_value) ) <= 0)) (PreH4 : ((original.(semaphore_value) ) = 0)) (PreH5 : (retval = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH7 : (0 <= id)) (PreH8 : (id <= 65535)) (PreH9 : (KWAIT_FOREVER <= msec)) (PreH10 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH11 : (KWAIT_FOREVER <= wait_time)) (PreH12 : (wait_time < KTICK_HALF_RANGE)) (PreH13 : (0 <= id)) (PreH14 : (id <= 65535)) (PreH15 : (task = 0)) (PreH16 : (sem = 0)) (PreH17 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH18 : ((original.(semaphore_id) ) = id)) (PreH19 : ((original.(semaphore_addr) ) <> 0)) (PreH20 : (0 <= (original.(semaphore_value) ))) (PreH21 : ((original.(semaphore_value) ) <= 65535)) (PreH22 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg held )
  **  (InsideCritical sg held )
|--
  EX (running_desc: TaskDescriptorAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = 0) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc))) ”
  &&  “ (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(semaphore_value) ) <= 0)) (PreH3 : ((original.(semaphore_value) ) = 0)) (PreH4 : (retval = (original.(semaphore_addr) ))) (PreH5 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH6 : (0 <= id)) (PreH7 : (id <= 65535)) (PreH8 : (KWAIT_FOREVER <= msec)) (PreH9 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH10 : (KWAIT_FOREVER <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (0 <= id)) (PreH13 : (id <= 65535)) (PreH14 : (task = 0)) (PreH15 : (sem = 0)) (PreH16 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH17 : ((original.(semaphore_id) ) = id)) (PreH18 : ((original.(semaphore_addr) ) <> 0)) (PreH19 : (0 <= (original.(semaphore_value) ))) (PreH20 : ((original.(semaphore_value) ) <= 65535)) (PreH21 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (running_desc: TaskDescriptorAbs) ,
  “ (((held.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc))) ”
  &&  “ (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held ) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (running_desc: TaskDescriptorAbs) (retval: Z)  (PreH1 : (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) ))) (PreH2 : (retval = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = 0)) (PreH11 : (sem = (original.(semaphore_addr) ))) (PreH12 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH13 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : ((original.(semaphore_value) ) = 0)) (PreH16 : (((held.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH17 : (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc)))) (PreH18 : (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH19 : (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held )) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg held )
  **  (InsideCritical sg held )
|--
  EX (desc: TaskDescriptorAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (((held.(os_assign) ).(assignRunningTask) )) (desc) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (running_desc: TaskDescriptorAbs) (retval: Z)  (PreH1 : (retval = ((held.(os_assign) ).(assignRunningTask) ))) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = 0)) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (((held.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH16 : (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc)))) (PreH17 : (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH18 : (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held )) (PreH19 : (Crtos_RTrans before held )) (PreH20 : (current_task_running held )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg held )
  **  (InsideCritical sg held )
|--
  EX (desc: TaskDescriptorAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (((held.(os_assign) ).(assignRunningTask) )) (desc) (held)))) )
).

Definition _SemaphoreObtain_entail_wit_9 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (task <> 0)) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service task held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (InsideCritical sg held )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (task <> 0) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service task held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  “ (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  “ (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (task <> 0)) (PreH18 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH19 : (ktask_not_os_service task held )) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (InsideCritical sg held )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
|--
  “ (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) ) ”
  &&  “ (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
).

Definition _SemaphoreObtain_entail_wit_9_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (task <> 0)) (PreH18 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH19 : (ktask_not_os_service task held )) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (InsideCritical sg held )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
|--
  “ (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) ) ”
.

Definition _SemaphoreObtain_entail_wit_9_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (task <> 0)) (PreH18 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH19 : (ktask_not_os_service task held )) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (InsideCritical sg held )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
|--
  “ (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
.

Definition _SemaphoreObtain_entail_wit_9_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (task <> 0)) (PreH18 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH19 : (ktask_not_os_service task held )) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (InsideCritical sg held )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
|--
  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
.

Definition _SemaphoreObtain_entail_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (task <> 0)) (PreH18 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH19 : (ktask_not_os_service task held )) (PreH20 : (Crtos_RTrans before held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH23 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH24 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  (os_inv sg after )
  **  (InsideCritical sg held )
|--
  (EX (suspended: VarGlobalState)  (sd: TaskDescriptorAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended ))
  ||
  (EX (suspended: VarGlobalState)  (sd: TaskDescriptorAbs) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended ))
.

Definition _SemaphoreObtain_entail_wit_11_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH2 : (wait_time > 0)) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH11 : (task <> 0)) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (sem = (original.(semaphore_addr) ))) (PreH14 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_value) ) = 0)) (PreH18 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH19 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH20 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH21 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg suspended )
  **  (InsideCritical sg held )
|--
  (EX (delay_frame: Assertion) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
  ||
  (EX (delay_frame: Assertion) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
.

Definition _SemaphoreObtain_entail_wit_11_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH2 : (wait_time > 0)) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : (KWAIT_FOREVER <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH11 : (task <> 0)) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (sem = (original.(semaphore_addr) ))) (PreH14 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_value) ) = 0)) (PreH18 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH19 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH20 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH21 : ((sd.(tdDelay) ) = 0)) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg suspended )
  **  (InsideCritical sg held )
|--
  (EX (delay_frame: Assertion) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
  ||
  (EX (delay_frame: Assertion) ,
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
.

Definition _SemaphoreObtain_entail_wit_12_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended )
).

Definition _SemaphoreObtain_entail_wit_12_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
.

Definition _SemaphoreObtain_entail_wit_12_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  (InsideCritical sg held )
  **  (os_inv sg suspended )
.

Definition _SemaphoreObtain_entail_wit_12_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended )
).

Definition _SemaphoreObtain_entail_wit_12_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
.

Definition _SemaphoreObtain_entail_wit_12_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval <> 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  (InsideCritical sg held )
  **  (os_inv sg suspended )
.

Definition _SemaphoreObtain_entail_wit_13_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (task_2: Z) (desc_2: TaskDescriptorAbs) (after: VarGlobalState)  (PreH1 : (task_2 <> 0)) (PreH2 : (get_task_with_idnode_success sg suspended rollback_id task_2 )) (PreH3 : (((suspended.(os_tasks) ).(task_desc_map) (task_2)) = ((@Some TaskDescriptorAbs) (desc_2)))) (PreH4 : (((desc_2.(tdSchedMember) ).(tsmStat) ) <> TSK_SUSPEND)) (PreH5 : (retval = (-KERROR))) (PreH6 : (after = suspended)) (PreH7 : (0 <= rollback_id)) (PreH8 : (rollback_id < 65536)) (PreH9 : (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) )) (PreH10 : (0 <= id)) (PreH11 : (id <= 65535)) (PreH12 : (KWAIT_FOREVER <= msec)) (PreH13 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH14 : (0 < wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (task <> 0)) (PreH18 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : ((original.(semaphore_value) ) = 0)) (PreH24 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH25 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH26 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH27 : (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended )) (PreH28 : (Crtos_RTrans before held )) (PreH29 : (current_task_running held )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg after )
  **  (InsideCritical sg held )
|--
  EX (after_wakeup: VarGlobalState) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans held after_wakeup ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after_wakeup )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (task_2: Z) (desc_2: TaskDescriptorAbs) (after: VarGlobalState)  (PreH1 : (task_2 <> 0)) (PreH2 : (get_task_with_idnode_success sg suspended rollback_id task_2 )) (PreH3 : (((suspended.(os_tasks) ).(task_desc_map) (task_2)) = ((@Some TaskDescriptorAbs) (desc_2)))) (PreH4 : (((desc_2.(tdSchedMember) ).(tsmStat) ) <> TSK_SUSPEND)) (PreH5 : (retval = (-KERROR))) (PreH6 : (after = suspended)) (PreH7 : (0 <= rollback_id)) (PreH8 : (rollback_id < 65536)) (PreH9 : (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) )) (PreH10 : (0 <= id)) (PreH11 : (id <= 65535)) (PreH12 : (KWAIT_FOREVER <= msec)) (PreH13 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH14 : (0 < wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (task <> 0)) (PreH18 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : ((original.(semaphore_value) ) = 0)) (PreH24 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH25 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH26 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH27 : (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended )) (PreH28 : (Crtos_RTrans before held )) (PreH29 : (current_task_running held )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (after_wakeup: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (suspended)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans held suspended ) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_13_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (task_2: Z) (desc_2: TaskDescriptorAbs) (after: VarGlobalState)  (PreH1 : (task_2 <> 0)) (PreH2 : (get_task_with_idnode_success sg suspended rollback_id task_2 )) (PreH3 : (((suspended.(os_tasks) ).(task_desc_map) (task_2)) = ((@Some TaskDescriptorAbs) (desc_2)))) (PreH4 : (((desc_2.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH5 : (retval = KOK)) (PreH6 : (ktask_wakeup_step task_2 desc_2 suspended after )) (PreH7 : (0 <= rollback_id)) (PreH8 : (rollback_id < 65536)) (PreH9 : (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) )) (PreH10 : (0 <= id)) (PreH11 : (id <= 65535)) (PreH12 : (KWAIT_FOREVER <= msec)) (PreH13 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH14 : (0 < wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (task <> 0)) (PreH18 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : ((original.(semaphore_value) ) = 0)) (PreH24 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH25 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH26 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH27 : (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended )) (PreH28 : (Crtos_RTrans before held )) (PreH29 : (current_task_running held )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg after )
  **  (InsideCritical sg held )
|--
  EX (after_wakeup: VarGlobalState) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans held after_wakeup ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after_wakeup )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (task_2: Z) (desc_2: TaskDescriptorAbs) (after: VarGlobalState)  (PreH1 : (task_2 <> 0)) (PreH2 : (get_task_with_idnode_success sg suspended rollback_id task_2 )) (PreH3 : (((suspended.(os_tasks) ).(task_desc_map) (task_2)) = ((@Some TaskDescriptorAbs) (desc_2)))) (PreH4 : (((desc_2.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH5 : (retval = KOK)) (PreH6 : (ktask_wakeup_step task_2 desc_2 suspended after )) (PreH7 : (0 <= rollback_id)) (PreH8 : (rollback_id < 65536)) (PreH9 : (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) )) (PreH10 : (0 <= id)) (PreH11 : (id <= 65535)) (PreH12 : (KWAIT_FOREVER <= msec)) (PreH13 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH14 : (0 < wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (task <> 0)) (PreH18 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : ((original.(semaphore_value) ) = 0)) (PreH24 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH25 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH26 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH27 : (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended )) (PreH28 : (Crtos_RTrans before held )) (PreH29 : (current_task_running held )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (after_wakeup: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_14_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval = 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval = 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
).

Definition _SemaphoreObtain_entail_wit_14_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval = 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (retval = 0)) (PreH2 : (ktask_set_delay_step task sd wait_time delay_after suspended retval st_after )) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (0 < wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH22 : (os_global_context sg )) (PreH23 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH24 : (Crtos_RTrans before held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
).

Definition _SemaphoreObtain_entail_wit_14_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (suspended)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg ((held.(os_assign) ).(assignRunningTask) ) (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (((held.(os_assign) ).(assignRunningTask) ))))) X ))) ”
  &&  “ (Crtos_GTrans held suspended ) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_14_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (prepared: VarGlobalState)  (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (suspended)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg ((held.(os_assign) ).(assignRunningTask) ) (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (((held.(os_assign) ).(assignRunningTask) ))))) X ))) ”
  &&  “ (Crtos_GTrans held suspended ) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_15 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y )) (PreH2 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH3 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH4 : (task <> 0)) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y )) (PreH8 : forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )))) (PreH9 : (Crtos_GTrans held prepared )),
  (OutsideCritical sg after )
|--
  EX (scheduled: VarGlobalState) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ) ”
  &&  (OutsideCritical sg scheduled )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y )) (PreH2 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH3 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH4 : (task <> 0)) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y )) (PreH8 : forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )))) (PreH9 : (Crtos_GTrans held prepared )),
  TT && emp 
|--
  EX (scheduled: VarGlobalState) ,
  “ (semaphore_status_entry sg ((held.(os_assign) ).(assignRunningTask) ) (Crtos_RTrans (after)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@task_atomic_cmd Z) ((semaphore_read_status (((held.(os_assign) ).(assignRunningTask) ))))) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_entail_wit_16 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (st_lock: VarGlobalState)  (PreH1 : (Crtos_RTrans scheduled st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH4 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  EX (observed: VarGlobalState)  (status_desc: TaskDescriptorAbs) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans scheduled observed ) ”
  &&  “ (current_task_running observed ) ”
  &&  “ (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ) ”
  &&  “ (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc))) ”
  &&  (InsideCritical sg observed )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (st_lock: VarGlobalState)  (PreH1 : (Crtos_RTrans scheduled st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH4 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  EX (observed: VarGlobalState)  (status_desc: TaskDescriptorAbs) ,
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans scheduled observed ) ”
  &&  “ (current_task_running observed ) ”
  &&  “ (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ) ”
  &&  “ (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc))) ”
  &&  (InsideCritical sg observed )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
).

Definition _SemaphoreObtain_entail_wit_17 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : (Crtos_RTrans scheduled observed )) (PreH6 : (current_task_running observed )) (PreH7 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )) (PreH9 : (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc)))),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (InsideCritical sg observed )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((status_desc.(tdExstatus) ) = (status_desc.(tdExstatus) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((status_desc.(tdExstatus) ))) X ) ”
  &&  “ (Crtos_GTrans observed observed ) ”
  &&  (InsideCritical sg observed )
  **  (os_inv sg observed )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : ((status_desc.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((status_desc.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH4 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : (Crtos_RTrans scheduled observed )) (PreH8 : (current_task_running observed )) (PreH9 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )) (PreH11 : (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc)))),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (InsideCritical sg observed )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ (Crtos_GTrans observed observed ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((status_desc.(tdExstatus) ))) X ) ”
  &&  (InsideCritical sg observed )
  **  (os_inv sg observed )
).

Definition _SemaphoreObtain_entail_wit_17_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : ((status_desc.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((status_desc.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH4 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : (Crtos_RTrans scheduled observed )) (PreH8 : (current_task_running observed )) (PreH9 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )) (PreH11 : (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc)))),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (InsideCritical sg observed )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ (Crtos_GTrans observed observed ) ”
.

Definition _SemaphoreObtain_entail_wit_17_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : ((status_desc.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((status_desc.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH4 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : (Crtos_RTrans scheduled observed )) (PreH8 : (current_task_running observed )) (PreH9 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )) (PreH11 : (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc)))),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (InsideCritical sg observed )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((status_desc.(tdExstatus) ))) X ) ”
.

Definition _SemaphoreObtain_entail_wit_17_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : ((status_desc.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((status_desc.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH4 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH5 : (sem = (original.(semaphore_addr) ))) (PreH6 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH7 : (Crtos_RTrans scheduled observed )) (PreH8 : (current_task_running observed )) (PreH9 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )) (PreH11 : (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc)))),
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (InsideCritical sg observed )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  (InsideCritical sg observed )
  **  (os_inv sg observed )
.

Definition _SemaphoreObtain_return_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (result: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : (result = (status_desc.(tdExstatus) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (result)) X )) (PreH7 : (Crtos_GTrans observed observed )),
  (OutsideCritical sg observed )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (result)) X ) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreObtain_return_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (after_wakeup: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH6 : (Crtos_GTrans held after_wakeup )),
  (OutsideCritical sg after_wakeup )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (after_wakeup: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH6 : (Crtos_GTrans held after_wakeup )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_return_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = 0)) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X )) (PreH9 : (Crtos_GTrans held held )),
  (OutsideCritical sg held )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X ) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreObtain_return_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH9 : (Crtos_GTrans held (replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )),
  (OutsideCritical sg (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH9 : (Crtos_GTrans held (replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_return_wit_5 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = 0)) (PreH7 : (idnode = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH9 : (Crtos_GTrans held held )),
  (OutsideCritical sg held )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = 0)) (PreH7 : (idnode = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH9 : (Crtos_GTrans held held )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_return_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> (-1))) (PreH2 : (msec < 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> (-1))) (PreH2 : (msec < 0)) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : ((INT_MIN) <= msec)) (PreH6 : (msec <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_return_wit_7 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : ((INT_MIN) <= msec)) (PreH3 : (msec <= INT_MAX)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : ((INT_MIN) <= msec)) (PreH3 : (msec <= INT_MAX)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_return_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id > 65535)) (PreH2 : (id >= 0)) (PreH3 : ((INT_MIN) <= msec)) (PreH4 : (msec <= INT_MAX)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id > 65535)) (PreH2 : (id >= 0)) (PreH3 : ((INT_MIN) <= msec)) (PreH4 : (msec <= INT_MAX)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition _SemaphoreObtain_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _SemaphoreObtain_partial_solve_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((INT_MIN) <= msec)) (PreH2 : (msec <= INT_MAX)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
  **  (OutsideCritical sg before )
|--
  “ ((INT_MIN) <= msec) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
  **  (OutsideCritical sg before )
.

Definition _SemaphoreObtain_partial_solve_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <> (-1))) (PreH2 : (msec <> 0)) (PreH3 : (msec >= 0)) (PreH4 : (id <= 65535)) (PreH5 : (id >= 0)) (PreH6 : ((INT_MIN) <= msec)) (PreH7 : (msec <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ (msec <> (-1)) ”
  &&  “ (msec <> 0) ”
  &&  “ (msec >= 0) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ ((INT_MIN) <= msec) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _SemaphoreObtain_partial_solve_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (wait_time: Z) (lock: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (KWAIT_FOREVER <= wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (lock = 0)) (PreH8 : (task = 0)) (PreH9 : (sem = 0)) (PreH10 : (idnode = 0)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (lock = 0) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (idnode = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _SemaphoreObtain_partial_solve_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (KWAIT_FOREVER <= wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (task = 0)) (PreH8 : (sem = 0)) (PreH9 : (idnode = 0)) (PreH10 : (Crtos_RTrans before held )) (PreH11 : (current_task_running held )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (idnode = 0) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (KWAIT_FOREVER <= wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (task = 0)) (PreH8 : (sem = 0)) (PreH9 : (idnode = 0)) (PreH10 : (Crtos_RTrans before held )) (PreH11 : (current_task_running held )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (0 <= id) ”
  &&  “ (id < 65536) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (idnode = 0) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = 0)) (PreH7 : (idnode = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH9 : (Crtos_GTrans held held )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ (Crtos_GTrans held held ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (idnode = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans held held ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (KWAIT_FOREVER <= wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (0 <= id)) (PreH8 : (id <= 65535)) (PreH9 : (task = 0)) (PreH10 : (sem = 0)) (PreH11 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH12 : ((original.(semaphore_id) ) = id)) (PreH13 : ((original.(semaphore_addr) ) <> 0)) (PreH14 : (0 <= (original.(semaphore_value) ))) (PreH15 : ((original.(semaphore_value) ) <= 65535)) (PreH16 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : (retval = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH3 : (0 <= id)) (PreH4 : (id <= 65535)) (PreH5 : (KWAIT_FOREVER <= msec)) (PreH6 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 <= id)) (PreH10 : (id <= 65535)) (PreH11 : (task = 0)) (PreH12 : (sem = 0)) (PreH13 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : ((original.(semaphore_addr) ) <> 0)) (PreH16 : (0 <= (original.(semaphore_value) ))) (PreH17 : ((original.(semaphore_value) ) <= 65535)) (PreH18 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH19 : (Crtos_RTrans before held )) (PreH20 : (current_task_running held )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (retval = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((retval)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH2 : (0 < (original.(semaphore_value) ))) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (0 < (original.(semaphore_value) )) ”
  &&  “ (retval = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((retval)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH2 : ((original.(semaphore_value) ) = 0)) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (retval = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((retval)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH9 : (Crtos_GTrans held (replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )),
  (InsideCritical sg held )
  **  (os_inv sg (replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )
|--
  “ (Crtos_GTrans held (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans held (replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (replace_semaphores ((semaphore_set_value ((original.(semaphore_addr) )) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)) )
.

Definition _SemaphoreObtain_partial_solve_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (retval: Z)  (PreH1 : ((original.(semaphore_value) ) <= 0)) (PreH2 : ((original.(semaphore_value) ) = 0)) (PreH3 : (retval = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((retval)  # "Semaphore" ->ₛ "id"))) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (KWAIT_FOREVER <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (0 <= id)) (PreH12 : (id <= 65535)) (PreH13 : (task = 0)) (PreH14 : (sem = 0)) (PreH15 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH16 : ((original.(semaphore_id) ) = id)) (PreH17 : ((original.(semaphore_addr) ) <> 0)) (PreH18 : (0 <= (original.(semaphore_value) ))) (PreH19 : ((original.(semaphore_value) ) <= 65535)) (PreH20 : (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (0 = 0) ”
  &&  “ ((original.(semaphore_value) ) <= 0) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (retval = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((retval)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (task = 0) ”
  &&  “ (sem = 0) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_value) )) ”
  &&  “ ((original.(semaphore_value) ) <= 65535) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (wand (store_ushort (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = 0)) (PreH5 : (task = 0)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X )) (PreH9 : (Crtos_GTrans held held )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ (Crtos_GTrans held held ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = 0) ”
  &&  “ (task = 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (held)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X ) ”
  &&  “ (Crtos_GTrans held held ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (running_desc: TaskDescriptorAbs)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = 0)) (PreH9 : (sem = (original.(semaphore_addr) ))) (PreH10 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH11 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH12 : ((original.(semaphore_id) ) = id)) (PreH13 : ((original.(semaphore_value) ) = 0)) (PreH14 : (((held.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH15 : (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc)))) (PreH16 : (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc))) ”
  &&  “ (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (running_desc: TaskDescriptorAbs)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = 0)) (PreH9 : (sem = (original.(semaphore_addr) ))) (PreH10 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH11 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH12 : ((original.(semaphore_id) ) = id)) (PreH13 : ((original.(semaphore_value) ) = 0)) (PreH14 : (((held.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH15 : (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc)))) (PreH16 : (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((held.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc))) ”
  &&  “ (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((held.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_17 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (running_desc: TaskDescriptorAbs) (retval: Z)  (PreH1 : (retval = ((held.(os_assign) ).(assignRunningTask) ))) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = 0)) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (((held.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH16 : (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc)))) (PreH17 : (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH18 : (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held )) (PreH19 : (Crtos_RTrans before held )) (PreH20 : (current_task_running held )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((held.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (held)) )
  **  ((( &( "task" ) )) # Ptr  |-> retval)
  **  (InsideCritical sg held )
|--
  “ (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (retval = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (((held.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (running_desc))) ”
  &&  “ (((running_desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service ((held.(os_assign) ).(assignRunningTask) ) held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((( &( "task" ) )) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((held.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_18 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (task <> 0)) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service task held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (task <> 0) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service task held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (InsideCritical sg held )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) (0)) (os_inv (sg) ((semaphore_clear_status (task) (desc) (held)))) )
.

Definition _SemaphoreObtain_partial_solve_wit_19_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (task <> 0)) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service task held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH21 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH22 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
|--
  “ (current_task_running (semaphore_clear_status (task) (desc) (held)) ) ”
  &&  “ (task = (((semaphore_clear_status (task) (desc) (held)).(os_assign) ).(assignRunningTask) )) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head (sem))) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= INT_MAX)) (PreH2 : (saved <= INT_MAX)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (wait_time >= INT_MIN)) (PreH6 : (saved >= INT_MIN)) (PreH7 : (msec >= INT_MIN)) (PreH8 : (id >= INT_MIN)) (PreH9 : (0 <= id)) (PreH10 : (id <= 65535)) (PreH11 : (KWAIT_FOREVER <= msec)) (PreH12 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH13 : (wait_time <> 0)) (PreH14 : (KWAIT_FOREVER <= wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH18 : (sem = (original.(semaphore_addr) ))) (PreH19 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH20 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH21 : ((original.(semaphore_id) ) = id)) (PreH22 : ((original.(semaphore_value) ) = 0)) (PreH23 : (task <> 0)) (PreH24 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH25 : (ktask_not_os_service task held )) (PreH26 : (Crtos_RTrans before held )) (PreH27 : (current_task_running held )) (PreH28 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH29 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH30 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
|--
  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head (sem))) ”
  &&  “ (task = (((semaphore_clear_status (task) (desc) (held)).(os_assign) ).(assignRunningTask) )) ”
  &&  “ (current_task_running (semaphore_clear_status (task) (desc) (held)) ) ”
).

Definition _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= INT_MAX)) (PreH2 : (saved <= INT_MAX)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (wait_time >= INT_MIN)) (PreH6 : (saved >= INT_MIN)) (PreH7 : (msec >= INT_MIN)) (PreH8 : (id >= INT_MIN)) (PreH9 : (0 <= id)) (PreH10 : (id <= 65535)) (PreH11 : (KWAIT_FOREVER <= msec)) (PreH12 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH13 : (wait_time <> 0)) (PreH14 : (KWAIT_FOREVER <= wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH18 : (sem = (original.(semaphore_addr) ))) (PreH19 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH20 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH21 : ((original.(semaphore_id) ) = id)) (PreH22 : ((original.(semaphore_value) ) = 0)) (PreH23 : (task <> 0)) (PreH24 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH25 : (ktask_not_os_service task held )) (PreH26 : (Crtos_RTrans before held )) (PreH27 : (current_task_running held )) (PreH28 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH29 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH30 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
|--
  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head (sem))) ”
.

Definition _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= INT_MAX)) (PreH2 : (saved <= INT_MAX)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (wait_time >= INT_MIN)) (PreH6 : (saved >= INT_MIN)) (PreH7 : (msec >= INT_MIN)) (PreH8 : (id >= INT_MIN)) (PreH9 : (0 <= id)) (PreH10 : (id <= 65535)) (PreH11 : (KWAIT_FOREVER <= msec)) (PreH12 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH13 : (wait_time <> 0)) (PreH14 : (KWAIT_FOREVER <= wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH18 : (sem = (original.(semaphore_addr) ))) (PreH19 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH20 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH21 : ((original.(semaphore_id) ) = id)) (PreH22 : ((original.(semaphore_value) ) = 0)) (PreH23 : (task <> 0)) (PreH24 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH25 : (ktask_not_os_service task held )) (PreH26 : (Crtos_RTrans before held )) (PreH27 : (current_task_running held )) (PreH28 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH29 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH30 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
|--
  “ (task = (((semaphore_clear_status (task) (desc) (held)).(os_assign) ).(assignRunningTask) )) ”
.

Definition _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (saved: Z) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time <= INT_MAX)) (PreH2 : (saved <= INT_MAX)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (wait_time >= INT_MIN)) (PreH6 : (saved >= INT_MIN)) (PreH7 : (msec >= INT_MIN)) (PreH8 : (id >= INT_MIN)) (PreH9 : (0 <= id)) (PreH10 : (id <= 65535)) (PreH11 : (KWAIT_FOREVER <= msec)) (PreH12 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH13 : (wait_time <> 0)) (PreH14 : (KWAIT_FOREVER <= wait_time)) (PreH15 : (wait_time < KTICK_HALF_RANGE)) (PreH16 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH17 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH18 : (sem = (original.(semaphore_addr) ))) (PreH19 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH20 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH21 : ((original.(semaphore_id) ) = id)) (PreH22 : ((original.(semaphore_value) ) = 0)) (PreH23 : (task <> 0)) (PreH24 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH25 : (ktask_not_os_service task held )) (PreH26 : (Crtos_RTrans before held )) (PreH27 : (current_task_running held )) (PreH28 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH29 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH30 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
|--
  “ (current_task_running (semaphore_clear_status (task) (desc) (held)) ) ”
.

Definition _SemaphoreObtain_partial_solve_wit_19_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : (KWAIT_FOREVER <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (task <> 0)) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING)) (PreH17 : (ktask_not_os_service task held )) (PreH18 : (Crtos_RTrans before held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )) (PreH21 : (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH22 : (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) )),
  (InsideCritical sg held )
  **  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
|--
  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head (sem))) ”
  &&  “ (1 = 1) ”
  &&  “ (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  “ (task = (((semaphore_clear_status (task) (desc) (held)).(os_assign) ).(assignRunningTask) )) ”
  &&  “ (current_task_running (semaphore_clear_status (task) (desc) (held)) ) ”
  &&  “ (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (task <> 0) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_RUNNING) ”
  &&  “ (ktask_not_os_service task held ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  “ (semaphore_pending_nodes sem (semaphore_clear_status (task) (desc) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  “ (linklist_suspend_admissible task 1 (semaphore_clear_status (task) (desc) (held)) ) ”
  &&  (os_inv sg (semaphore_clear_status (task) (desc) (held)) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_19 := _SemaphoreObtain_partial_solve_wit_19_pure -> _SemaphoreObtain_partial_solve_wit_19_aux.

Definition _SemaphoreObtain_partial_solve_wit_20 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time > 0)) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : ((sd.(tdDelay) ) = 0)) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  “ (wait_time > 0) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (os_inv sg suspended )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_21 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time > 0)) (PreH2 : (0 <= id)) (PreH3 : (id <= 65535)) (PreH4 : (KWAIT_FOREVER <= msec)) (PreH5 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : (KWAIT_FOREVER <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH10 : (task <> 0)) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (sem = (original.(semaphore_addr) ))) (PreH13 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH14 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH15 : ((original.(semaphore_id) ) = id)) (PreH16 : ((original.(semaphore_value) ) = 0)) (PreH17 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH18 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH19 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH20 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  “ (wait_time > 0) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ (KWAIT_FOREVER <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (os_inv sg suspended )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_22 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (0 < wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH8 : (task <> 0)) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH16 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH17 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH18 : ((sd.(tdDelay) ) = 0)) (PreH19 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH20 : (os_global_context sg )) (PreH21 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (os_global_context sg ) ”
  &&  “ (((sd.(tdDelay) ) <> 0) -> (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
.

Definition _SemaphoreObtain_partial_solve_wit_23 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (0 < wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH8 : (task <> 0)) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH16 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH17 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH18 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH19 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH20 : (os_global_context sg )) (PreH21 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH22 : (Crtos_RTrans before held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg held )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (os_global_context sg ) ”
  &&  “ (((sd.(tdDelay) ) <> 0) -> (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step task sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
.

Definition _SemaphoreObtain_partial_solve_wit_24 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (KWAIT_FOREVER <= msec)) (PreH4 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH5 : (0 < wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH8 : (task <> 0)) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (sem = (original.(semaphore_addr) ))) (PreH11 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : ((original.(semaphore_value) ) = 0)) (PreH15 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH16 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH17 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH18 : (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended )) (PreH19 : (Crtos_RTrans before held )) (PreH20 : (current_task_running held )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  “ (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (((held.(os_assign) ).(assignRunningTask) ))) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((( &( "task" ) )) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (os_inv sg suspended )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_25 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) ))) (PreH2 : (0 <= rollback_id)) (PreH3 : (rollback_id < 65536)) (PreH4 : (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) )) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (0 < wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH12 : (task <> 0)) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (sem = (original.(semaphore_addr) ))) (PreH15 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH16 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH17 : ((original.(semaphore_id) ) = id)) (PreH18 : ((original.(semaphore_value) ) = 0)) (PreH19 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH20 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH21 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH22 : (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended )) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  ((&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (suspended)) )
  **  (InsideCritical sg held )
|--
  “ (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  ((&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((((held.(os_assign) ).(assignRunningTask) ))  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (suspended)) )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_26 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (((held.(os_assign) ).(assignRunningTask) ) = ((held.(os_assign) ).(assignRunningTask) ))) (PreH2 : (0 <= rollback_id)) (PreH3 : (rollback_id < 65536)) (PreH4 : (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) )) (PreH5 : (0 <= id)) (PreH6 : (id <= 65535)) (PreH7 : (KWAIT_FOREVER <= msec)) (PreH8 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH9 : (0 < wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH12 : (task <> 0)) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (sem = (original.(semaphore_addr) ))) (PreH15 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH16 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH17 : ((original.(semaphore_id) ) = id)) (PreH18 : ((original.(semaphore_value) ) = 0)) (PreH19 : (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended )) (PreH20 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH21 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH22 : (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended )) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X )),
  (os_inv sg suspended )
  **  (InsideCritical sg held )
|--
  “ (rollback_id < 65536) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg suspended rollback_id ((held.(os_assign) ).(assignRunningTask) ) ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (KWAIT_FOREVER <= msec) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (0 < wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (held.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  “ (linklist_suspend_prio sem task (semaphore_clear_status (task) (desc) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step task sd wait_time 0 suspended (-NOMEMORY) suspended ) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_obtain (sg) (id) (msec)) X ) ”
  &&  (os_inv sg suspended )
  **  (InsideCritical sg held )
.

Definition _SemaphoreObtain_partial_solve_wit_27 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (after_wakeup: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH6 : (Crtos_GTrans held after_wakeup )),
  (InsideCritical sg held )
  **  (os_inv sg after_wakeup )
|--
  “ (Crtos_GTrans held after_wakeup ) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_wakeup)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans held after_wakeup ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after_wakeup )
.

Definition _SemaphoreObtain_partial_solve_wit_28 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (task <> 0)) (PreH4 : (sem = (original.(semaphore_addr) ))) (PreH5 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y )) (PreH7 : forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )))) (PreH8 : (Crtos_GTrans held prepared )),
  (InsideCritical sg held )
  **  (os_inv sg prepared )
|--
  “ (Crtos_GTrans held prepared ) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
.

Definition _SemaphoreObtain_partial_solve_wit_29 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (Y: (unit -> ((VarGlobalState -> Prop) -> Prop))) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (task <> 0)) (PreH4 : (sem = (original.(semaphore_addr) ))) (PreH5 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y )) (PreH7 : forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )))) (PreH8 : (Crtos_GTrans held prepared )),
  (OutsideCritical sg prepared )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (task <> 0) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign Y ) ”
  &&  “ forall (st : VarGlobalState), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) Y ) -> ((semaphore_status_entry sg task (Crtos_RTrans (st)) ) /\ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ))) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (OutsideCritical sg prepared )
.

Definition _SemaphoreObtain_partial_solve_wit_30 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )),
  (OutsideCritical sg scheduled )
|--
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ) ”
  &&  (OutsideCritical sg scheduled )
.

Definition _SemaphoreObtain_partial_solve_wit_31 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : (Crtos_RTrans scheduled observed )) (PreH6 : (current_task_running observed )) (PreH7 : (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X )) (PreH9 : (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc)))),
  (InsideCritical sg observed )
  **  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (Crtos_RTrans scheduled observed ) ”
  &&  “ (current_task_running observed ) ”
  &&  “ (semaphore_status_entry sg task (Crtos_RTrans (scheduled)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) ((@task_atomic_cmd Z) ((semaphore_read_status (task)))) X ) ”
  &&  “ (((observed.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (status_desc))) ”
  &&  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
  **  (InsideCritical sg observed )
  **  (wand (store_int (&((task)  # "TaskDescriptor" ->ₛ "exstatus")) ((status_desc.(tdExstatus) ))) (os_inv (sg) (observed)) )
.

Definition _SemaphoreObtain_partial_solve_wit_32 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (wait_time: Z) (task: Z) (sem: Z) (idnode: Z) (result: Z)  (PreH1 : (wait_time = (semaphore_wait_ticks (msec)))) (PreH2 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : (result = (status_desc.(tdExstatus) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (result)) X )) (PreH7 : (Crtos_GTrans observed observed )),
  (InsideCritical sg observed )
  **  (os_inv sg observed )
|--
  “ (Crtos_GTrans observed observed ) ”
  &&  “ (wait_time = (semaphore_wait_ticks (msec))) ”
  &&  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (result = (status_desc.(tdExstatus) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (result)) X ) ”
  &&  “ (Crtos_GTrans observed observed ) ”
  &&  (InsideCritical sg observed )
  **  (os_inv sg observed )
.

Definition _SemaphoreObtain_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (msec: Z) ,
  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ ((INT_MIN) <= msec) ”
  &&  “ (msec <= INT_MAX) ”
  &&  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (msec >= INT_MIN)),
  ((( &( "msec" ) )) # Int  |-> msec)
|--
  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
).

Definition _SemaphoreObtain_which_implies_wit_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (msec >= INT_MIN)),
  ((( &( "msec" ) )) # Int  |-> msec)
|--
  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
.

Definition _SemaphoreObtain_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (msec: Z) ,
  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
|--
  ((( &( "msec" ) )) # Int  |-> msec)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (msec: Z) ,
  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
|--
  ((( &( "msec" ) )) # Int  |-> msec)
).

Definition _SemaphoreObtain_which_implies_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (msec: Z) ,
  (store_integer (Z.to_nat (4)) 4 ( &( "msec" ) ) msec )
|--
  ((( &( "msec" ) )) # Int  |-> msec)
.

Definition _SemaphoreObtain_which_implies_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) ,
  (os_inv sg held )
|--
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) ,
  (os_inv sg held )
|--
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
).

Definition _SemaphoreObtain_which_implies_wit_3_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) ,
  (os_inv sg held )
|--
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((held.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((held.(os_semaphores) )))) (( &( "k_sem_id_manager" ) ))) (os_inv (sg) (held)) )
.

Definition _SemaphoreObtain_which_implies_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (held.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  (os_inv sg held )
|--
  (“ (sem = (original.(semaphore_addr) )) ”
  &&  “ ((original.(semaphore_value) ) = 0) ”
  &&  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (wand (store_ushort (&((sem)  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) ))
  ||
  (“ (sem = (original.(semaphore_addr) )) ”
  &&  “ (0 < (original.(semaphore_value) )) ”
  &&  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
  **  (wand (store_ushort (&((sem)  # "Semaphore" ->ₛ "value")) (((original.(semaphore_value) ) - 1 ))) (os_inv (sg) ((replace_semaphores ((semaphore_set_value (sem) (((original.(semaphore_value) ) - 1 )) ((held.(os_semaphores) )))) (held)))) ))
.

Definition _SemaphoreObtain_which_implies_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (sem: Z) ,
  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
|--
  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> (original.(semaphore_value) ))
.

Definition _SemaphoreObtain_which_implies_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (sem: Z) (sem_value: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (sem_value = 0)),
  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> sem_value)
  **  (wand (store_ushort (&((sem)  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (sem: Z) (sem_value: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (sem_value = 0)),
  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> sem_value)
  **  (wand (store_ushort (&((sem)  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
).

Definition _SemaphoreObtain_which_implies_wit_6_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (sem: Z) (sem_value: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (sem_value = 0)),
  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> sem_value)
  **  (wand (store_ushort (&((sem)  # "Semaphore" ->ₛ "value")) (0)) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
.

Definition _SemaphoreObtain_which_implies_wit_7 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) ,
  (os_inv sg held )
|--
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((held.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) ,
  (os_inv sg held )
|--
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((held.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (held)) )
).

Definition _SemaphoreObtain_which_implies_wit_7_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) ,
  (os_inv sg held )
|--
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((held.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((held.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (held)) )
.

Definition _SemaphoreObtain_which_implies_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> task)
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (task)) (os_inv (sg) (held)) )
|--
  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> task)
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (task)) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
).

Definition _SemaphoreObtain_which_implies_wit_8_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> task)
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (task)) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
.

Definition _SemaphoreObtain_which_implies_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (task: Z) ,
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
|--
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
.

Definition _SemaphoreObtain_which_implies_wit_10 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) ,
  (os_inv sg suspended )
|--
  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  (os_inv sg suspended )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) ,
  TT && emp 
|--
  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  emp
).

Definition _SemaphoreObtain_which_implies_wit_10_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) ,
  (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )
.

Definition _SemaphoreObtain_which_implies_wit_11 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH2 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))),
  (os_inv sg suspended )
|--
  EX (rollback_id: Z) ,
  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg suspended rollback_id task ) ”
  &&  ((&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (suspended)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))) (PreH2 : (((suspended.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (sd)))),
  (os_inv sg suspended )
|--
  EX (rollback_id: Z) ,
  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg suspended rollback_id task ) ”
  &&  ((&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (suspended)) )
).

Definition _SemaphoreObtain_which_implies_wit_12 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))),
  ((&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (suspended)) )
|--
  “ (task = ((held.(os_assign) ).(assignRunningTask) )) ”
  &&  (os_inv sg suspended )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))),
  ((&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (suspended)) )
|--
  (os_inv sg suspended )
).

Definition _SemaphoreObtain_which_implies_wit_12_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (rollback_id: Z) (task: Z)  (PreH1 : (task = ((held.(os_assign) ).(assignRunningTask) ))),
  ((&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((task)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (suspended)) )
|--
  (os_inv sg suspended )
.

Definition _SemaphoreObtain_which_implies_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (original: SemaphoreAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (status_desc: TaskDescriptorAbs) (task: Z) ,
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
|--
  ((&((task)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (status_desc.(tdExstatus) ))
.

Module Type VC_Correct.


Axiom proof_of__SemaphoreObtain_safety_wit_1 : _SemaphoreObtain_safety_wit_1.
Axiom proof_of__SemaphoreObtain_safety_wit_2 : _SemaphoreObtain_safety_wit_2.
Axiom proof_of__SemaphoreObtain_safety_wit_3 : _SemaphoreObtain_safety_wit_3.
Axiom proof_of__SemaphoreObtain_safety_wit_4 : _SemaphoreObtain_safety_wit_4.
Axiom proof_of__SemaphoreObtain_safety_wit_5 : _SemaphoreObtain_safety_wit_5.
Axiom proof_of__SemaphoreObtain_safety_wit_6 : _SemaphoreObtain_safety_wit_6.
Axiom proof_of__SemaphoreObtain_safety_wit_7 : _SemaphoreObtain_safety_wit_7.
Axiom proof_of__SemaphoreObtain_safety_wit_8 : _SemaphoreObtain_safety_wit_8.
Axiom proof_of__SemaphoreObtain_safety_wit_9 : _SemaphoreObtain_safety_wit_9.
Axiom proof_of__SemaphoreObtain_safety_wit_10 : _SemaphoreObtain_safety_wit_10.
Axiom proof_of__SemaphoreObtain_safety_wit_11 : _SemaphoreObtain_safety_wit_11.
Axiom proof_of__SemaphoreObtain_safety_wit_12 : _SemaphoreObtain_safety_wit_12.
Axiom proof_of__SemaphoreObtain_safety_wit_13 : _SemaphoreObtain_safety_wit_13.
Axiom proof_of__SemaphoreObtain_safety_wit_14 : _SemaphoreObtain_safety_wit_14.
Axiom proof_of__SemaphoreObtain_safety_wit_15 : _SemaphoreObtain_safety_wit_15.
Axiom proof_of__SemaphoreObtain_safety_wit_16 : _SemaphoreObtain_safety_wit_16.
Axiom proof_of__SemaphoreObtain_safety_wit_17 : _SemaphoreObtain_safety_wit_17.
Axiom proof_of__SemaphoreObtain_safety_wit_18 : _SemaphoreObtain_safety_wit_18.
Axiom proof_of__SemaphoreObtain_safety_wit_19 : _SemaphoreObtain_safety_wit_19.
Axiom proof_of__SemaphoreObtain_safety_wit_20 : _SemaphoreObtain_safety_wit_20.
Axiom proof_of__SemaphoreObtain_safety_wit_21 : _SemaphoreObtain_safety_wit_21.
Axiom proof_of__SemaphoreObtain_safety_wit_22 : _SemaphoreObtain_safety_wit_22.
Axiom proof_of__SemaphoreObtain_safety_wit_23 : _SemaphoreObtain_safety_wit_23.
Axiom proof_of__SemaphoreObtain_safety_wit_24 : _SemaphoreObtain_safety_wit_24.
Axiom proof_of__SemaphoreObtain_safety_wit_25 : _SemaphoreObtain_safety_wit_25.
Axiom proof_of__SemaphoreObtain_safety_wit_26 : _SemaphoreObtain_safety_wit_26.
Axiom proof_of__SemaphoreObtain_safety_wit_27 : _SemaphoreObtain_safety_wit_27.
Axiom proof_of__SemaphoreObtain_safety_wit_28 : _SemaphoreObtain_safety_wit_28.
Axiom proof_of__SemaphoreObtain_safety_wit_29 : _SemaphoreObtain_safety_wit_29.
Axiom proof_of__SemaphoreObtain_safety_wit_30 : _SemaphoreObtain_safety_wit_30.
Axiom proof_of__SemaphoreObtain_safety_wit_31 : _SemaphoreObtain_safety_wit_31.
Axiom proof_of__SemaphoreObtain_safety_wit_32 : _SemaphoreObtain_safety_wit_32.
Axiom proof_of__SemaphoreObtain_safety_wit_33 : _SemaphoreObtain_safety_wit_33.
Axiom proof_of__SemaphoreObtain_safety_wit_34 : _SemaphoreObtain_safety_wit_34.
Axiom proof_of__SemaphoreObtain_safety_wit_35 : _SemaphoreObtain_safety_wit_35.
Axiom proof_of__SemaphoreObtain_safety_wit_36 : _SemaphoreObtain_safety_wit_36.
Axiom proof_of__SemaphoreObtain_safety_wit_37 : _SemaphoreObtain_safety_wit_37.
Axiom proof_of__SemaphoreObtain_safety_wit_38 : _SemaphoreObtain_safety_wit_38.
Axiom proof_of__SemaphoreObtain_safety_wit_39 : _SemaphoreObtain_safety_wit_39.
Axiom proof_of__SemaphoreObtain_safety_wit_40 : _SemaphoreObtain_safety_wit_40.
Axiom proof_of__SemaphoreObtain_safety_wit_41 : _SemaphoreObtain_safety_wit_41.
Axiom proof_of__SemaphoreObtain_safety_wit_42 : _SemaphoreObtain_safety_wit_42.
Axiom proof_of__SemaphoreObtain_safety_wit_43 : _SemaphoreObtain_safety_wit_43.
Axiom proof_of__SemaphoreObtain_safety_wit_44 : _SemaphoreObtain_safety_wit_44.
Axiom proof_of__SemaphoreObtain_safety_wit_45 : _SemaphoreObtain_safety_wit_45.
Axiom proof_of__SemaphoreObtain_safety_wit_46 : _SemaphoreObtain_safety_wit_46.
Axiom proof_of__SemaphoreObtain_safety_wit_47 : _SemaphoreObtain_safety_wit_47.
Axiom proof_of__SemaphoreObtain_safety_wit_48 : _SemaphoreObtain_safety_wit_48.
Axiom proof_of__SemaphoreObtain_safety_wit_49 : _SemaphoreObtain_safety_wit_49.
Axiom proof_of__SemaphoreObtain_safety_wit_50 : _SemaphoreObtain_safety_wit_50.
Axiom proof_of__SemaphoreObtain_entail_wit_1_1 : _SemaphoreObtain_entail_wit_1_1.
Axiom proof_of__SemaphoreObtain_entail_wit_1_2 : _SemaphoreObtain_entail_wit_1_2.
Axiom proof_of__SemaphoreObtain_entail_wit_1_3 : _SemaphoreObtain_entail_wit_1_3.
Axiom proof_of__SemaphoreObtain_entail_wit_2 : _SemaphoreObtain_entail_wit_2.
Axiom proof_of__SemaphoreObtain_entail_wit_3_1 : _SemaphoreObtain_entail_wit_3_1.
Axiom proof_of__SemaphoreObtain_entail_wit_3_2 : _SemaphoreObtain_entail_wit_3_2.
Axiom proof_of__SemaphoreObtain_entail_wit_4_1 : _SemaphoreObtain_entail_wit_4_1.
Axiom proof_of__SemaphoreObtain_entail_wit_4_2 : _SemaphoreObtain_entail_wit_4_2.
Axiom proof_of__SemaphoreObtain_entail_wit_4_3 : _SemaphoreObtain_entail_wit_4_3.
Axiom proof_of__SemaphoreObtain_entail_wit_5 : _SemaphoreObtain_entail_wit_5.
Axiom proof_of__SemaphoreObtain_entail_wit_6 : _SemaphoreObtain_entail_wit_6.
Axiom proof_of__SemaphoreObtain_entail_wit_7 : _SemaphoreObtain_entail_wit_7.
Axiom proof_of__SemaphoreObtain_entail_wit_8 : _SemaphoreObtain_entail_wit_8.
Axiom proof_of__SemaphoreObtain_entail_wit_9 : _SemaphoreObtain_entail_wit_9.
Axiom proof_of__SemaphoreObtain_entail_wit_10 : _SemaphoreObtain_entail_wit_10.
Axiom proof_of__SemaphoreObtain_entail_wit_11_1 : _SemaphoreObtain_entail_wit_11_1.
Axiom proof_of__SemaphoreObtain_entail_wit_11_2 : _SemaphoreObtain_entail_wit_11_2.
Axiom proof_of__SemaphoreObtain_entail_wit_12_1 : _SemaphoreObtain_entail_wit_12_1.
Axiom proof_of__SemaphoreObtain_entail_wit_12_2 : _SemaphoreObtain_entail_wit_12_2.
Axiom proof_of__SemaphoreObtain_entail_wit_13_1 : _SemaphoreObtain_entail_wit_13_1.
Axiom proof_of__SemaphoreObtain_entail_wit_13_2 : _SemaphoreObtain_entail_wit_13_2.
Axiom proof_of__SemaphoreObtain_entail_wit_14_1 : _SemaphoreObtain_entail_wit_14_1.
Axiom proof_of__SemaphoreObtain_entail_wit_14_2 : _SemaphoreObtain_entail_wit_14_2.
Axiom proof_of__SemaphoreObtain_entail_wit_14_3 : _SemaphoreObtain_entail_wit_14_3.
Axiom proof_of__SemaphoreObtain_entail_wit_14_4 : _SemaphoreObtain_entail_wit_14_4.
Axiom proof_of__SemaphoreObtain_entail_wit_15 : _SemaphoreObtain_entail_wit_15.
Axiom proof_of__SemaphoreObtain_entail_wit_16 : _SemaphoreObtain_entail_wit_16.
Axiom proof_of__SemaphoreObtain_entail_wit_17 : _SemaphoreObtain_entail_wit_17.
Axiom proof_of__SemaphoreObtain_return_wit_1 : _SemaphoreObtain_return_wit_1.
Axiom proof_of__SemaphoreObtain_return_wit_2 : _SemaphoreObtain_return_wit_2.
Axiom proof_of__SemaphoreObtain_return_wit_3 : _SemaphoreObtain_return_wit_3.
Axiom proof_of__SemaphoreObtain_return_wit_4 : _SemaphoreObtain_return_wit_4.
Axiom proof_of__SemaphoreObtain_return_wit_5 : _SemaphoreObtain_return_wit_5.
Axiom proof_of__SemaphoreObtain_return_wit_6 : _SemaphoreObtain_return_wit_6.
Axiom proof_of__SemaphoreObtain_return_wit_7 : _SemaphoreObtain_return_wit_7.
Axiom proof_of__SemaphoreObtain_return_wit_8 : _SemaphoreObtain_return_wit_8.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_1 : _SemaphoreObtain_partial_solve_wit_1.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_2 : _SemaphoreObtain_partial_solve_wit_2.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_3 : _SemaphoreObtain_partial_solve_wit_3.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_4 : _SemaphoreObtain_partial_solve_wit_4.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_5 : _SemaphoreObtain_partial_solve_wit_5.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_6 : _SemaphoreObtain_partial_solve_wit_6.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_7 : _SemaphoreObtain_partial_solve_wit_7.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_8 : _SemaphoreObtain_partial_solve_wit_8.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_9 : _SemaphoreObtain_partial_solve_wit_9.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_10 : _SemaphoreObtain_partial_solve_wit_10.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_11 : _SemaphoreObtain_partial_solve_wit_11.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_12 : _SemaphoreObtain_partial_solve_wit_12.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_13 : _SemaphoreObtain_partial_solve_wit_13.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_14 : _SemaphoreObtain_partial_solve_wit_14.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_15 : _SemaphoreObtain_partial_solve_wit_15.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_16 : _SemaphoreObtain_partial_solve_wit_16.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_17 : _SemaphoreObtain_partial_solve_wit_17.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_18 : _SemaphoreObtain_partial_solve_wit_18.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_19_pure : _SemaphoreObtain_partial_solve_wit_19_pure.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_19 : _SemaphoreObtain_partial_solve_wit_19.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_20 : _SemaphoreObtain_partial_solve_wit_20.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_21 : _SemaphoreObtain_partial_solve_wit_21.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_22 : _SemaphoreObtain_partial_solve_wit_22.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_23 : _SemaphoreObtain_partial_solve_wit_23.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_24 : _SemaphoreObtain_partial_solve_wit_24.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_25 : _SemaphoreObtain_partial_solve_wit_25.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_26 : _SemaphoreObtain_partial_solve_wit_26.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_27 : _SemaphoreObtain_partial_solve_wit_27.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_28 : _SemaphoreObtain_partial_solve_wit_28.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_29 : _SemaphoreObtain_partial_solve_wit_29.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_30 : _SemaphoreObtain_partial_solve_wit_30.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_31 : _SemaphoreObtain_partial_solve_wit_31.
Axiom proof_of__SemaphoreObtain_partial_solve_wit_32 : _SemaphoreObtain_partial_solve_wit_32.
Axiom proof_of__SemaphoreObtain_which_implies_wit_1 : _SemaphoreObtain_which_implies_wit_1.
Axiom proof_of__SemaphoreObtain_which_implies_wit_2 : _SemaphoreObtain_which_implies_wit_2.
Axiom proof_of__SemaphoreObtain_which_implies_wit_3 : _SemaphoreObtain_which_implies_wit_3.
Axiom proof_of__SemaphoreObtain_which_implies_wit_4 : _SemaphoreObtain_which_implies_wit_4.
Axiom proof_of__SemaphoreObtain_which_implies_wit_5 : _SemaphoreObtain_which_implies_wit_5.
Axiom proof_of__SemaphoreObtain_which_implies_wit_6 : _SemaphoreObtain_which_implies_wit_6.
Axiom proof_of__SemaphoreObtain_which_implies_wit_7 : _SemaphoreObtain_which_implies_wit_7.
Axiom proof_of__SemaphoreObtain_which_implies_wit_8 : _SemaphoreObtain_which_implies_wit_8.
Axiom proof_of__SemaphoreObtain_which_implies_wit_9 : _SemaphoreObtain_which_implies_wit_9.
Axiom proof_of__SemaphoreObtain_which_implies_wit_10 : _SemaphoreObtain_which_implies_wit_10.
Axiom proof_of__SemaphoreObtain_which_implies_wit_11 : _SemaphoreObtain_which_implies_wit_11.
Axiom proof_of__SemaphoreObtain_which_implies_wit_12 : _SemaphoreObtain_which_implies_wit_12.
Axiom proof_of__SemaphoreObtain_which_implies_wit_13 : _SemaphoreObtain_which_implies_wit_13.

End VC_Correct.
