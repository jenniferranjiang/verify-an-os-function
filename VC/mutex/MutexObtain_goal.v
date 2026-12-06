From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
Require Import CRTOS_Verify.VC.mutex.MutexObtain_lib.
Local Open Scope sac.

(*----- Function _MutexObtain -----*)

Definition _MutexObtain_safety_wit_1_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_2_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_3_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "wait_time" ) )) # Int  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_4_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "wait_time" ) )) # Int  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_5_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_6_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_7_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "observed_status" ) )) # Int  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_8_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "observed_status" ) )) # Int  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_9_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |->_)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_10_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "returned_status" ) )) # Int  |->_)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_11_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (KOK = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (0 <= INT_MAX)) (PreH5 : (msec >= INT_MIN)) (PreH6 : (0 >= INT_MIN)) (PreH7 : (mutex <> NULL_PTR)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_12_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (KOK = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (0 <= INT_MAX)) (PreH5 : (msec >= INT_MIN)) (PreH6 : (0 >= INT_MIN)) (PreH7 : (mutex = NULL_PTR)),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_13_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex = 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _MutexObtain_safety_wit_14_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex = NULL_PTR)),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ False ”
.

Definition _MutexObtain_safety_wit_15_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex = NULL_PTR)),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (10 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_16_null :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex = NULL_PTR)),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (10 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 10) ”
.

Definition _MutexObtain_safety_wit_17_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (lock = 0)) (PreH3 : (wait_time = 0)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (OutsideCritical sg seen )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_18_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (msec = 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (lock = 0)) (PreH4 : (wait_time = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (OutsideCritical sg seen )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_19_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (msec <> 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (lock = 0)) (PreH4 : (wait_time = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (OutsideCritical sg seen )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_20_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (msec <> 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (lock = 0)) (PreH4 : (wait_time = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (OutsideCritical sg seen )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexObtain_safety_wit_21_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((-1) = msec)) (PreH2 : (msec <> 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (wait_time = 0)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (OutsideCritical sg seen )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_22_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((-1) = msec)) (PreH2 : (msec <> 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (wait_time = 0)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (OutsideCritical sg seen )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexObtain_safety_wit_23_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (mutex = (original.(mutex_addr) ))) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_24_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) = cached)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (255 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 255) ”
.

Definition _MutexObtain_safety_wit_25_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_recursive_count) ) = 255)) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_26_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_recursive_count) ) = 255)) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexObtain_safety_wit_27_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_28_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexObtain_safety_wit_29_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) <> cached)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_30_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_31_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (wait_time = 0)) (PreH3 : ((original.(mutex_value) ) <= 0)) (PreH4 : ((original.(mutex_holder) ) <> cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (2 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_32_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (wait_time = 0)) (PreH3 : ((original.(mutex_value) ) <= 0)) (PreH4 : ((original.(mutex_holder) ) <> cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (2 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 2) ”
.

Definition _MutexObtain_safety_wit_33_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
|--
  “ (2 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_34_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
|--
  “ (2 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 2) ”
.

Definition _MutexObtain_safety_wit_35_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_holder) ) <> cached)) (PreH10 : ((original.(mutex_value) ) = 0)) (PreH11 : (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) ))) (PreH12 : (current_task_running (mutex_task_status (cached) (KOK) (held)) )) (PreH13 : (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex)))) (PreH14 : (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) )) (PreH15 : (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) )) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexObtain_safety_wit_36_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_holder) ) <> cached)) (PreH10 : ((original.(mutex_value) ) = 0)) (PreH11 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH12 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH13 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH14 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_37_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_holder) ) <> cached)) (PreH10 : ((original.(mutex_value) ) = 0)) (PreH11 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH12 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH13 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH14 : ((sd.(tdDelay) ) = 0)) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_38_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (0 < wait_time)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "delay_err" ) )) # Int  |-> rc)
  **  (InsideCritical sg held )
  **  (os_inv sg delayed )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_39_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (observed_key: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = (od.(tdExstatus) ))) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH5 : (Crtos_GTrans observed observed )),
  (OutsideCritical sg observed )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> observed_key)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_40_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (recheck_key: Z) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_holder) ) <> cached)) (PreH2 : (mutex = (rm.(mutex_addr) ))) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (returned_status = 0)) (PreH5 : (Crtos_RTrans observed rechecked )) (PreH6 : (current_task_running rechecked )) (PreH7 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH8 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (recheck_desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> (rm.(mutex_addr) ))
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> recheck_key)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> KOK)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (InsideCritical sg rechecked )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_41_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (recheck_key: Z) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_holder) ) <> cached)) (PreH2 : (mutex = (rm.(mutex_addr) ))) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (returned_status = 0)) (PreH5 : (Crtos_RTrans observed rechecked )) (PreH6 : (current_task_running rechecked )) (PreH7 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH8 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (recheck_desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> (rm.(mutex_addr) ))
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> recheck_key)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> KOK)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  (InsideCritical sg rechecked )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexObtain_safety_wit_42_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (recheck_key: Z) (wait_time: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (returned_status = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH4 : (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> recheck_key)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> KOK)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexObtain_safety_wit_43_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (recheck_key: Z) (wait_time: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (returned_status = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH4 : (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> recheck_key)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  ((( &( "observed_status" ) )) # Int  |-> KOK)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexObtain_safety_wit_44_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (final_lock: Z) (ticks: Z) (status: Z) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (OutsideCritical sg final )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "wait_time" ) )) # Int  |-> ticks)
  **  ((( &( "observed_status" ) )) # Int  |-> status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "lock" ) )) # Int  |-> final_lock)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_45_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (final_lock: Z) (ticks: Z) (status: Z) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (OutsideCritical sg final )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "wait_time" ) )) # Int  |-> ticks)
  **  ((( &( "observed_status" ) )) # Int  |-> status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "lock" ) )) # Int  |-> final_lock)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_safety_wit_46_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (final_lock: Z) (ticks: Z) (status: Z) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (OutsideCritical sg final )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "wait_time" ) )) # Int  |-> ticks)
  **  ((( &( "observed_status" ) )) # Int  |-> status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "lock" ) )) # Int  |-> final_lock)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexObtain_entail_wit_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X ) ”
  &&  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (0 <= INT_MAX)) (PreH3 : (msec >= INT_MIN)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_1_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (0 <= INT_MAX)) (PreH3 : (msec >= INT_MIN)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  (NULL_PTR = 0)
.

Definition _MutexObtain_entail_wit_2_null :=
(
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex = NULL_PTR) ”
  &&  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
) \/
(
forall (mutex: Z) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (0 <= INT_MAX)) (PreH3 : (msec >= INT_MIN)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_2_null_split_goal_1 :=
forall (mutex: Z) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (0 <= INT_MAX)) (PreH3 : (msec >= INT_MIN)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  (NULL_PTR = 0)
.

Definition _MutexObtain_entail_wit_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (msec <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (KOK = 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X ) ”
  &&  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (msec <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  TT && emp 
|--
  “ (KOK = 0) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_3_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (msec <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  (KOK = 0)
.

Definition _MutexObtain_entail_wit_4_null :=
(
forall (mutex: Z) (msec: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (msec <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex = NULL_PTR)),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (KOK = 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex = NULL_PTR) ”
  &&  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
) \/
(
forall (mutex: Z) (msec: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (msec <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ (KOK = 0) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_4_null_split_goal_1 :=
forall (mutex: Z) (msec: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (msec <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex = NULL_PTR)),
  (KOK = 0)
.

Definition _MutexObtain_entail_wit_5_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) (mutex_obtain_get_post (sg) (mutex) (msec) (X)) )) (PreH2 : (mutex <> 0)) (PreH3 : (KOK = 0)) (PreH4 : (NULL_PTR = 0)) (PreH5 : (msec <= INT_MAX)) (PreH6 : (0 <= INT_MAX)) (PreH7 : (msec >= INT_MIN)) (PreH8 : (0 >= INT_MIN)) (PreH9 : (mutex <> NULL_PTR)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  (OutsideCritical sg after )
|--
  EX (seen: VarGlobalState) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (retval)) X ) ”
  &&  (OutsideCritical sg seen )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) (mutex_obtain_get_post (sg) (mutex) (msec) (X)) )) (PreH2 : (mutex <> 0)) (PreH3 : (KOK = 0)) (PreH4 : (NULL_PTR = 0)) (PreH5 : (msec <= INT_MAX)) (PreH6 : (0 <= INT_MAX)) (PreH7 : (msec >= INT_MIN)) (PreH8 : (0 >= INT_MIN)) (PreH9 : (mutex <> NULL_PTR)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  TT && emp 
|--
  EX (seen: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) (mutex_obtain_after_get (sg) (mutex) (msec) (retval)) X ) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_6_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (msec = 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (lock = 0)) (PreH4 : (wait_time = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (OutsideCritical sg seen )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (0 = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= 0) ”
  &&  “ (0 < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (OutsideCritical sg seen )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (msec = 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (lock = 0)) (PreH4 : (wait_time = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  “ (0 < KTICK_HALF_RANGE) ”
  &&  “ (0 = (mutex_wait_ticks (0))) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (msec = 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (lock = 0)) (PreH4 : (wait_time = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (0 < KTICK_HALF_RANGE)
.

Definition _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (msec = 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (lock = 0)) (PreH4 : (wait_time = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (0 = (mutex_wait_ticks (0)))
.

Definition _MutexObtain_entail_wit_6_2_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((-1) = msec)) (PreH2 : (msec <> 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (wait_time = 0)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (OutsideCritical sg seen )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((-1) = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= (-1)) ”
  &&  “ ((-1) < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (OutsideCritical sg seen )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((-1) = msec)) (PreH2 : (msec <> 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (wait_time = 0)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  “ ((-1) < KTICK_HALF_RANGE) ”
  &&  “ ((-1) = (mutex_wait_ticks ((-1)))) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((-1) = msec)) (PreH2 : (msec <> 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (wait_time = 0)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((-1) < KTICK_HALF_RANGE)
.

Definition _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((-1) = msec)) (PreH2 : (msec <> 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (wait_time = 0)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((-1) = (mutex_wait_ticks ((-1))))
.

Definition _MutexObtain_entail_wit_6_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms ((unsigned_last_nbits (msec) (32)))))) (PreH2 : ((-1) <> msec)) (PreH3 : (msec <> 0)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (lock = 0)) (PreH6 : (wait_time = 0)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (OutsideCritical sg seen )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((signed_last_nbits (retval) (32)) = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= (signed_last_nbits (retval) (32))) ”
  &&  “ ((signed_last_nbits (retval) (32)) < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (OutsideCritical sg seen )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms ((unsigned_last_nbits (msec) (32)))))) (PreH2 : ((-1) <> msec)) (PreH3 : (msec <> 0)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (lock = 0)) (PreH6 : (wait_time = 0)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  “ ((signed_last_nbits (retval) (32)) < KTICK_HALF_RANGE) ”
  &&  “ ((-1) <= (signed_last_nbits (retval) (32))) ”
  &&  “ ((signed_last_nbits (retval) (32)) = (mutex_wait_ticks (msec))) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms ((unsigned_last_nbits (msec) (32)))))) (PreH2 : ((-1) <> msec)) (PreH3 : (msec <> 0)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (lock = 0)) (PreH6 : (wait_time = 0)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((signed_last_nbits (retval) (32)) < KTICK_HALF_RANGE)
.

Definition _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms ((unsigned_last_nbits (msec) (32)))))) (PreH2 : ((-1) <> msec)) (PreH3 : (msec <> 0)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (lock = 0)) (PreH6 : (wait_time = 0)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((-1) <= (signed_last_nbits (retval) (32)))
.

Definition _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z) (retval: Z)  (PreH1 : (retval = (tick_from_time_ms ((unsigned_last_nbits (msec) (32)))))) (PreH2 : ((-1) <> msec)) (PreH3 : (msec <> 0)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (lock = 0)) (PreH6 : (wait_time = 0)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((signed_last_nbits (retval) (32)) = (mutex_wait_ticks (msec)))
.

Definition _MutexObtain_entail_wit_7_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans seen current )) (PreH2 : (current_task_running current )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (held: VarGlobalState)  (original: MutexAbs)  (desc: TaskDescriptorAbs) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans seen current )) (PreH2 : (current_task_running current )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  EX (held: VarGlobalState)  (original: MutexAbs)  (desc: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_8_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_recursive_count) ) = 255)) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((original.(mutex_recursive_count) ) = 255)) (PreH4 : ((original.(mutex_holder) ) = cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
).

Definition _MutexObtain_entail_wit_8_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((original.(mutex_recursive_count) ) = 255)) (PreH4 : ((original.(mutex_holder) ) = cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
.

Definition _MutexObtain_entail_wit_8_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((original.(mutex_recursive_count) ) = 255)) (PreH4 : ((original.(mutex_holder) ) = cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
.

Definition _MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((original.(mutex_recursive_count) ) = 255)) (PreH4 : ((original.(mutex_holder) ) = cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_entail_wit_9_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_recursive_count) ) <> 255)) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))) (os_inv (sg) ((mutex_obtain_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  EX (prior: VarGlobalState)  (final: VarGlobalState) ,
  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg prior )
  **  (os_inv sg final )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_recursive_count) ) <> 255)) (PreH2 : ((original.(mutex_holder) ) = cached)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))) (os_inv (sg) ((mutex_obtain_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  EX (prior: VarGlobalState)  (final: VarGlobalState) ,
  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  (InsideCritical sg prior )
  **  (os_inv sg final )
).

Definition _MutexObtain_entail_wit_10_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_value) ) <= 65535)) (PreH3 : ((original.(mutex_value) ) > 0)) (PreH4 : ((original.(mutex_holder) ) <> cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> ((original.(mutex_value) ) - 1 ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> cached)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) (((original.(mutex_value) ) - 1 )))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (cached))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))))) ((store_uchar (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))))) (os_inv (sg) ((mutex_obtain_write ((original.(mutex_addr) )) (((original.(mutex_value) ) - 1 )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) (cached) (((desc.(tdSchedMember) ).(tsmCurPrio) )) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  EX (prior: VarGlobalState)  (final: VarGlobalState) ,
  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg prior )
  **  (os_inv sg final )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_value) ) <= 65535)) (PreH2 : ((original.(mutex_value) ) > 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> ((original.(mutex_value) ) - 1 ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> cached)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) (((original.(mutex_value) ) - 1 )))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (cached))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))))) ((store_uchar (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))))) (os_inv (sg) ((mutex_obtain_write ((original.(mutex_addr) )) (((original.(mutex_value) ) - 1 )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) (cached) (((desc.(tdSchedMember) ).(tsmCurPrio) )) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  EX (prior: VarGlobalState)  (final: VarGlobalState) ,
  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  (InsideCritical sg prior )
  **  (os_inv sg final )
).

Definition _MutexObtain_entail_wit_11_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (wait_time = 0)) (PreH3 : ((original.(mutex_value) ) <= 0)) (PreH4 : ((original.(mutex_holder) ) <> cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-2))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-2) <= INT_MAX)) (PreH2 : ((-2) >= INT_MIN)) (PreH3 : (wait_time = 0)) (PreH4 : ((original.(mutex_value) ) <= 0)) (PreH5 : ((original.(mutex_holder) ) <> cached)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : (wait_time = (mutex_wait_ticks (msec)))) (PreH10 : ((-1) <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (mutex = (original.(mutex_addr) ))) (PreH13 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH14 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-2))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
).

Definition _MutexObtain_entail_wit_11_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-2) <= INT_MAX)) (PreH2 : ((-2) >= INT_MIN)) (PreH3 : (wait_time = 0)) (PreH4 : ((original.(mutex_value) ) <= 0)) (PreH5 : ((original.(mutex_holder) ) <> cached)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : (wait_time = (mutex_wait_ticks (msec)))) (PreH10 : ((-1) <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (mutex = (original.(mutex_addr) ))) (PreH13 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH14 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-2))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
.

Definition _MutexObtain_entail_wit_11_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-2) <= INT_MAX)) (PreH2 : ((-2) >= INT_MIN)) (PreH3 : (wait_time = 0)) (PreH4 : ((original.(mutex_value) ) <= 0)) (PreH5 : ((original.(mutex_holder) ) <> cached)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : (wait_time = (mutex_wait_ticks (msec)))) (PreH10 : ((-1) <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (mutex = (original.(mutex_addr) ))) (PreH13 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH14 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-2))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X ) ”
.

Definition _MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((-2) <= INT_MAX)) (PreH2 : ((-2) >= INT_MIN)) (PreH3 : (wait_time = 0)) (PreH4 : ((original.(mutex_value) ) <= 0)) (PreH5 : ((original.(mutex_holder) ) <> cached)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (observed_status = 0)) (PreH8 : (returned_status = 0)) (PreH9 : (wait_time = (mutex_wait_ticks (msec)))) (PreH10 : ((-1) <= wait_time)) (PreH11 : (wait_time < KTICK_HALF_RANGE)) (PreH12 : (mutex = (original.(mutex_addr) ))) (PreH13 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH14 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-2))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
  **  (InsideCritical sg held )
|--
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_entail_wit_12_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : ((original.(mutex_value) ) <= 0)) (PreH4 : ((original.(mutex_holder) ) <> cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) )) ”
  &&  “ (current_task_running (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) ) ”
  &&  “ (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  “ (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) ) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ (current_task_running (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) )) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_12_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_entail_wit_12_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) )
.

Definition _MutexObtain_entail_wit_12_nonnull_oc_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex)))
.

Definition _MutexObtain_entail_wit_12_nonnull_oc_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (current_task_running (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_entail_wit_12_nonnull_oc_split_goal_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) ))
.

Definition _MutexObtain_entail_wit_12_nonnull_oc_split_goal_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <> 0)) (PreH2 : ((original.(mutex_value) ) <= 0)) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((original.(mutex_value) ) = 0)
.

Definition _MutexObtain_entail_wit_13_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) after )) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) ))) (PreH14 : (current_task_running (mutex_task_status (cached) (KOK) (held)) )) (PreH15 : (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex)))) (PreH16 : (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) )) (PreH17 : (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) )) (PreH18 : (Crtos_RTrans seen held )) (PreH19 : (current_task_running held )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg after )
  **  (InsideCritical sg held )
|--
  (EX (suspended: VarGlobalState)  (sd: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended ))
  ||
  (EX (suspended: VarGlobalState)  (sd: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg suspended ))
.

Definition _MutexObtain_entail_wit_14_1_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time > 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  (EX (delay_frame: Assertion) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
  ||
  (EX (delay_frame: Assertion) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
.

Definition _MutexObtain_entail_wit_14_2_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time > 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : ((sd.(tdDelay) ) = 0)) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  (EX (delay_frame: Assertion) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
  ||
  (EX (delay_frame: Assertion) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame ))
.

Definition _MutexObtain_entail_wit_15_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (observed_status: Z) (returned_status: Z) (wait_time: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (ktask_set_delay_step cached sd wait_time delay_after suspended retval st_after )) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : ((sd.(tdDelay) ) = 0)) (PreH17 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH18 : (os_global_context sg )) (PreH19 : forall (delayed_2 : VarGlobalState), forall (dp_2 : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp_2 suspended rc delayed_2 ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp_2))) ((sepcon ((delay_inv (sg) (delayed_2))) ((sepcon ((tick_inv (sg) (delayed_2))) (delay_frame)))))) (os_inv (sg) (delayed_2)) ))) (PreH20 : (Crtos_RTrans seen held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (delayed: VarGlobalState)  (dp: Z) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended retval delayed ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg delayed )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (observed_status: Z) (returned_status: Z) (wait_time: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (ktask_set_delay_step cached sd wait_time delay_after suspended retval st_after )) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : ((sd.(tdDelay) ) = 0)) (PreH17 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH18 : (os_global_context sg )) (PreH19 : forall (delayed_2 : VarGlobalState), forall (dp_2 : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp_2 suspended rc delayed_2 ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp_2))) ((sepcon ((delay_inv (sg) (delayed_2))) ((sepcon ((tick_inv (sg) (delayed_2))) (delay_frame)))))) (os_inv (sg) (delayed_2)) ))) (PreH20 : (Crtos_RTrans seen held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (delayed: VarGlobalState)  (dp: Z) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended retval delayed ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg delayed )
).

Definition _MutexObtain_entail_wit_15_2_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (observed_status: Z) (returned_status: Z) (wait_time: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (ktask_set_delay_step cached sd wait_time delay_after suspended retval st_after )) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH17 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH18 : (os_global_context sg )) (PreH19 : forall (delayed_2 : VarGlobalState), forall (dp_2 : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp_2 suspended rc delayed_2 ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp_2))) ((sepcon ((delay_inv (sg) (delayed_2))) ((sepcon ((tick_inv (sg) (delayed_2))) (delay_frame)))))) (os_inv (sg) (delayed_2)) ))) (PreH20 : (Crtos_RTrans seen held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (delayed: VarGlobalState)  (dp: Z) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended retval delayed ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg delayed )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (observed_status: Z) (returned_status: Z) (wait_time: Z) (retval: Z) (st_after: VarGlobalState) (delay_after: Z)  (PreH1 : (ktask_set_delay_step cached sd wait_time delay_after suspended retval st_after )) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH17 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH18 : (os_global_context sg )) (PreH19 : forall (delayed_2 : VarGlobalState), forall (dp_2 : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp_2 suspended rc delayed_2 ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp_2))) ((sepcon ((delay_inv (sg) (delayed_2))) ((sepcon ((tick_inv (sg) (delayed_2))) (delay_frame)))))) (os_inv (sg) (delayed_2)) ))) (PreH20 : (Crtos_RTrans seen held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> delay_after)
  **  (delay_inv sg st_after )
  **  (tick_inv sg st_after )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  EX (delayed: VarGlobalState)  (dp: Z) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended retval delayed ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg delayed )
).

Definition _MutexObtain_entail_wit_16_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc <> 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg delayed )
|--
  EX (rollback_desc: TaskDescriptorAbs)  (rollback_id: Z) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (rc <> KOK) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) ”
  &&  “ (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc))) ”
  &&  “ (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg delayed rollback_id cached ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (delayed)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc <> 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg delayed )
|--
  EX (rollback_desc: TaskDescriptorAbs)  (rollback_id: Z) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (rc <> KOK) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) ”
  &&  “ (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc))) ”
  &&  “ (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg delayed rollback_id cached ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (delayed)) )
).

Definition _MutexObtain_entail_wit_17_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (rollback_id: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step cached rollback_desc delayed after )) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 < wait_time)) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_holder) ) <> cached)) (PreH13 : ((original.(mutex_value) ) = 0)) (PreH14 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH15 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH16 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (rc <> KOK)) (PreH18 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH19 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH20 : (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH21 : (0 <= rollback_id)) (PreH22 : (rollback_id < 65536)) (PreH23 : (get_task_with_idnode_success sg delayed rollback_id cached )) (PreH24 : (Crtos_RTrans seen held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg after )
  **  (InsideCritical sg held )
|--
  EX (woken: VarGlobalState)  (wd: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (rc <> KOK) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) ”
  &&  “ (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc))) ”
  &&  “ (ktask_wakeup_step cached rollback_desc delayed woken ) ”
  &&  “ (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg woken )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (rollback_id: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step cached rollback_desc delayed after )) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 < wait_time)) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_holder) ) <> cached)) (PreH13 : ((original.(mutex_value) ) = 0)) (PreH14 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH15 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH16 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (rc <> KOK)) (PreH18 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH19 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH20 : (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH21 : (0 <= rollback_id)) (PreH22 : (rollback_id < 65536)) (PreH23 : (get_task_with_idnode_success sg delayed rollback_id cached )) (PreH24 : (Crtos_RTrans seen held )) (PreH25 : (current_task_running held )) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  EX (woken: VarGlobalState)  (wd: TaskDescriptorAbs) ,
  “ (((after.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd))) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_18_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (0 < wait_time)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (rc <> KOK)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH18 : (ktask_wakeup_step cached rollback_desc delayed woken )) (PreH19 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))) (PreH20 : (Crtos_RTrans seen held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> rc)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
  **  (InsideCritical sg held )
|--
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) (rc) (woken)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) (rc) (woken)) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (rc) (woken)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc <= INT_MAX)) (PreH2 : (rc >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 < wait_time)) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_holder) ) <> cached)) (PreH13 : ((original.(mutex_value) ) = 0)) (PreH14 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH15 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH16 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (rc <> KOK)) (PreH18 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH19 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH20 : (ktask_wakeup_step cached rollback_desc delayed woken )) (PreH21 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> rc)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) (rc) (woken)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) (rc) (woken)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (rc) (woken)) )
).

Definition _MutexObtain_entail_wit_18_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc <= INT_MAX)) (PreH2 : (rc >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 < wait_time)) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_holder) ) <> cached)) (PreH13 : ((original.(mutex_value) ) = 0)) (PreH14 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH15 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH16 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (rc <> KOK)) (PreH18 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH19 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH20 : (ktask_wakeup_step cached rollback_desc delayed woken )) (PreH21 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> rc)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) (rc) (woken)) ) ”
.

Definition _MutexObtain_entail_wit_18_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc <= INT_MAX)) (PreH2 : (rc >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 < wait_time)) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_holder) ) <> cached)) (PreH13 : ((original.(mutex_value) ) = 0)) (PreH14 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH15 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH16 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (rc <> KOK)) (PreH18 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH19 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH20 : (ktask_wakeup_step cached rollback_desc delayed woken )) (PreH21 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> rc)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
  **  (InsideCritical sg held )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) (rc) (woken)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) X ) ”
.

Definition _MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc <= INT_MAX)) (PreH2 : (rc >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : (wait_time <> 0)) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (0 < wait_time)) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_holder) ) <> cached)) (PreH13 : ((original.(mutex_value) ) = 0)) (PreH14 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH15 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH16 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (rc <> KOK)) (PreH18 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH19 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH20 : (ktask_wakeup_step cached rollback_desc delayed woken )) (PreH21 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> rc)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
  **  (InsideCritical sg held )
|--
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (rc) (woken)) )
.

Definition _MutexObtain_entail_wit_19_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc = 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg delayed )
|--
  EX (prepared: VarGlobalState) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (rc = 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (0 < wait_time)) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_holder) ) <> cached)) (PreH12 : ((original.(mutex_value) ) = 0)) (PreH13 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH14 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH15 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  EX (prepared: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (delayed)) abs_ktask_assign (mutex_obtain_schedule_post (sg) ((original.(mutex_addr) )) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held delayed ) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_19_2_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  EX (prepared: VarGlobalState) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  EX (prepared: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (suspended)) abs_ktask_assign (mutex_obtain_schedule_post (sg) ((original.(mutex_addr) )) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held suspended ) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_19_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : ((sd.(tdDelay) ) = 0)) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg suspended )
|--
  EX (prepared: VarGlobalState) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <= 0)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : ((sd.(tdDelay) ) = 0)) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  TT && emp 
|--
  EX (prepared: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (suspended)) abs_ktask_assign (mutex_obtain_schedule_post (sg) ((original.(mutex_addr) )) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held suspended ) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_20_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (observed_status: Z) (returned_status: Z) (wait_time: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) )) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) )) (PreH10 : (Crtos_GTrans held prepared )),
  (OutsideCritical sg after )
|--
  EX (scheduled: VarGlobalState) ,
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) (mutex_obtain_after_schedule (sg) (mutex) (cached)) X ) ”
  &&  (OutsideCritical sg scheduled )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (observed_status: Z) (returned_status: Z) (wait_time: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) )) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (wait_time <> 0)) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) )) (PreH10 : (Crtos_GTrans held prepared )),
  TT && emp 
|--
  EX (scheduled: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) (mutex_obtain_after_schedule (sg) ((original.(mutex_addr) )) (cached)) X ) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_21_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (wait_time: Z) (observed_status: Z) (returned_status: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans scheduled current )) (PreH2 : (current_task_running current )) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) (mutex_obtain_after_schedule (sg) (mutex) (cached)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (observed: VarGlobalState)  (od: TaskDescriptorAbs) ,
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans scheduled observed ) ”
  &&  “ (current_task_running observed ) ”
  &&  “ (((observed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (od))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) ((od.(tdExstatus) ))) X ) ”
  &&  (InsideCritical sg observed )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (od.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((od.(tdExstatus) ))) (os_inv (sg) (observed)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (wait_time: Z) (observed_status: Z) (returned_status: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans scheduled current )) (PreH2 : (current_task_running current )) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) (mutex_obtain_after_schedule (sg) (mutex) (cached)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (observed: VarGlobalState)  (od: TaskDescriptorAbs) ,
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans scheduled observed ) ”
  &&  “ (current_task_running observed ) ”
  &&  “ (((observed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (od))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) ((od.(tdExstatus) ))) X ) ”
  &&  (InsideCritical sg observed )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (od.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((od.(tdExstatus) ))) (os_inv (sg) (observed)) )
).

Definition _MutexObtain_entail_wit_22_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (Crtos_RTrans scheduled observed )) (PreH5 : (current_task_running observed )) (PreH6 : (((observed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (od)))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) ((od.(tdExstatus) ))) X )),
  (InsideCritical sg observed )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (od.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((od.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((od.(tdExstatus) ) = (od.(tdExstatus) )) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) ((od.(tdExstatus) ))) X ) ”
  &&  “ (Crtos_GTrans observed observed ) ”
  &&  (InsideCritical sg observed )
  **  (os_inv sg observed )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((od.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((od.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans scheduled observed )) (PreH7 : (current_task_running observed )) (PreH8 : (((observed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (od)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) ((od.(tdExstatus) ))) X )),
  (InsideCritical sg observed )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (od.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((od.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ (Crtos_GTrans observed observed ) ”
  &&  (InsideCritical sg observed )
  **  (os_inv sg observed )
).

Definition _MutexObtain_entail_wit_22_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((od.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((od.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans scheduled observed )) (PreH7 : (current_task_running observed )) (PreH8 : (((observed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (od)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) ((od.(tdExstatus) ))) X )),
  (InsideCritical sg observed )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (od.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((od.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  “ (Crtos_GTrans observed observed ) ”
.

Definition _MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((od.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((od.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans scheduled observed )) (PreH7 : (current_task_running observed )) (PreH8 : (((observed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (od)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) ((od.(tdExstatus) ))) X )),
  (InsideCritical sg observed )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (od.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((od.(tdExstatus) ))) (os_inv (sg) (observed)) )
|--
  (InsideCritical sg observed )
  **  (os_inv sg observed )
.

Definition _MutexObtain_entail_wit_23_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans observed current )) (PreH2 : (current_task_running current )) (PreH3 : (observed_status <> 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (observed_status = (od.(tdExstatus) ))) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH8 : (Crtos_GTrans observed observed )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (returned: VarGlobalState)  (rd: TaskDescriptorAbs) ,
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = (od.(tdExstatus) )) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans observed returned ) ”
  &&  “ (current_task_running returned ) ”
  &&  “ (((returned.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rd))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((rd.(tdExstatus) ))) X ) ”
  &&  (InsideCritical sg returned )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (rd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((rd.(tdExstatus) ))) (os_inv (sg) (returned)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans observed current )) (PreH2 : (current_task_running current )) (PreH3 : (observed_status <> 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (observed_status = (od.(tdExstatus) ))) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH8 : (Crtos_GTrans observed observed )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (returned: VarGlobalState)  (rd: TaskDescriptorAbs) ,
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = (od.(tdExstatus) )) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans observed returned ) ”
  &&  “ (current_task_running returned ) ”
  &&  “ (((returned.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rd))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((rd.(tdExstatus) ))) X ) ”
  &&  (InsideCritical sg returned )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (rd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((rd.(tdExstatus) ))) (os_inv (sg) (returned)) )
).

Definition _MutexObtain_entail_wit_24_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (returned: VarGlobalState) (rd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = (od.(tdExstatus) ))) (PreH3 : (returned_status = 0)) (PreH4 : (Crtos_RTrans observed returned )) (PreH5 : (current_task_running returned )) (PreH6 : (((returned.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rd)))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((rd.(tdExstatus) ))) X )),
  (InsideCritical sg returned )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (rd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((rd.(tdExstatus) ))) (os_inv (sg) (returned)) )
|--
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = (od.(tdExstatus) )) ”
  &&  “ ((rd.(tdExstatus) ) = (rd.(tdExstatus) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((rd.(tdExstatus) ))) X ) ”
  &&  “ (Crtos_GTrans returned returned ) ”
  &&  (InsideCritical sg returned )
  **  (os_inv sg returned )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (returned: VarGlobalState) (rd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((rd.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((rd.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = (od.(tdExstatus) ))) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans observed returned )) (PreH7 : (current_task_running returned )) (PreH8 : (((returned.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rd)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((rd.(tdExstatus) ))) X )),
  (InsideCritical sg returned )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (rd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((rd.(tdExstatus) ))) (os_inv (sg) (returned)) )
|--
  “ (Crtos_GTrans returned returned ) ”
  &&  (InsideCritical sg returned )
  **  (os_inv sg returned )
).

Definition _MutexObtain_entail_wit_24_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (returned: VarGlobalState) (rd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((rd.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((rd.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = (od.(tdExstatus) ))) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans observed returned )) (PreH7 : (current_task_running returned )) (PreH8 : (((returned.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rd)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((rd.(tdExstatus) ))) X )),
  (InsideCritical sg returned )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (rd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((rd.(tdExstatus) ))) (os_inv (sg) (returned)) )
|--
  “ (Crtos_GTrans returned returned ) ”
.

Definition _MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (returned: VarGlobalState) (rd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((rd.(tdExstatus) ) <= INT_MAX)) (PreH2 : ((rd.(tdExstatus) ) >= INT_MIN)) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (observed_status = (od.(tdExstatus) ))) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans observed returned )) (PreH7 : (current_task_running returned )) (PreH8 : (((returned.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rd)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((rd.(tdExstatus) ))) X )),
  (InsideCritical sg returned )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (rd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((rd.(tdExstatus) ))) (os_inv (sg) (returned)) )
|--
  (InsideCritical sg returned )
  **  (os_inv sg returned )
.

Definition _MutexObtain_entail_wit_25_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans observed current )) (PreH2 : (current_task_running current )) (PreH3 : (observed_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (observed_status = (od.(tdExstatus) ))) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH8 : (Crtos_GTrans observed observed )),
  (InsideCritical sg current )
  **  (os_inv sg current )
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
|--
  EX (rechecked: VarGlobalState)  (rm: MutexAbs)  (recheck_desc: TaskDescriptorAbs) ,
  “ (mutex = (rm.(mutex_addr) )) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans observed rechecked ) ”
  &&  “ (current_task_running rechecked ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm))) ”
  &&  “ (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X ) ”
  &&  ((( &( "observed_status" ) )) # Int  |-> KOK)
  **  (InsideCritical sg rechecked )
  **  (os_inv sg rechecked )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans observed current )) (PreH2 : (current_task_running current )) (PreH3 : (observed_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (observed_status = (od.(tdExstatus) ))) (PreH6 : (returned_status = 0)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH8 : (Crtos_GTrans observed observed )),
  TT && emp 
|--
  EX (rechecked: VarGlobalState)  (rm: MutexAbs)  (recheck_desc: TaskDescriptorAbs) ,
  “ (0 = KOK) ”
  &&  “ (mutex = (rm.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (rm))) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X ) ”
  &&  emp
).

Definition _MutexObtain_entail_wit_26_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_holder) ) <> cached)) (PreH2 : (mutex = (rm.(mutex_addr) ))) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (returned_status = 0)) (PreH5 : (Crtos_RTrans observed rechecked )) (PreH6 : (current_task_running rechecked )) (PreH7 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH8 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> (rm.(mutex_addr) ))
  **  (InsideCritical sg rechecked )
|--
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg rechecked )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((rm.(mutex_holder) ) <> cached)) (PreH4 : (mutex = (rm.(mutex_addr) ))) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (returned_status = 0)) (PreH7 : (Crtos_RTrans observed rechecked )) (PreH8 : (current_task_running rechecked )) (PreH9 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH10 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
  **  (InsideCritical sg rechecked )
|--
  “ (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  (InsideCritical sg rechecked )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
).

Definition _MutexObtain_entail_wit_26_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((rm.(mutex_holder) ) <> cached)) (PreH4 : (mutex = (rm.(mutex_addr) ))) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (returned_status = 0)) (PreH7 : (Crtos_RTrans observed rechecked )) (PreH8 : (current_task_running rechecked )) (PreH9 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH10 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
  **  (InsideCritical sg rechecked )
|--
  “ (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) ) ”
.

Definition _MutexObtain_entail_wit_26_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((rm.(mutex_holder) ) <> cached)) (PreH4 : (mutex = (rm.(mutex_addr) ))) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (returned_status = 0)) (PreH7 : (Crtos_RTrans observed rechecked )) (PreH8 : (current_task_running rechecked )) (PreH9 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH10 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
  **  (InsideCritical sg rechecked )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
.

Definition _MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : ((rm.(mutex_holder) ) <> cached)) (PreH4 : (mutex = (rm.(mutex_addr) ))) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : (returned_status = 0)) (PreH7 : (Crtos_RTrans observed rechecked )) (PreH8 : (current_task_running rechecked )) (PreH9 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH10 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
  **  (InsideCritical sg rechecked )
|--
  (InsideCritical sg rechecked )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
.

Definition _MutexObtain_entail_wit_27_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_holder) ) = cached)) (PreH2 : ((rm.(mutex_addr) ) = (rm.(mutex_addr) ))) (PreH3 : (mutex = (rm.(mutex_addr) ))) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans observed rechecked )) (PreH7 : (current_task_running rechecked )) (PreH8 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH9 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (rm.(mutex_addr) ))
  **  ((&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
  **  (InsideCritical sg rechecked )
|--
  EX (prior: VarGlobalState)  (final: VarGlobalState) ,
  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg prior )
  **  (os_inv sg final )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_holder) ) = cached)) (PreH2 : (mutex = (rm.(mutex_addr) ))) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (returned_status = 0)) (PreH5 : (Crtos_RTrans observed rechecked )) (PreH6 : (current_task_running rechecked )) (PreH7 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH8 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
  **  (InsideCritical sg rechecked )
|--
  EX (prior: VarGlobalState)  (final: VarGlobalState) ,
  “ ((rm.(mutex_addr) ) = mutex) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  (InsideCritical sg prior )
  **  (os_inv sg final )
).

Definition _MutexObtain_return_wit_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (OutsideCritical sg final )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition _MutexObtain_return_wit_2_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (OutsideCritical sg final )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition _MutexObtain_return_wit_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (OutsideCritical sg final )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition _MutexObtain_return_wit_4_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (returned_status = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH4 : (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (returned_status = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH4 : (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition _MutexObtain_return_wit_5_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (returned: VarGlobalState) (rd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = (od.(tdExstatus) ))) (PreH3 : (returned_status = (rd.(tdExstatus) ))) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (returned_status)) X )) (PreH5 : (Crtos_GTrans returned returned )),
  (OutsideCritical sg returned )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (returned_status)) X ) ”
  &&  (OutsideCritical sg after )
.

Definition _MutexObtain_return_wit_6_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) (rc) (woken)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) (rc) (woken)) )),
  (OutsideCritical sg (mutex_task_status (cached) (rc) (woken)) )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) X ) ”
  &&  (OutsideCritical sg after )
.

Definition _MutexObtain_return_wit_7_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-2))) X ) ”
  &&  emp
).

Definition _MutexObtain_return_wit_8_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition _MutexObtain_return_wit_9_null :=
(
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
) \/
(
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
).

Definition _MutexObtain_return_wit_9_null_split_goal_1 :=
forall (mutex: Z) (msec: Z)  (PreH1 : (mutex = 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex = NULL_PTR)),
  ((-10) = (-INVALID))
.

Definition _MutexObtain_partial_solve_wit_1_nonnull_oc_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_obtain_get_post (sg) (mutex) (msec) (X)) ) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_obtain_get_post (sg) (mutex) (msec) (X)) ) ”
).

Definition _MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  ((( &( "returned_status" ) )) # Int  |-> 0)
  **  ((( &( "observed_status" ) )) # Int  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "wait_time" ) )) # Int  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_obtain_get_post (sg) (mutex) (msec) (X)) ) ”
.

Definition _MutexObtain_partial_solve_wit_1_nonnull_oc_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (KOK = 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (msec <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_obtain_get_post (sg) (mutex) (msec) (X)) ) ”
  &&  “ (mutex <> 0) ”
  &&  “ (KOK = 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_obtain (sg) (mutex) (msec)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _MutexObtain_partial_solve_wit_1_nonnull_oc := _MutexObtain_partial_solve_wit_1_nonnull_oc_pure -> _MutexObtain_partial_solve_wit_1_nonnull_oc_aux.

Definition _MutexObtain_partial_solve_wit_2_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : ((-1) <> msec)) (PreH2 : (msec <> 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : (wait_time = 0)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (OutsideCritical sg seen )
|--
  “ ((-1) <> msec) ”
  &&  “ (msec <> 0) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ (wait_time = 0) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (OutsideCritical sg seen )
.

Definition _MutexObtain_partial_solve_wit_3_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (lock: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (lock = 0)) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (OutsideCritical sg seen )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (OutsideCritical sg seen )
.

Definition _MutexObtain_partial_solve_wit_4_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : ((-1) <= wait_time)) (PreH6 : (wait_time < KTICK_HALF_RANGE)) (PreH7 : (mutex = (original.(mutex_addr) ))) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (Crtos_RTrans seen held )) (PreH11 : (current_task_running held )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_5_nonnull_oc_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (mutex = (original.(mutex_addr) ))) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (0 = KOK) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <= INT_MAX)) (PreH2 : (returned_status <= INT_MAX)) (PreH3 : (observed_status <= INT_MAX)) (PreH4 : (saved <= INT_MAX)) (PreH5 : (msec <= INT_MAX)) (PreH6 : (0 <= INT_MAX)) (PreH7 : (wait_time >= INT_MIN)) (PreH8 : (returned_status >= INT_MIN)) (PreH9 : (observed_status >= INT_MIN)) (PreH10 : (saved >= INT_MIN)) (PreH11 : (msec >= INT_MIN)) (PreH12 : (0 >= INT_MIN)) (PreH13 : (mutex <> NULL_PTR)) (PreH14 : (observed_status = 0)) (PreH15 : (returned_status = 0)) (PreH16 : (wait_time = (mutex_wait_ticks (msec)))) (PreH17 : ((-1) <= wait_time)) (PreH18 : (wait_time < KTICK_HALF_RANGE)) (PreH19 : (mutex = (original.(mutex_addr) ))) (PreH20 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH21 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (0 = KOK) ”
).

Definition _MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (saved: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time <= INT_MAX)) (PreH2 : (returned_status <= INT_MAX)) (PreH3 : (observed_status <= INT_MAX)) (PreH4 : (saved <= INT_MAX)) (PreH5 : (msec <= INT_MAX)) (PreH6 : (0 <= INT_MAX)) (PreH7 : (wait_time >= INT_MIN)) (PreH8 : (returned_status >= INT_MIN)) (PreH9 : (observed_status >= INT_MIN)) (PreH10 : (saved >= INT_MIN)) (PreH11 : (msec >= INT_MIN)) (PreH12 : (0 >= INT_MIN)) (PreH13 : (mutex <> NULL_PTR)) (PreH14 : (observed_status = 0)) (PreH15 : (returned_status = 0)) (PreH16 : (wait_time = (mutex_wait_ticks (msec)))) (PreH17 : ((-1) <= wait_time)) (PreH18 : (wait_time < KTICK_HALF_RANGE)) (PreH19 : (mutex = (original.(mutex_addr) ))) (PreH20 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH21 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "observed_status" ) )) # Int  |-> observed_status)
  **  ((( &( "returned_status" ) )) # Int  |-> returned_status)
  **  ((( &( "wait_time" ) )) # Int  |-> wait_time)
  **  (InsideCritical sg held )
|--
  “ (0 = KOK) ”
.

Definition _MutexObtain_partial_solve_wit_5_nonnull_oc_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (mutex = (original.(mutex_addr) ))) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> 0)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_5_nonnull_oc := _MutexObtain_partial_solve_wit_5_nonnull_oc_pure -> _MutexObtain_partial_solve_wit_5_nonnull_oc_aux.

Definition _MutexObtain_partial_solve_wit_6_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (mutex = (original.(mutex_addr) ))) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_7_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (observed_status = 0)) (PreH4 : (returned_status = 0)) (PreH5 : (wait_time = (mutex_wait_ticks (msec)))) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (mutex = (original.(mutex_addr) ))) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_8_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_holder) ) = cached)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_holder) ) = cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_9_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) = cached)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) = cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_10_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) = cached)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_holder) ) = cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_11_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_recursive_count) ) = 255)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_recursive_count) ) = 255) ”
  &&  “ ((original.(mutex_holder) ) = cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_12_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_recursive_count) ) = 255)) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ ((original.(mutex_recursive_count) ) = 255) ”
  &&  “ ((original.(mutex_holder) ) = cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_13_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_partial_solve_wit_14_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_recursive_count) ) <> 255)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_recursive_count) ) <> 255) ”
  &&  “ ((original.(mutex_holder) ) = cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_15_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_recursive_count) ) <> 255)) (PreH3 : ((original.(mutex_holder) ) = cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_recursive_count) ) <> 255) ”
  &&  “ ((original.(mutex_holder) ) = cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_16_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_holder) ) <> cached)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_17_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) <> cached)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_18_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) <> cached)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (observed_status = 0)) (PreH5 : (returned_status = 0)) (PreH6 : (wait_time = (mutex_wait_ticks (msec)))) (PreH7 : ((-1) <= wait_time)) (PreH8 : (wait_time < KTICK_HALF_RANGE)) (PreH9 : (mutex = (original.(mutex_addr) ))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_19_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_value) ) > 0)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_value) ) > 0) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_20_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_value) ) <= 65535)) (PreH3 : ((original.(mutex_value) ) > 0)) (PreH4 : ((original.(mutex_holder) ) <> cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 < (original.(mutex_value) )) ”
  &&  “ ((original.(mutex_value) ) <= 65535) ”
  &&  “ ((original.(mutex_value) ) > 0) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_21_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : ((original.(mutex_value) ) <= 0)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : ((original.(mutex_holder) ) <> cached)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (observed_status = 0)) (PreH6 : (returned_status = 0)) (PreH7 : (wait_time = (mutex_wait_ticks (msec)))) (PreH8 : ((-1) <= wait_time)) (PreH9 : (wait_time < KTICK_HALF_RANGE)) (PreH10 : (mutex = (original.(mutex_addr) ))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_value) ) <= 0) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_22_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (wait_time = 0)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : ((original.(mutex_value) ) <= 0)) (PreH4 : ((original.(mutex_holder) ) <> cached)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : (observed_status = 0)) (PreH7 : (returned_status = 0)) (PreH8 : (wait_time = (mutex_wait_ticks (msec)))) (PreH9 : ((-1) <= wait_time)) (PreH10 : (wait_time < KTICK_HALF_RANGE)) (PreH11 : (mutex = (original.(mutex_addr) ))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (wait_time = 0) ”
  &&  “ ((original.(mutex_value) ) <= 0) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_23_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )),
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KTIMEOUT))) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_partial_solve_wit_24_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_holder) ) <> cached)) (PreH10 : ((original.(mutex_value) ) = 0)) (PreH11 : (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) ))) (PreH12 : (current_task_running (mutex_task_status (cached) (KOK) (held)) )) (PreH13 : (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex)))) (PreH14 : (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) )) (PreH15 : (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) )) (PreH16 : (Crtos_RTrans seen held )) (PreH17 : (current_task_running held )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ (1 = 1) ”
  &&  “ (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) ) ”
  &&  “ (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) )) ”
  &&  “ (current_task_running (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (cached = (((mutex_task_status (cached) (KOK) (held)).(os_assign) ).(assignRunningTask) )) ”
  &&  “ (current_task_running (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ (mutex_pending_nodes mutex (mutex_task_status (cached) (KOK) (held)) ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(mutex_pending_addrs) ))) ) ”
  &&  “ (linklist_suspend_admissible cached 1 (mutex_task_status (cached) (KOK) (held)) ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_25_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (0 < wait_time)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : ((sd.(tdDelay) ) = 0)) (PreH16 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH17 : (os_global_context sg )) (PreH18 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH19 : (Crtos_RTrans seen held )) (PreH20 : (current_task_running held )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (os_global_context sg ) ”
  &&  “ (((sd.(tdDelay) ) <> 0) -> (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ ((sd.(tdDelay) ) = 0) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
.

Definition _MutexObtain_partial_solve_wit_26_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delay_frame: Assertion) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (0 < wait_time)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) (PreH16 : (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) )) (PreH17 : (os_global_context sg )) (PreH18 : forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) ))) (PreH19 : (Crtos_RTrans seen held )) (PreH20 : (current_task_running held )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
|--
  “ (0 <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (os_global_context sg ) ”
  &&  “ (((sd.(tdDelay) ) <> 0) -> (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs))) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((suspended.(os_delays) ).(delay_inactive_map) ((sd.(tdDelay) ))) <> (@None TaskDelayAbs)) ”
  &&  “ (delay_list_window (suspended.(os_tick) ) ((suspended.(os_delays) ).(delay_active_nodes) ) ) ”
  &&  “ (os_global_context sg ) ”
  &&  “ forall (delayed : VarGlobalState), forall (dp : Z), forall (rc : Z), ((ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) -> (derivable1 (sepcon ((store_ptr (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) (dp))) ((sepcon ((delay_inv (sg) (delayed))) ((sepcon ((tick_inv (sg) (delayed))) (delay_frame)))))) (os_inv (sg) (delayed)) )) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay")) # Ptr  |-> (sd.(tdDelay) ))
  **  (delay_inv sg suspended )
  **  (tick_inv sg suspended )
  **  (InsideCritical sg held )
  **  (andp (coq_prop ((os_global_context (sg)))) delay_frame )
.

Definition _MutexObtain_partial_solve_wit_27_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (rollback_id: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (0 < wait_time)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (rc <> KOK)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH18 : (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH19 : (0 <= rollback_id)) (PreH20 : (rollback_id < 65536)) (PreH21 : (get_task_with_idnode_success sg delayed rollback_id cached )) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (delayed)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (rc <> KOK) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) ”
  &&  “ (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc))) ”
  &&  “ (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg delayed rollback_id cached ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (delayed)) )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_28_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (rollback_id: Z) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (0 < wait_time)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (rc <> KOK)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH18 : (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH19 : (0 <= rollback_id)) (PreH20 : (rollback_id < 65536)) (PreH21 : (get_task_with_idnode_success sg delayed rollback_id cached )) (PreH22 : (Crtos_RTrans seen held )) (PreH23 : (current_task_running held )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (os_inv sg delayed )
  **  (InsideCritical sg held )
|--
  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg delayed rollback_id cached ) ”
  &&  “ (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc))) ”
  &&  “ (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (rc <> KOK) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) ”
  &&  “ (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc))) ”
  &&  “ (((rollback_desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (0 <= rollback_id) ”
  &&  “ (rollback_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg delayed rollback_id cached ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg delayed )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_29_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (dp: Z) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : (0 < wait_time)) (PreH9 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH10 : ((original.(mutex_holder) ) <> cached)) (PreH11 : ((original.(mutex_value) ) = 0)) (PreH12 : (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended )) (PreH13 : (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd)))) (PreH14 : (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (rc <> KOK)) (PreH16 : (ktask_set_delay_step cached sd wait_time dp suspended rc delayed )) (PreH17 : (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc)))) (PreH18 : (ktask_wakeup_step cached rollback_desc delayed woken )) (PreH19 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))) (PreH20 : (Crtos_RTrans seen held )) (PreH21 : (current_task_running held )) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X )),
  (InsideCritical sg held )
  **  (os_inv sg woken )
|--
  “ (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd))) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ (0 < wait_time) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_holder) ) <> cached) ”
  &&  “ ((original.(mutex_value) ) = 0) ”
  &&  “ (linklist_mutex_suspend_prio mutex cached (mutex_task_status (cached) (KOK) (held)) suspended ) ”
  &&  “ (((suspended.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (sd))) ”
  &&  “ (((sd.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (rc <> KOK) ”
  &&  “ (ktask_set_delay_step cached sd wait_time dp suspended rc delayed ) ”
  &&  “ (((delayed.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (rollback_desc))) ”
  &&  “ (ktask_wakeup_step cached rollback_desc delayed woken ) ”
  &&  “ (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd))) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_obtain_after_get (sg) (mutex) (msec) (cached)) X ) ”
  &&  (os_inv sg woken )
  **  (InsideCritical sg held )
.

Definition _MutexObtain_partial_solve_wit_30_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) (rc) (woken)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) X )) (PreH5 : (Crtos_GTrans held (mutex_task_status (cached) (rc) (woken)) )),
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (rc) (woken)) )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) (rc) (woken)) ) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) (rc) (woken)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) (rc) (woken)) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) (rc) (woken)) )
.

Definition _MutexObtain_partial_solve_wit_31_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) )) (PreH9 : (Crtos_GTrans held prepared )),
  (InsideCritical sg held )
  **  (os_inv sg prepared )
|--
  “ (Crtos_GTrans held prepared ) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg prepared )
.

Definition _MutexObtain_partial_solve_wit_32_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (observed_status: Z) (returned_status: Z) (wait_time: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (wait_time <> 0)) (PreH6 : ((-1) <= wait_time)) (PreH7 : (wait_time < KTICK_HALF_RANGE)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) )) (PreH9 : (Crtos_GTrans held prepared )),
  (OutsideCritical sg prepared )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) ) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (wait_time <> 0) ”
  &&  “ ((-1) <= wait_time) ”
  &&  “ (wait_time < KTICK_HALF_RANGE) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (prepared)) abs_ktask_assign (mutex_obtain_schedule_post (sg) (mutex) (cached) (X)) ) ”
  &&  “ (Crtos_GTrans held prepared ) ”
  &&  (OutsideCritical sg prepared )
.

Definition _MutexObtain_partial_solve_wit_33_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = 0)) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) (mutex_obtain_after_schedule (sg) (mutex) (cached)) X )),
  (OutsideCritical sg scheduled )
|--
  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = 0) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (scheduled)) (mutex_obtain_after_schedule (sg) (mutex) (cached)) X ) ”
  &&  (OutsideCritical sg scheduled )
.

Definition _MutexObtain_partial_solve_wit_34_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = (od.(tdExstatus) ))) (PreH3 : (returned_status = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH5 : (Crtos_GTrans observed observed )),
  (InsideCritical sg observed )
  **  (os_inv sg observed )
|--
  “ (Crtos_GTrans observed observed ) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = (od.(tdExstatus) )) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X ) ”
  &&  “ (Crtos_GTrans observed observed ) ”
  &&  (InsideCritical sg observed )
  **  (os_inv sg observed )
.

Definition _MutexObtain_partial_solve_wit_35_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (observed_status <> 0)) (PreH2 : (wait_time = (mutex_wait_ticks (msec)))) (PreH3 : (observed_status = (od.(tdExstatus) ))) (PreH4 : (returned_status = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH6 : (Crtos_GTrans observed observed )),
  (OutsideCritical sg observed )
|--
  “ (observed_status <> 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = (od.(tdExstatus) )) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X ) ”
  &&  “ (Crtos_GTrans observed observed ) ”
  &&  (OutsideCritical sg observed )
.

Definition _MutexObtain_partial_solve_wit_36_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (returned: VarGlobalState) (rd: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (observed_status = (od.(tdExstatus) ))) (PreH3 : (returned_status = (rd.(tdExstatus) ))) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (returned_status)) X )) (PreH5 : (Crtos_GTrans returned returned )),
  (InsideCritical sg returned )
  **  (os_inv sg returned )
|--
  “ (Crtos_GTrans returned returned ) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = (od.(tdExstatus) )) ”
  &&  “ (returned_status = (rd.(tdExstatus) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (returned)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (returned_status)) X ) ”
  &&  “ (Crtos_GTrans returned returned ) ”
  &&  (InsideCritical sg returned )
  **  (os_inv sg returned )
.

Definition _MutexObtain_partial_solve_wit_37_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (wait_time: Z) (observed_status: Z) (returned_status: Z)  (PreH1 : (observed_status = 0)) (PreH2 : (wait_time = (mutex_wait_ticks (msec)))) (PreH3 : (observed_status = (od.(tdExstatus) ))) (PreH4 : (returned_status = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X )) (PreH6 : (Crtos_GTrans observed observed )),
  (OutsideCritical sg observed )
|--
  “ (observed_status = 0) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (observed_status = (od.(tdExstatus) )) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (observed_status)) X ) ”
  &&  “ (Crtos_GTrans observed observed ) ”
  &&  (OutsideCritical sg observed )
.

Definition _MutexObtain_partial_solve_wit_38_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))) (PreH2 : (wait_time = (mutex_wait_ticks (msec)))) (PreH3 : (returned_status = 0)) (PreH4 : (Crtos_RTrans observed rechecked )) (PreH5 : (current_task_running rechecked )) (PreH6 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH7 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg rechecked )
  **  (os_inv sg rechecked )
|--
  “ ((rm.(mutex_addr) ) = (rm.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((rm.(mutex_addr) )) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm))) ”
  &&  “ (mutex = (rm.(mutex_addr) )) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans observed rechecked ) ”
  &&  “ (current_task_running rechecked ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm))) ”
  &&  “ (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> (rm.(mutex_addr) ))
  **  (os_inv sg rechecked )
  **  (InsideCritical sg rechecked )
.

Definition _MutexObtain_partial_solve_wit_39_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_addr) ) = (rm.(mutex_addr) ))) (PreH2 : (mutex = (rm.(mutex_addr) ))) (PreH3 : (wait_time = (mutex_wait_ticks (msec)))) (PreH4 : (returned_status = 0)) (PreH5 : (Crtos_RTrans observed rechecked )) (PreH6 : (current_task_running rechecked )) (PreH7 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH8 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
  **  (InsideCritical sg rechecked )
|--
  “ ((rm.(mutex_addr) ) = (rm.(mutex_addr) )) ”
  &&  “ (mutex = (rm.(mutex_addr) )) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans observed rechecked ) ”
  &&  “ (current_task_running rechecked ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm))) ”
  &&  “ (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X ) ”
  &&  ((&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
  **  (InsideCritical sg rechecked )
.

Definition _MutexObtain_partial_solve_wit_40_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_holder) ) <> cached)) (PreH2 : ((rm.(mutex_addr) ) = (rm.(mutex_addr) ))) (PreH3 : (mutex = (rm.(mutex_addr) ))) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans observed rechecked )) (PreH7 : (current_task_running rechecked )) (PreH8 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH9 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  ((&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
  **  (InsideCritical sg rechecked )
|--
  “ ((rm.(mutex_addr) ) = (rm.(mutex_addr) )) ”
  &&  “ ((rm.(mutex_holder) ) <> cached) ”
  &&  “ (mutex = (rm.(mutex_addr) )) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans observed rechecked ) ”
  &&  “ (current_task_running rechecked ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm))) ”
  &&  “ (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X ) ”
  &&  ((&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&(((rm.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
  **  (InsideCritical sg rechecked )
.

Definition _MutexObtain_partial_solve_wit_41_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : ((rm.(mutex_addr) ) = (rm.(mutex_addr) ))) (PreH2 : ((rm.(mutex_holder) ) <> cached)) (PreH3 : (mutex = (rm.(mutex_addr) ))) (PreH4 : (wait_time = (mutex_wait_ticks (msec)))) (PreH5 : (returned_status = 0)) (PreH6 : (Crtos_RTrans observed rechecked )) (PreH7 : (current_task_running rechecked )) (PreH8 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))) (PreH9 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X )),
  (os_inv sg rechecked )
  **  (InsideCritical sg rechecked )
|--
  “ (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc))) ”
  &&  “ ((rm.(mutex_holder) ) <> cached) ”
  &&  “ (mutex = (rm.(mutex_addr) )) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (returned_status = 0) ”
  &&  “ (Crtos_RTrans observed rechecked ) ”
  &&  “ (current_task_running rechecked ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm))) ”
  &&  “ (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (observed)) (mutex_obtain_after_observed (sg) (mutex) (cached) (KOK)) X ) ”
  &&  (os_inv sg rechecked )
  **  (InsideCritical sg rechecked )
.

Definition _MutexObtain_partial_solve_wit_42_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (wait_time: Z) (returned_status: Z)  (PreH1 : (wait_time = (mutex_wait_ticks (msec)))) (PreH2 : (returned_status = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH4 : (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) )),
  (InsideCritical sg rechecked )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
|--
  “ (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) ) ”
  &&  “ (wait_time = (mutex_wait_ticks (msec))) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans rechecked (mutex_task_status (cached) ((-KERROR)) (rechecked)) ) ”
  &&  (InsideCritical sg rechecked )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (rechecked)) )
.

Definition _MutexObtain_partial_solve_wit_43_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (InsideCritical sg prior )
  **  (os_inv sg final )
|--
  “ (Crtos_GTrans prior final ) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  (InsideCritical sg prior )
  **  (os_inv sg final )
.

Definition _MutexObtain_partial_solve_wit_44_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (InsideCritical sg prior )
  **  (os_inv sg final )
|--
  “ (Crtos_GTrans prior final ) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  (InsideCritical sg prior )
  **  (os_inv sg final )
.

Definition _MutexObtain_partial_solve_wit_45_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (prior: VarGlobalState) (final: VarGlobalState) (returned_status: Z)  (PreH1 : (returned_status = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans prior final )),
  (InsideCritical sg prior )
  **  (os_inv sg final )
|--
  “ (Crtos_GTrans prior final ) ”
  &&  “ (returned_status = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (final)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans prior final ) ”
  &&  (InsideCritical sg prior )
  **  (os_inv sg final )
.

Definition _MutexObtain_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg held )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg held )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
).

Definition _MutexObtain_which_implies_wit_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg held )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (KOK <= INT_MAX)) (PreH2 : (KOK >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
).

Definition _MutexObtain_which_implies_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (KOK <= INT_MAX)) (PreH2 : (KOK >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (KOK)) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_which_implies_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
).

Definition _MutexObtain_which_implies_wit_3_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_which_implies_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
.

Definition _MutexObtain_which_implies_wit_5 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
).

Definition _MutexObtain_which_implies_wit_5_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_which_implies_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
).

Definition _MutexObtain_which_implies_wit_6_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_which_implies_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
.

Definition _MutexObtain_which_implies_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
).

Definition _MutexObtain_which_implies_wit_8_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_which_implies_wit_9 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
).

Definition _MutexObtain_which_implies_wit_9_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) ((mutex_task_status (cached) (KOK) (held)))))) )
.

Definition _MutexObtain_which_implies_wit_10 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
).

Definition _MutexObtain_which_implies_wit_10_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((original.(mutex_recursive_count) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_which_implies_wit_11 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))) (os_inv (sg) ((mutex_obtain_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) ((mutex_task_status (cached) (KOK) (held)))))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))) (os_inv (sg) ((mutex_obtain_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) ((mutex_task_status (cached) (KOK) (held)))))) )
).

Definition _MutexObtain_which_implies_wit_11_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8)))) (os_inv (sg) ((mutex_obtain_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) ((mutex_task_status (cached) (KOK) (held)))))) )
.

Definition _MutexObtain_which_implies_wit_12 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
).

Definition _MutexObtain_which_implies_wit_12_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_which_implies_wit_13 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
).

Definition _MutexObtain_which_implies_wit_13_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
.

Definition _MutexObtain_which_implies_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
.

Definition _MutexObtain_which_implies_wit_15 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_value) ) <= 65535) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ ((original.(mutex_value) ) <= 65535) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
).

Definition _MutexObtain_which_implies_wit_15_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ ((original.(mutex_value) ) <= 65535) ”
.

Definition _MutexObtain_which_implies_wit_15_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_which_implies_wit_16 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 < (original.(mutex_value) ))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) (((original.(mutex_value) ) - 1 )))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (cached))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))))) ((store_uchar (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))))) (os_inv (sg) ((mutex_obtain_write (mutex) (((original.(mutex_value) ) - 1 )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) (cached) (((desc.(tdSchedMember) ).(tsmCurPrio) )) ((mutex_task_status (cached) (KOK) (held)))))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 < (original.(mutex_value) ))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) (((original.(mutex_value) ) - 1 )))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (cached))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))))) ((store_uchar (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))))) (os_inv (sg) ((mutex_obtain_write (mutex) (((original.(mutex_value) ) - 1 )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) (cached) (((desc.(tdSchedMember) ).(tsmCurPrio) )) ((mutex_task_status (cached) (KOK) (held)))))) )
).

Definition _MutexObtain_which_implies_wit_16_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 < (original.(mutex_value) ))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) (((original.(mutex_value) ) - 1 )))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (cached))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))))) ((store_uchar (&((cached)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))))) (os_inv (sg) ((mutex_obtain_write (mutex) (((original.(mutex_value) ) - 1 )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) + 1 )) (8))) (cached) (((desc.(tdSchedMember) ).(tsmCurPrio) )) ((mutex_task_status (cached) (KOK) (held)))))) )
.

Definition _MutexObtain_which_implies_wit_17 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
).

Definition _MutexObtain_which_implies_wit_17_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  (wand (store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((original.(mutex_value) ))) (os_inv (sg) ((mutex_task_status (cached) (KOK) (held)))) )
|--
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
.

Definition _MutexObtain_which_implies_wit_18 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
).

Definition _MutexObtain_which_implies_wit_18_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((held.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_task_status (cached) (KOK) (held)) )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> KOK)
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KTIMEOUT))) (os_inv (sg) ((mutex_task_status (cached) ((-KTIMEOUT)) ((mutex_task_status (cached) (KOK) (held)))))) )
.

Definition _MutexObtain_which_implies_wit_19 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rollback_desc: TaskDescriptorAbs) (rollback_id: Z) ,
  ((&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (delayed)) )
|--
  (os_inv sg delayed )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rollback_desc: TaskDescriptorAbs) (rollback_id: Z) ,
  ((&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (delayed)) )
|--
  (os_inv sg delayed )
).

Definition _MutexObtain_which_implies_wit_19_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rollback_desc: TaskDescriptorAbs) (rollback_id: Z) ,
  ((&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> rollback_id)
  **  (wand (store_ushort (&((cached)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (rollback_id)) (os_inv (sg) (delayed)) )
|--
  (os_inv sg delayed )
.

Definition _MutexObtain_which_implies_wit_20 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs)  (PreH1 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))),
  (os_inv sg woken )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (wd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs)  (PreH1 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))),
  (os_inv sg woken )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (wd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
).

Definition _MutexObtain_which_implies_wit_20_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (delayed: VarGlobalState) (rc: Z) (rollback_desc: TaskDescriptorAbs) (woken: VarGlobalState) (wd: TaskDescriptorAbs)  (PreH1 : (((woken.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (wd)))),
  (os_inv sg woken )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (wd.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) (rc)) (os_inv (sg) ((mutex_task_status (cached) (rc) (woken)))) )
.

Definition _MutexObtain_which_implies_wit_21 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))),
  (os_inv sg rechecked )
|--
  “ (mutex = (rm.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))),
  (os_inv sg rechecked )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
).

Definition _MutexObtain_which_implies_wit_21_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((rechecked.(os_mutexes) ))) = ((@Some MutexAbs) (rm)))),
  (os_inv sg rechecked )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
.

Definition _MutexObtain_which_implies_wit_22 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
|--
  “ (mutex = (rm.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
.

Definition _MutexObtain_which_implies_wit_23 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
|--
  “ (mutex = (rm.(mutex_addr) )) ”
  &&  (os_inv sg rechecked )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
|--
  (os_inv sg rechecked )
).

Definition _MutexObtain_which_implies_wit_23_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (rm.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (rm.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((rm.(mutex_holder) ))) (os_inv (sg) (rechecked)) )
|--
  (os_inv sg rechecked )
.

Definition _MutexObtain_which_implies_wit_24 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs)  (PreH1 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))),
  (os_inv sg rechecked )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (recheck_desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs)  (PreH1 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))),
  (os_inv sg rechecked )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (recheck_desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
).

Definition _MutexObtain_which_implies_wit_24_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (suspended: VarGlobalState) (sd: TaskDescriptorAbs) (prepared: VarGlobalState) (scheduled: VarGlobalState) (observed: VarGlobalState) (od: TaskDescriptorAbs) (rechecked: VarGlobalState) (rm: MutexAbs) (recheck_desc: TaskDescriptorAbs)  (PreH1 : (((rechecked.(os_tasks) ).(task_desc_map) (cached)) = ((@Some TaskDescriptorAbs) (recheck_desc)))),
  (os_inv sg rechecked )
|--
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (recheck_desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (rechecked)))) )
.

(* Shallow FunAssertion specs for LinklistSuspend. *)
Definition LinklistSuspend_sig : FuncSig := ([ * struct "SysDoubleLinklistNode";  * struct "TaskDescriptor"; u8], i32)%ctype.

Definition LinklistSuspend_mutex_ic : Spec LinklistSuspend_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (mutex: Z),
ALL (waiting: (@list Z)),
HoareFun ([ * struct "SysDoubleLinklistNode";  * struct "TaskDescriptor"; u8], i32)%ctype
  (fun '(list_2, (task, flag)) =>
  (“ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (mutex_pending_nodes mutex before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  “ (linklist_suspend_admissible task flag before ) ”
  &&  (os_inv sg before )))
  (fun '(list_2, (task, flag)) retval =>
  (EX (after: VarGlobalState) ,
  “ (linklist_mutex_suspend_step mutex task flag before retval after ) ”
  &&  (os_inv sg after )))
  F.

Definition LinklistSuspend_mutex_prio_ic : Spec LinklistSuspend_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (mutex: Z),
ALL (waiting: (@list Z)),
HoareFun ([ * struct "SysDoubleLinklistNode";  * struct "TaskDescriptor"; u8], i32)%ctype
  (fun '(list_2, (task, flag)) =>
  (“ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (flag = 1) ”
  &&  “ (mutex_pending_nodes mutex before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  “ (task = ((before.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (current_task_running before ) ”
  &&  “ (linklist_suspend_admissible task flag before ) ”
  &&  (os_inv sg before )))
  (fun '(list_2, (task, flag)) retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_mutex_suspend_prio mutex task before after ) ”
  &&  (os_inv sg after )))
  F.

Definition LinklistSuspend_mutex_ic_entail_mutex_prio_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (mutex: Z) (waiting: (@list Z)) (list_2: Z) (task: Z) (flag: Z) ,
  (“ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (flag = 1) ”
  &&  “ (mutex_pending_nodes mutex before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  “ (task = ((before.(os_assign) ).(assignRunningTask) )) ”
  &&  “ (current_task_running before ) ”
  &&  “ (linklist_suspend_admissible task flag before ) ”
  &&  (os_inv sg before ))
|--
EX (sg_2: StableGlobalState) (before_2: VarGlobalState) (mutex_2: Z) (waiting_2: (@list Z)) ,
  (“ (list_2 = (mutex_pending_head (mutex_2))) ”
  &&  “ (mutex_pending_nodes mutex_2 before_2 ((@map Z (@DL_Node Z)) (sched_link_node) (waiting_2)) ) ”
  &&  “ (linklist_suspend_admissible task flag before_2 ) ”
  &&  (os_inv sg_2 before_2 ))
  **
  (ALL (retval: Z),
  (EX (after_2: VarGlobalState) ,
  “ (linklist_mutex_suspend_step mutex_2 task flag before_2 retval after_2 ) ”
  &&  (os_inv sg_2 after_2 ))
  -*
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_mutex_suspend_prio mutex task before after ) ”
  &&  (os_inv sg after )))
.

Module Type VC_Correct.


Axiom proof_of__MutexObtain_safety_wit_1_nonnull_oc : _MutexObtain_safety_wit_1_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_2_null : _MutexObtain_safety_wit_2_null.
Axiom proof_of__MutexObtain_safety_wit_3_nonnull_oc : _MutexObtain_safety_wit_3_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_4_null : _MutexObtain_safety_wit_4_null.
Axiom proof_of__MutexObtain_safety_wit_5_nonnull_oc : _MutexObtain_safety_wit_5_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_6_null : _MutexObtain_safety_wit_6_null.
Axiom proof_of__MutexObtain_safety_wit_7_nonnull_oc : _MutexObtain_safety_wit_7_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_8_null : _MutexObtain_safety_wit_8_null.
Axiom proof_of__MutexObtain_safety_wit_9_nonnull_oc : _MutexObtain_safety_wit_9_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_10_null : _MutexObtain_safety_wit_10_null.
Axiom proof_of__MutexObtain_safety_wit_11_nonnull_oc : _MutexObtain_safety_wit_11_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_12_null : _MutexObtain_safety_wit_12_null.
Axiom proof_of__MutexObtain_safety_wit_13_nonnull_oc : _MutexObtain_safety_wit_13_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_14_null : _MutexObtain_safety_wit_14_null.
Axiom proof_of__MutexObtain_safety_wit_15_null : _MutexObtain_safety_wit_15_null.
Axiom proof_of__MutexObtain_safety_wit_16_null : _MutexObtain_safety_wit_16_null.
Axiom proof_of__MutexObtain_safety_wit_17_nonnull_oc : _MutexObtain_safety_wit_17_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_18_nonnull_oc : _MutexObtain_safety_wit_18_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_19_nonnull_oc : _MutexObtain_safety_wit_19_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_20_nonnull_oc : _MutexObtain_safety_wit_20_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_21_nonnull_oc : _MutexObtain_safety_wit_21_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_22_nonnull_oc : _MutexObtain_safety_wit_22_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_23_nonnull_oc : _MutexObtain_safety_wit_23_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_24_nonnull_oc : _MutexObtain_safety_wit_24_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_25_nonnull_oc : _MutexObtain_safety_wit_25_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_26_nonnull_oc : _MutexObtain_safety_wit_26_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_27_nonnull_oc : _MutexObtain_safety_wit_27_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_28_nonnull_oc : _MutexObtain_safety_wit_28_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_29_nonnull_oc : _MutexObtain_safety_wit_29_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_30_nonnull_oc : _MutexObtain_safety_wit_30_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_31_nonnull_oc : _MutexObtain_safety_wit_31_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_32_nonnull_oc : _MutexObtain_safety_wit_32_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_33_nonnull_oc : _MutexObtain_safety_wit_33_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_34_nonnull_oc : _MutexObtain_safety_wit_34_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_35_nonnull_oc : _MutexObtain_safety_wit_35_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_36_nonnull_oc : _MutexObtain_safety_wit_36_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_37_nonnull_oc : _MutexObtain_safety_wit_37_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_38_nonnull_oc : _MutexObtain_safety_wit_38_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_39_nonnull_oc : _MutexObtain_safety_wit_39_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_40_nonnull_oc : _MutexObtain_safety_wit_40_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_41_nonnull_oc : _MutexObtain_safety_wit_41_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_42_nonnull_oc : _MutexObtain_safety_wit_42_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_43_nonnull_oc : _MutexObtain_safety_wit_43_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_44_nonnull_oc : _MutexObtain_safety_wit_44_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_45_nonnull_oc : _MutexObtain_safety_wit_45_nonnull_oc.
Axiom proof_of__MutexObtain_safety_wit_46_nonnull_oc : _MutexObtain_safety_wit_46_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_1_nonnull_oc : _MutexObtain_entail_wit_1_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_2_null : _MutexObtain_entail_wit_2_null.
Axiom proof_of__MutexObtain_entail_wit_3_nonnull_oc : _MutexObtain_entail_wit_3_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_4_null : _MutexObtain_entail_wit_4_null.
Axiom proof_of__MutexObtain_entail_wit_5_nonnull_oc : _MutexObtain_entail_wit_5_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_6_1_nonnull_oc : _MutexObtain_entail_wit_6_1_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_6_2_nonnull_oc : _MutexObtain_entail_wit_6_2_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_6_3_nonnull_oc : _MutexObtain_entail_wit_6_3_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_7_nonnull_oc : _MutexObtain_entail_wit_7_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_8_nonnull_oc : _MutexObtain_entail_wit_8_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_9_nonnull_oc : _MutexObtain_entail_wit_9_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_10_nonnull_oc : _MutexObtain_entail_wit_10_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_11_nonnull_oc : _MutexObtain_entail_wit_11_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_12_nonnull_oc : _MutexObtain_entail_wit_12_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_13_nonnull_oc : _MutexObtain_entail_wit_13_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_14_1_nonnull_oc : _MutexObtain_entail_wit_14_1_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_14_2_nonnull_oc : _MutexObtain_entail_wit_14_2_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_15_1_nonnull_oc : _MutexObtain_entail_wit_15_1_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_15_2_nonnull_oc : _MutexObtain_entail_wit_15_2_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_16_nonnull_oc : _MutexObtain_entail_wit_16_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_17_nonnull_oc : _MutexObtain_entail_wit_17_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_18_nonnull_oc : _MutexObtain_entail_wit_18_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_19_1_nonnull_oc : _MutexObtain_entail_wit_19_1_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_19_2_nonnull_oc : _MutexObtain_entail_wit_19_2_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_19_3_nonnull_oc : _MutexObtain_entail_wit_19_3_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_20_nonnull_oc : _MutexObtain_entail_wit_20_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_21_nonnull_oc : _MutexObtain_entail_wit_21_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_22_nonnull_oc : _MutexObtain_entail_wit_22_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_23_nonnull_oc : _MutexObtain_entail_wit_23_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_24_nonnull_oc : _MutexObtain_entail_wit_24_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_25_nonnull_oc : _MutexObtain_entail_wit_25_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_26_nonnull_oc : _MutexObtain_entail_wit_26_nonnull_oc.
Axiom proof_of__MutexObtain_entail_wit_27_nonnull_oc : _MutexObtain_entail_wit_27_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_1_nonnull_oc : _MutexObtain_return_wit_1_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_2_nonnull_oc : _MutexObtain_return_wit_2_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_3_nonnull_oc : _MutexObtain_return_wit_3_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_4_nonnull_oc : _MutexObtain_return_wit_4_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_5_nonnull_oc : _MutexObtain_return_wit_5_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_6_nonnull_oc : _MutexObtain_return_wit_6_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_7_nonnull_oc : _MutexObtain_return_wit_7_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_8_nonnull_oc : _MutexObtain_return_wit_8_nonnull_oc.
Axiom proof_of__MutexObtain_return_wit_9_null : _MutexObtain_return_wit_9_null.
Axiom proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure.
Axiom proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc : _MutexObtain_partial_solve_wit_1_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_2_nonnull_oc : _MutexObtain_partial_solve_wit_2_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_3_nonnull_oc : _MutexObtain_partial_solve_wit_3_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_4_nonnull_oc : _MutexObtain_partial_solve_wit_4_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure.
Axiom proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc : _MutexObtain_partial_solve_wit_5_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_6_nonnull_oc : _MutexObtain_partial_solve_wit_6_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_7_nonnull_oc : _MutexObtain_partial_solve_wit_7_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_8_nonnull_oc : _MutexObtain_partial_solve_wit_8_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_9_nonnull_oc : _MutexObtain_partial_solve_wit_9_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_10_nonnull_oc : _MutexObtain_partial_solve_wit_10_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_11_nonnull_oc : _MutexObtain_partial_solve_wit_11_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_12_nonnull_oc : _MutexObtain_partial_solve_wit_12_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_13_nonnull_oc : _MutexObtain_partial_solve_wit_13_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_14_nonnull_oc : _MutexObtain_partial_solve_wit_14_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_15_nonnull_oc : _MutexObtain_partial_solve_wit_15_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_16_nonnull_oc : _MutexObtain_partial_solve_wit_16_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_17_nonnull_oc : _MutexObtain_partial_solve_wit_17_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_18_nonnull_oc : _MutexObtain_partial_solve_wit_18_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_19_nonnull_oc : _MutexObtain_partial_solve_wit_19_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_20_nonnull_oc : _MutexObtain_partial_solve_wit_20_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_21_nonnull_oc : _MutexObtain_partial_solve_wit_21_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_22_nonnull_oc : _MutexObtain_partial_solve_wit_22_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_23_nonnull_oc : _MutexObtain_partial_solve_wit_23_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_24_nonnull_oc : _MutexObtain_partial_solve_wit_24_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_25_nonnull_oc : _MutexObtain_partial_solve_wit_25_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_26_nonnull_oc : _MutexObtain_partial_solve_wit_26_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_27_nonnull_oc : _MutexObtain_partial_solve_wit_27_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_28_nonnull_oc : _MutexObtain_partial_solve_wit_28_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_29_nonnull_oc : _MutexObtain_partial_solve_wit_29_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_30_nonnull_oc : _MutexObtain_partial_solve_wit_30_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_31_nonnull_oc : _MutexObtain_partial_solve_wit_31_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_32_nonnull_oc : _MutexObtain_partial_solve_wit_32_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_33_nonnull_oc : _MutexObtain_partial_solve_wit_33_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_34_nonnull_oc : _MutexObtain_partial_solve_wit_34_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_35_nonnull_oc : _MutexObtain_partial_solve_wit_35_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_36_nonnull_oc : _MutexObtain_partial_solve_wit_36_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_37_nonnull_oc : _MutexObtain_partial_solve_wit_37_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_38_nonnull_oc : _MutexObtain_partial_solve_wit_38_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_39_nonnull_oc : _MutexObtain_partial_solve_wit_39_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_40_nonnull_oc : _MutexObtain_partial_solve_wit_40_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_41_nonnull_oc : _MutexObtain_partial_solve_wit_41_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_42_nonnull_oc : _MutexObtain_partial_solve_wit_42_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_43_nonnull_oc : _MutexObtain_partial_solve_wit_43_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_44_nonnull_oc : _MutexObtain_partial_solve_wit_44_nonnull_oc.
Axiom proof_of__MutexObtain_partial_solve_wit_45_nonnull_oc : _MutexObtain_partial_solve_wit_45_nonnull_oc.
Axiom proof_of__MutexObtain_which_implies_wit_1 : _MutexObtain_which_implies_wit_1.
Axiom proof_of__MutexObtain_which_implies_wit_2 : _MutexObtain_which_implies_wit_2.
Axiom proof_of__MutexObtain_which_implies_wit_3 : _MutexObtain_which_implies_wit_3.
Axiom proof_of__MutexObtain_which_implies_wit_4 : _MutexObtain_which_implies_wit_4.
Axiom proof_of__MutexObtain_which_implies_wit_5 : _MutexObtain_which_implies_wit_5.
Axiom proof_of__MutexObtain_which_implies_wit_6 : _MutexObtain_which_implies_wit_6.
Axiom proof_of__MutexObtain_which_implies_wit_7 : _MutexObtain_which_implies_wit_7.
Axiom proof_of__MutexObtain_which_implies_wit_8 : _MutexObtain_which_implies_wit_8.
Axiom proof_of__MutexObtain_which_implies_wit_9 : _MutexObtain_which_implies_wit_9.
Axiom proof_of__MutexObtain_which_implies_wit_10 : _MutexObtain_which_implies_wit_10.
Axiom proof_of__MutexObtain_which_implies_wit_11 : _MutexObtain_which_implies_wit_11.
Axiom proof_of__MutexObtain_which_implies_wit_12 : _MutexObtain_which_implies_wit_12.
Axiom proof_of__MutexObtain_which_implies_wit_13 : _MutexObtain_which_implies_wit_13.
Axiom proof_of__MutexObtain_which_implies_wit_14 : _MutexObtain_which_implies_wit_14.
Axiom proof_of__MutexObtain_which_implies_wit_15 : _MutexObtain_which_implies_wit_15.
Axiom proof_of__MutexObtain_which_implies_wit_16 : _MutexObtain_which_implies_wit_16.
Axiom proof_of__MutexObtain_which_implies_wit_17 : _MutexObtain_which_implies_wit_17.
Axiom proof_of__MutexObtain_which_implies_wit_18 : _MutexObtain_which_implies_wit_18.
Axiom proof_of__MutexObtain_which_implies_wit_19 : _MutexObtain_which_implies_wit_19.
Axiom proof_of__MutexObtain_which_implies_wit_20 : _MutexObtain_which_implies_wit_20.
Axiom proof_of__MutexObtain_which_implies_wit_21 : _MutexObtain_which_implies_wit_21.
Axiom proof_of__MutexObtain_which_implies_wit_22 : _MutexObtain_which_implies_wit_22.
Axiom proof_of__MutexObtain_which_implies_wit_23 : _MutexObtain_which_implies_wit_23.
Axiom proof_of__MutexObtain_which_implies_wit_24 : _MutexObtain_which_implies_wit_24.
Axiom proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic : LinklistSuspend_mutex_ic_entail_mutex_prio_ic.

End VC_Correct.
