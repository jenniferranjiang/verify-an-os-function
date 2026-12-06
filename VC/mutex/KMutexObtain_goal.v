From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
Local Open Scope sac.

(*----- Function KMutexObtain -----*)

Definition KMutexObtain_safety_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexObtain_safety_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((( &( "mutex" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexObtain_safety_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((( &( "idnode" ) )) # Ptr  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexObtain_safety_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (msec <= INT_MAX)) (PreH3 : (id <= INT_MAX)) (PreH4 : (0 <= INT_MAX)) (PreH5 : (msec >= INT_MIN)) (PreH6 : (id >= INT_MIN)) (PreH7 : (0 >= INT_MIN)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexObtain_safety_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (id >= INT_MIN)) (PreH8 : (0 >= INT_MIN)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition KMutexObtain_safety_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (id >= INT_MIN)) (PreH8 : (0 >= INT_MIN)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition KMutexObtain_safety_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (( &( "k_mutex_id_manager" ) ) = 0)) (PreH2 : (retval_2 = NULL_PTR)) (PreH3 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH4 : (Crtos_RTrans before current )) (PreH5 : (current_task_running current )) (PreH6 : (id >= 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (msec <= INT_MAX)) (PreH9 : (id <= INT_MAX)) (PreH10 : (0 <= INT_MAX)) (PreH11 : (msec >= INT_MIN)) (PreH12 : (id >= INT_MIN)) (PreH13 : (0 >= INT_MIN)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ False ”
.

Definition KMutexObtain_safety_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH2 : (retval_2 = NULL_PTR)) (PreH3 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = false)) (PreH4 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH5 : (Crtos_RTrans before current )) (PreH6 : (current_task_running current )) (PreH7 : (id >= 0)) (PreH8 : (NULL_PTR = 0)) (PreH9 : (msec <= INT_MAX)) (PreH10 : (id <= INT_MAX)) (PreH11 : (0 <= INT_MAX)) (PreH12 : (msec >= INT_MIN)) (PreH13 : (id >= INT_MIN)) (PreH14 : (0 >= INT_MIN)) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexObtain_safety_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH2 : (retval_2 <> 0)) (PreH3 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = true)) (PreH4 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH5 : (Crtos_RTrans before current )) (PreH6 : (current_task_running current )) (PreH7 : (id >= 0)) (PreH8 : (NULL_PTR = 0)) (PreH9 : (msec <= INT_MAX)) (PreH10 : (id <= INT_MAX)) (PreH11 : (0 <= INT_MAX)) (PreH12 : (msec >= INT_MIN)) (PreH13 : (id >= INT_MIN)) (PreH14 : (0 >= INT_MIN)) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) retval_2 (unsigned_last_nbits (id) (16)) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexObtain_safety_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 <> 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval_2 = NULL_PTR)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = false)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ False ”
.

Definition KMutexObtain_safety_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 = 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval_2 <> 0)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = true)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) retval_2 (unsigned_last_nbits (id) (16)) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ False ”
.

Definition KMutexObtain_safety_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (saved: Z) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = 0)) (PreH2 : (mutex = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X )) (PreH4 : (Crtos_GTrans current current )),
  (OutsideCritical sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (1 <> (INT_MIN)) ”
.

Definition KMutexObtain_safety_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (saved: Z) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = 0)) (PreH2 : (mutex = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X )) (PreH4 : (Crtos_GTrans current current )),
  (OutsideCritical sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition KMutexObtain_entail_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X ) ”
  &&  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (0 >= INT_MIN)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition KMutexObtain_entail_wit_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (msec <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (msec >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (0 >= INT_MIN)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (NULL_PTR = 0)
.

Definition KMutexObtain_entail_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = false)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  “ (retval = 0) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  “ (Crtos_GTrans current current ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = false)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
).

Definition KMutexObtain_entail_wit_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = false)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
.

Definition KMutexObtain_entail_wit_2_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = false)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
.

Definition KMutexObtain_entail_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = false)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  (InsideCritical sg current )
  **  (os_inv sg current )
.

Definition KMutexObtain_entail_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval <> 0)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = true)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) retval (unsigned_last_nbits (id) (16)) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  EX (found: MutexAbs) ,
  “ (id >= 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (0 = 0) ”
  &&  “ (retval = (found.(mutex_addr) )) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found))) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ (current_task_running current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH3 : (retval <> 0)) (PreH4 : ((idmanager_query ((mutex_manager ((current.(os_mutexes) )))) ((unsigned_last_nbits (id) (16)))) = true)) (PreH5 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH6 : (Crtos_RTrans before current )) (PreH7 : (current_task_running current )) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (msec <= INT_MAX)) (PreH11 : (id <= INT_MAX)) (PreH12 : (0 <= INT_MAX)) (PreH13 : (msec >= INT_MIN)) (PreH14 : (id >= INT_MIN)) (PreH15 : (0 >= INT_MIN)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager_found ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) retval (unsigned_last_nbits (id) (16)) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  EX (found: MutexAbs) ,
  “ (id >= 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = (found.(mutex_addr) )) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found))) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ (current_task_running current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
).

Definition KMutexObtain_entail_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (found: MutexAbs) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = &((idnode)  # "Mutex" ->ₛ "id"))) (PreH2 : (addr_aligned idnode ALIGN_SIZE )) (PreH3 : (id >= 0)) (PreH4 : (idnode <> 0)) (PreH5 : (mutex = 0)) (PreH6 : (idnode = (found.(mutex_addr) ))) (PreH7 : (addr_aligned idnode ALIGN_SIZE )) (PreH8 : ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found)))) (PreH9 : (Crtos_RTrans before current )) (PreH10 : (current_task_running current )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  “ (idnode = idnode) ”
  &&  “ (idnode <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (idnode) (msec)) X ) ”
  &&  “ (Crtos_GTrans current current ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (found: MutexAbs) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = &((idnode)  # "Mutex" ->ₛ "id"))) (PreH2 : (addr_aligned idnode ALIGN_SIZE )) (PreH3 : (id >= 0)) (PreH4 : (idnode <> 0)) (PreH5 : (mutex = 0)) (PreH6 : (idnode = (found.(mutex_addr) ))) (PreH7 : (addr_aligned idnode ALIGN_SIZE )) (PreH8 : ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found)))) (PreH9 : (Crtos_RTrans before current )) (PreH10 : (current_task_running current )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  “ (Crtos_GTrans current current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (&((idnode)  # "Mutex" ->ₛ "id")) (msec)) X ) ”
  &&  “ (&((idnode)  # "Mutex" ->ₛ "id") <> NULL_PTR) ”
  &&  emp
).

Definition KMutexObtain_entail_wit_4_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (found: MutexAbs) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = &((idnode)  # "Mutex" ->ₛ "id"))) (PreH2 : (addr_aligned idnode ALIGN_SIZE )) (PreH3 : (id >= 0)) (PreH4 : (idnode <> 0)) (PreH5 : (mutex = 0)) (PreH6 : (idnode = (found.(mutex_addr) ))) (PreH7 : (addr_aligned idnode ALIGN_SIZE )) (PreH8 : ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found)))) (PreH9 : (Crtos_RTrans before current )) (PreH10 : (current_task_running current )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (Crtos_GTrans current current )
.

Definition KMutexObtain_entail_wit_4_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (found: MutexAbs) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = &((idnode)  # "Mutex" ->ₛ "id"))) (PreH2 : (addr_aligned idnode ALIGN_SIZE )) (PreH3 : (id >= 0)) (PreH4 : (idnode <> 0)) (PreH5 : (mutex = 0)) (PreH6 : (idnode = (found.(mutex_addr) ))) (PreH7 : (addr_aligned idnode ALIGN_SIZE )) (PreH8 : ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found)))) (PreH9 : (Crtos_RTrans before current )) (PreH10 : (current_task_running current )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (&((idnode)  # "Mutex" ->ₛ "id")) (msec)) X )
.

Definition KMutexObtain_entail_wit_4_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (found: MutexAbs) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = &((idnode)  # "Mutex" ->ₛ "id"))) (PreH2 : (addr_aligned idnode ALIGN_SIZE )) (PreH3 : (id >= 0)) (PreH4 : (idnode <> 0)) (PreH5 : (mutex = 0)) (PreH6 : (idnode = (found.(mutex_addr) ))) (PreH7 : (addr_aligned idnode ALIGN_SIZE )) (PreH8 : ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found)))) (PreH9 : (Crtos_RTrans before current )) (PreH10 : (current_task_running current )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (&((idnode)  # "Mutex" ->ₛ "id") <> NULL_PTR)
.

Definition KMutexObtain_return_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (current: VarGlobalState) (mutex: Z) (idnode: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X )) (PreH2 : (mutex = idnode)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (mutex) (msec)) X )) (PreH5 : (Crtos_GTrans current current )),
  (OutsideCritical sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after_2 )
.

Definition KMutexObtain_return_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = 0)) (PreH2 : (mutex = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X )) (PreH4 : (Crtos_GTrans current current )),
  (OutsideCritical sg current )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
.

Definition KMutexObtain_return_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (id >= INT_MIN)) (PreH8 : (0 >= INT_MIN)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id < 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (id >= INT_MIN)) (PreH8 : (0 >= INT_MIN)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition KMutexObtain_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z)  (PreH1 : (id >= 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (msec <= INT_MAX)) (PreH4 : (id <= INT_MAX)) (PreH5 : (0 <= INT_MAX)) (PreH6 : (msec >= INT_MIN)) (PreH7 : (id >= INT_MIN)) (PreH8 : (0 >= INT_MIN)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (OutsideCritical sg before )
|--
  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition KMutexObtain_partial_solve_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans before current )) (PreH2 : (current_task_running current )) (PreH3 : (id >= 0)) (PreH4 : (NULL_PTR = 0)) (PreH5 : (msec <= INT_MAX)) (PreH6 : (id <= INT_MAX)) (PreH7 : (0 <= INT_MAX)) (PreH8 : (msec >= INT_MIN)) (PreH9 : (id >= INT_MIN)) (PreH10 : (0 >= INT_MIN)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  “ (Crtos_RTrans before current ) ”
  &&  “ (current_task_running current ) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X ) ”
  &&  (os_inv sg current )
  **  (InsideCritical sg current )
.

Definition KMutexObtain_partial_solve_wit_3_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH2 : (Crtos_RTrans before current )) (PreH3 : (current_task_running current )) (PreH4 : (id >= 0)) (PreH5 : (NULL_PTR = 0)) (PreH6 : (msec <= INT_MAX)) (PreH7 : (id <= INT_MAX)) (PreH8 : (0 <= INT_MAX)) (PreH9 : (msec >= INT_MIN)) (PreH10 : (id >= INT_MIN)) (PreH11 : (0 >= INT_MIN)) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ ((unsigned_last_nbits (id) (16)) < 65536) ”
  &&  “ (0 <= (unsigned_last_nbits (id) (16))) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval <= INT_MAX)) (PreH2 : (retval >= INT_MIN)) (PreH3 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH4 : (Crtos_RTrans before current )) (PreH5 : (current_task_running current )) (PreH6 : (id >= 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (msec <= INT_MAX)) (PreH9 : (id <= INT_MAX)) (PreH10 : (0 <= INT_MAX)) (PreH11 : (msec >= INT_MIN)) (PreH12 : (id >= INT_MIN)) (PreH13 : (0 >= INT_MIN)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= (unsigned_last_nbits (id) (16))) ”
  &&  “ ((unsigned_last_nbits (id) (16)) < 65536) ”
).

Definition KMutexObtain_partial_solve_wit_3_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval <= INT_MAX)) (PreH2 : (retval >= INT_MIN)) (PreH3 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH4 : (Crtos_RTrans before current )) (PreH5 : (current_task_running current )) (PreH6 : (id >= 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (msec <= INT_MAX)) (PreH9 : (id <= INT_MAX)) (PreH10 : (0 <= INT_MAX)) (PreH11 : (msec >= INT_MIN)) (PreH12 : (id >= INT_MIN)) (PreH13 : (0 >= INT_MIN)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ (0 <= (unsigned_last_nbits (id) (16))) ”
.

Definition KMutexObtain_partial_solve_wit_3_pure_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (retval: Z)  (PreH1 : (retval <= INT_MAX)) (PreH2 : (retval >= INT_MIN)) (PreH3 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH4 : (Crtos_RTrans before current )) (PreH5 : (current_task_running current )) (PreH6 : (id >= 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (msec <= INT_MAX)) (PreH9 : (id <= INT_MAX)) (PreH10 : (0 <= INT_MAX)) (PreH11 : (msec >= INT_MIN)) (PreH12 : (id >= INT_MIN)) (PreH13 : (0 >= INT_MIN)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "msec" ) )) # Int  |-> msec)
|--
  “ ((unsigned_last_nbits (id) (16)) < 65536) ”
.

Definition KMutexObtain_partial_solve_wit_3_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState)  (PreH1 : (( &( "k_mutex_id_manager" ) ) <> 0)) (PreH2 : (Crtos_RTrans before current )) (PreH3 : (current_task_running current )) (PreH4 : (id >= 0)) (PreH5 : (NULL_PTR = 0)) (PreH6 : (msec <= INT_MAX)) (PreH7 : (id <= INT_MAX)) (PreH8 : (0 <= INT_MAX)) (PreH9 : (msec >= INT_MIN)) (PreH10 : (id >= INT_MIN)) (PreH11 : (0 >= INT_MIN)) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  “ (0 <= (unsigned_last_nbits (id) (16))) ”
  &&  “ ((unsigned_last_nbits (id) (16)) < 65536) ”
  &&  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ (current_task_running current ) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (msec <= INT_MAX) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (msec >= INT_MIN) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X ) ”
  &&  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
.

Definition KMutexObtain_partial_solve_wit_3 := KMutexObtain_partial_solve_wit_3_pure -> KMutexObtain_partial_solve_wit_3_aux.

Definition KMutexObtain_partial_solve_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (idnode: Z) (mutex: Z)  (PreH1 : (idnode = 0)) (PreH2 : (mutex = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X )) (PreH4 : (Crtos_GTrans current current )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  “ (Crtos_GTrans current current ) ”
  &&  “ (idnode = 0) ”
  &&  “ (mutex = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  “ (Crtos_GTrans current current ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
.

Definition KMutexObtain_partial_solve_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (msec: Z) (current: VarGlobalState) (found: MutexAbs) (idnode: Z) (mutex: Z)  (PreH1 : (id >= 0)) (PreH2 : (idnode <> 0)) (PreH3 : (mutex = 0)) (PreH4 : (idnode = (found.(mutex_addr) ))) (PreH5 : (addr_aligned idnode ALIGN_SIZE )) (PreH6 : ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found)))) (PreH7 : (Crtos_RTrans before current )) (PreH8 : (current_task_running current )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  “ (idnode = idnode) ”
  &&  “ (addr_aligned idnode ALIGN_SIZE ) ”
  &&  “ (id >= 0) ”
  &&  “ (idnode <> 0) ”
  &&  “ (mutex = 0) ”
  &&  “ (idnode = (found.(mutex_addr) )) ”
  &&  “ (addr_aligned idnode ALIGN_SIZE ) ”
  &&  “ ((mutex_delete_find_id ((unsigned_last_nbits (id) (16))) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (found))) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ (current_task_running current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_kmutex_obtain (sg) (id) (msec)) X ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
.

Definition KMutexObtain_partial_solve_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (current: VarGlobalState) (mutex: Z) (idnode: Z)  (PreH1 : (mutex = idnode)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (mutex) (msec)) X )) (PreH4 : (Crtos_GTrans current current )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  “ (Crtos_GTrans current current ) ”
  &&  “ (mutex = idnode) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (mutex) (msec)) X ) ”
  &&  “ (Crtos_GTrans current current ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
.

Definition KMutexObtain_partial_solve_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (msec: Z) (current: VarGlobalState) (mutex: Z) (idnode: Z)  (PreH1 : (mutex = idnode)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (mutex) (msec)) X )) (PreH4 : (Crtos_GTrans current current )),
  (OutsideCritical sg current )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (mutex) (msec)) X ) ”
  &&  “ (mutex = idnode) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) (abs_mutex_obtain (sg) (mutex) (msec)) X ) ”
  &&  “ (Crtos_GTrans current current ) ”
  &&  (OutsideCritical sg current )
.

Definition KMutexObtain_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  (os_inv sg current )
|--
  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
  &&  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  (os_inv sg current )
|--
  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
  &&  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
).

Definition KMutexObtain_which_implies_wit_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  (os_inv sg current )
|--
  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
.

Definition KMutexObtain_which_implies_wit_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  (os_inv sg current )
|--
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((current.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (wand (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((current.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) (os_inv (sg) (current)) )
.

Module Type VC_Correct.


Axiom proof_of_KMutexObtain_safety_wit_1 : KMutexObtain_safety_wit_1.
Axiom proof_of_KMutexObtain_safety_wit_2 : KMutexObtain_safety_wit_2.
Axiom proof_of_KMutexObtain_safety_wit_3 : KMutexObtain_safety_wit_3.
Axiom proof_of_KMutexObtain_safety_wit_4 : KMutexObtain_safety_wit_4.
Axiom proof_of_KMutexObtain_safety_wit_5 : KMutexObtain_safety_wit_5.
Axiom proof_of_KMutexObtain_safety_wit_6 : KMutexObtain_safety_wit_6.
Axiom proof_of_KMutexObtain_safety_wit_7 : KMutexObtain_safety_wit_7.
Axiom proof_of_KMutexObtain_safety_wit_8 : KMutexObtain_safety_wit_8.
Axiom proof_of_KMutexObtain_safety_wit_9 : KMutexObtain_safety_wit_9.
Axiom proof_of_KMutexObtain_safety_wit_10 : KMutexObtain_safety_wit_10.
Axiom proof_of_KMutexObtain_safety_wit_11 : KMutexObtain_safety_wit_11.
Axiom proof_of_KMutexObtain_safety_wit_12 : KMutexObtain_safety_wit_12.
Axiom proof_of_KMutexObtain_safety_wit_13 : KMutexObtain_safety_wit_13.
Axiom proof_of_KMutexObtain_entail_wit_1 : KMutexObtain_entail_wit_1.
Axiom proof_of_KMutexObtain_entail_wit_2 : KMutexObtain_entail_wit_2.
Axiom proof_of_KMutexObtain_entail_wit_3 : KMutexObtain_entail_wit_3.
Axiom proof_of_KMutexObtain_entail_wit_4 : KMutexObtain_entail_wit_4.
Axiom proof_of_KMutexObtain_return_wit_1 : KMutexObtain_return_wit_1.
Axiom proof_of_KMutexObtain_return_wit_2 : KMutexObtain_return_wit_2.
Axiom proof_of_KMutexObtain_return_wit_3 : KMutexObtain_return_wit_3.
Axiom proof_of_KMutexObtain_partial_solve_wit_1 : KMutexObtain_partial_solve_wit_1.
Axiom proof_of_KMutexObtain_partial_solve_wit_2 : KMutexObtain_partial_solve_wit_2.
Axiom proof_of_KMutexObtain_partial_solve_wit_3_pure : KMutexObtain_partial_solve_wit_3_pure.
Axiom proof_of_KMutexObtain_partial_solve_wit_3 : KMutexObtain_partial_solve_wit_3.
Axiom proof_of_KMutexObtain_partial_solve_wit_4 : KMutexObtain_partial_solve_wit_4.
Axiom proof_of_KMutexObtain_partial_solve_wit_5 : KMutexObtain_partial_solve_wit_5.
Axiom proof_of_KMutexObtain_partial_solve_wit_6 : KMutexObtain_partial_solve_wit_6.
Axiom proof_of_KMutexObtain_partial_solve_wit_7 : KMutexObtain_partial_solve_wit_7.
Axiom proof_of_KMutexObtain_which_implies_wit_1 : KMutexObtain_which_implies_wit_1.

End VC_Correct.
