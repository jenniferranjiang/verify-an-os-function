From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.AllocationAddress.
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

(*----- Function _MutexCreate -----*)

Definition _MutexCreate_safety_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |->_)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "mutex" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = allocated)) (PreH2 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.undef_full allocated sizeof( "Mutex" ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = allocated)) (PreH2 : (allocated = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _MutexCreate_safety_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (5 <> (INT_MIN)) ”
.

Definition _MutexCreate_safety_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.undef_full allocated sizeof( "Mutex" ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (5 <> (INT_MIN)) ”
.

Definition _MutexCreate_safety_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.undef_full allocated sizeof( "Mutex" ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (5 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 5) ”
.

Definition _MutexCreate_safety_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (5 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 5) ”
.

Definition _MutexCreate_safety_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.undef_full allocated sizeof( "Mutex" ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH2 : (retval_2 <= INT_MAX)) (PreH3 : (retval_2 >= INT_MIN)) (PreH4 : (retval_3 = (-1))) (PreH5 : (retval <> 0)) (PreH6 : (addr_aligned retval 4 )) (PreH7 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH8 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : (retval <> 0)) (PreH12 : (addr_aligned retval 4 )) (PreH13 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH14 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH15 : (retval <> 0)) (PreH16 : (retval = allocated)) (PreH17 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH2 : (retval_2 <= INT_MAX)) (PreH3 : (retval_2 >= INT_MIN)) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH5 : (retval <> 0)) (PreH6 : (addr_aligned retval 4 )) (PreH7 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH8 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : (retval <> 0)) (PreH12 : (addr_aligned retval 4 )) (PreH13 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH14 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH15 : (retval <> 0)) (PreH16 : (retval = allocated)) (PreH17 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 >= 0)) (PreH2 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH3 : (retval_2 <= INT_MAX)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (retval_3 = (-1))) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ False ”
.

Definition _MutexCreate_safety_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 < 0)) (PreH2 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH3 : (retval_2 <= INT_MAX)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ False ”
.

Definition _MutexCreate_safety_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH2 : (Crtos_GTrans st_lock st_lock )) (PreH3 : (retval_3 < 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (retval_3 = (-1))) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg st_lock )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (5 <> (INT_MIN)) ”
.

Definition _MutexCreate_safety_wit_17 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH2 : (Crtos_GTrans st_lock st_lock )) (PreH3 : (retval_3 < 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (retval_3 = (-1))) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg st_lock )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (5 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 5) ”
.

Definition _MutexCreate_safety_wit_18 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH2 : (retval_3 >= 0)) (PreH3 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH4 : (retval_2 <= INT_MAX)) (PreH5 : (retval_2 >= INT_MIN)) (PreH6 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH7 : (retval <> 0)) (PreH8 : (addr_aligned retval 4 )) (PreH9 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH10 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : (retval <> 0)) (PreH14 : (addr_aligned retval 4 )) (PreH15 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH16 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH17 : (retval <> 0)) (PreH18 : (retval = allocated)) (PreH19 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_node_self_linked &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexCreate_safety_wit_19 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH2 : (retval_3 >= 0)) (PreH3 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH4 : (retval_2 <= INT_MAX)) (PreH5 : (retval_2 >= INT_MIN)) (PreH6 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH7 : (retval <> 0)) (PreH8 : (addr_aligned retval 4 )) (PreH9 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH10 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : (retval <> 0)) (PreH14 : (addr_aligned retval 4 )) (PreH15 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH16 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH17 : (retval <> 0)) (PreH18 : (retval = allocated)) (PreH19 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_node_self_linked &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_safety_wit_20 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH2 : (retval_3 >= 0)) (PreH3 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH4 : (retval_2 <= INT_MAX)) (PreH5 : (retval_2 >= INT_MIN)) (PreH6 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH7 : (retval <> 0)) (PreH8 : (addr_aligned retval 4 )) (PreH9 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH10 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : (retval <> 0)) (PreH14 : (addr_aligned retval 4 )) (PreH15 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH16 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH17 : (retval <> 0)) (PreH18 : (retval = allocated)) (PreH19 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_node_self_linked &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (255 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 255) ”
.

Definition _MutexCreate_safety_wit_21 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH2 : (retval_3 >= 0)) (PreH3 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH4 : (retval_2 <= INT_MAX)) (PreH5 : (retval_2 >= INT_MIN)) (PreH6 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH7 : (retval <> 0)) (PreH8 : (addr_aligned retval 4 )) (PreH9 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH10 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : (retval <> 0)) (PreH14 : (addr_aligned retval 4 )) (PreH15 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH16 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH17 : (retval <> 0)) (PreH18 : (retval = allocated)) (PreH19 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_node_self_linked &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexCreate_entail_wit_1_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 = (-1))) (PreH2 : (retval <> 0)) (PreH3 : (addr_aligned retval 4 )) (PreH4 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH5 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH11 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH12 : (retval <> 0)) (PreH13 : (retval = allocated)) (PreH14 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
|--
  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (retval_3 = (-1)) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <= INT_MAX)) (PreH2 : (retval_2 <= INT_MAX)) (PreH3 : (retval_3 >= INT_MIN)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (retval_3 = (-1))) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  TT && emp 
|--
  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) (-1) ) -> ((0 <= (-1)) /\ ((-1) < 128))) ”
  &&  emp
).

Definition _MutexCreate_entail_wit_1_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <= INT_MAX)) (PreH2 : (retval_2 <= INT_MAX)) (PreH3 : (retval_3 >= INT_MIN)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (retval_3 = (-1))) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) (-1) ) -> ((0 <= (-1)) /\ ((-1) < 128)))
.

Definition _MutexCreate_entail_wit_1_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH2 : (retval <> 0)) (PreH3 : (addr_aligned retval 4 )) (PreH4 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH5 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH11 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH12 : (retval <> 0)) (PreH13 : (retval = allocated)) (PreH14 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
  **  ((( &( "id" ) )) # Int  |-> retval_3)
|--
  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  ((( &( "id" ) )) # Int  |-> retval_3)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <= INT_MAX)) (PreH2 : (retval_2 <= INT_MAX)) (PreH3 : (retval_3 >= INT_MIN)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  TT && emp 
|--
  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  emp
).

Definition _MutexCreate_entail_wit_1_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <= INT_MAX)) (PreH2 : (retval_2 <= INT_MAX)) (PreH3 : (retval_3 >= INT_MIN)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))
.

Definition _MutexCreate_return_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (0 <= retval_3)) (PreH2 : (retval_3 < 128)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval_3)) X )) (PreH4 : (Crtos_GTrans st_lock (replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)) )) (PreH5 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH6 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH7 : (retval_3 >= 0)) (PreH8 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH9 : (retval_2 <= INT_MAX)) (PreH10 : (retval_2 >= INT_MIN)) (PreH11 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH15 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH16 : (Crtos_RTrans before st_lock )) (PreH17 : (current_task_running st_lock )) (PreH18 : (retval <> 0)) (PreH19 : (addr_aligned retval 4 )) (PreH20 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH21 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH22 : (retval <> 0)) (PreH23 : (retval = allocated)) (PreH24 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg (replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)) )
|--
  (EX (after: VarGlobalState) ,
  “ (retval_3 = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval_3)) X ) ”
  &&  (OutsideCritical sg after ))
  ||
  (EX (after_2: VarGlobalState) ,
  “ (0 <= retval_3) ”
  &&  “ (retval_3 < 128) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval_3)) X ) ”
  &&  (OutsideCritical sg after_2 ))
.

Definition _MutexCreate_return_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH2 : (Crtos_GTrans st_lock st_lock )) (PreH3 : (retval_3 < 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (retval_3 = (-1))) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH2 : (Crtos_GTrans st_lock st_lock )) (PreH3 : (retval_3 < 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (retval_3 = (-1))) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  emp
).

Definition _MutexCreate_return_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.undef_full allocated sizeof( "Mutex" ) )
  **  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.undef_full allocated sizeof( "Mutex" ) )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  emp
).

Definition _MutexCreate_return_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-5))) X ) ”
  &&  emp
).

Definition _MutexCreate_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg before )
|--
  “ (0 <= sizeof( "Mutex" )) ”
  &&  “ (sizeof( "Mutex" ) <= UINT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _MutexCreate_partial_solve_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.undef_full allocated sizeof( "Mutex" ) )
  **  (OutsideCritical sg before )
|--
  “ (0 <= sizeof( "Mutex" )) ”
  &&  “ (sizeof( "Mutex" ) <= UINT_MAX) ”
  &&  “ (0 <= 0) ”
  &&  “ (0 <= 127) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (CharArray.undef_full retval sizeof( "Mutex" ) )
  **  (OutsideCritical sg before )
.

Definition _MutexCreate_partial_solve_wit_3_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.full retval sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (addr_aligned retval 4 ) ”
  &&  “ (retval <= (UINT_MAX - sizeof( "Mutex" ) )) ”
  &&  “ (0 < retval) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (retval <> 0)) (PreH4 : (retval = allocated)) (PreH5 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.full retval sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 < retval) ”
  &&  “ (retval <= (UINT_MAX - sizeof( "Mutex" ) )) ”
  &&  “ (addr_aligned retval 4 ) ”
).

Definition _MutexCreate_partial_solve_wit_3_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (retval <> 0)) (PreH4 : (retval = allocated)) (PreH5 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.full retval sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 < retval) ”
.

Definition _MutexCreate_partial_solve_wit_3_pure_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (retval <> 0)) (PreH4 : (retval = allocated)) (PreH5 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.full retval sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (retval <= (UINT_MAX - sizeof( "Mutex" ) )) ”
.

Definition _MutexCreate_partial_solve_wit_3_pure_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (retval <> 0)) (PreH4 : (retval = allocated)) (PreH5 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.full retval sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (addr_aligned retval 4 ) ”
.

Definition _MutexCreate_partial_solve_wit_3_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (CharArray.full retval sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
  **  (OutsideCritical sg before )
|--
  “ (0 < retval) ”
  &&  “ (retval <= (UINT_MAX - sizeof( "Mutex" ) )) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (CharArray.full retval sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
  **  (OutsideCritical sg before )
.

Definition _MutexCreate_partial_solve_wit_3 := _MutexCreate_partial_solve_wit_3_pure -> _MutexCreate_partial_solve_wit_3_aux.

Definition _MutexCreate_partial_solve_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (addr_aligned retval 4 )) (PreH3 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH4 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH5 : (retval <> 0)) (PreH6 : (retval = allocated)) (PreH7 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (MutexZero retval )
  **  (OutsideCritical sg before )
|--
  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (OutsideCritical sg before )
  **  (MutexZero retval )
.

Definition _MutexCreate_partial_solve_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (retval <> 0)) (PreH4 : (addr_aligned retval 4 )) (PreH5 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH6 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH7 : (retval <> 0)) (PreH8 : (retval = allocated)) (PreH9 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (MutexZero retval )
|--
  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (os_inv sg st_lock )
  **  (MutexZero retval )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (addr_aligned retval 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH5 : (Crtos_RTrans before st_lock )) (PreH6 : (current_task_running st_lock )) (PreH7 : (retval <> 0)) (PreH8 : (addr_aligned retval 4 )) (PreH9 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH10 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH11 : (retval <> 0)) (PreH12 : (retval = allocated)) (PreH13 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
|--
  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 < 0)) (PreH2 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH3 : (retval_2 <= INT_MAX)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (retval_3 = (-1))) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
|--
  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval_3 < 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (retval_3 = (-1)) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((retval)  # "Mutex" ->ₛ "id") )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH2 : (Crtos_GTrans st_lock st_lock )) (PreH3 : (retval_3 < 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (retval_3 = (-1))) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (os_inv sg st_lock )
  **  (MutexRaw retval )
  **  (InsideCritical sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  “ (retval_3 < 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (retval_3 = (-1)) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (MutexRaw retval )
.

Definition _MutexCreate_partial_solve_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X )) (PreH2 : (Crtos_GTrans st_lock st_lock )) (PreH3 : (retval_3 < 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (retval_3 = (-1))) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (OutsideCritical sg st_lock )
  **  (MutexRaw retval )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  “ (retval_3 < 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (retval_3 = (-1)) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (MutexRaw retval )
  **  (OutsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 >= 0)) (PreH2 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH3 : (retval_2 <= INT_MAX)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
|--
  “ (retval_3 >= 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (NodeZero &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 >= 0)) (PreH2 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH3 : (retval_2 <= INT_MAX)) (PreH4 : (retval_2 >= INT_MIN)) (PreH5 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH6 : (retval <> 0)) (PreH7 : (addr_aligned retval 4 )) (PreH8 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH9 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH15 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (retval = allocated)) (PreH18 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((&((retval)  # "Mutex" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |->_)
  **  ((&((retval)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |->_)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
|--
  “ (retval_3 >= 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  ((&((retval)  # "Mutex" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |->_)
  **  ((&((retval)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |->_)
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH2 : (retval_3 >= 0)) (PreH3 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH4 : (retval_2 <= INT_MAX)) (PreH5 : (retval_2 >= INT_MIN)) (PreH6 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH7 : (retval <> 0)) (PreH8 : (addr_aligned retval 4 )) (PreH9 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH10 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : (retval <> 0)) (PreH14 : (addr_aligned retval 4 )) (PreH15 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH16 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH17 : (retval <> 0)) (PreH18 : (retval = allocated)) (PreH19 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_node_self_linked &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (InsideCritical sg st_lock )
|--
  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (retval_3 >= 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  ((&((retval)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((retval)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((retval)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  ((&((retval)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (store_node_self_linked &((retval)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((retval)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding retval )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_13_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH2 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH3 : (retval_3 >= 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |-> retval_3)
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((retval)  # "Mutex" ->ₛ "link") (mutex_created (retval) (retval_3)) )
  **  (occupy_dll_node &((retval)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ ((@dll_insert_anchor MutexAbs) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) ( &( "k_mutex_list" ) ) ) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <= INT_MAX)) (PreH2 : (retval_3 >= INT_MIN)) (PreH3 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH4 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH5 : (retval_3 >= 0)) (PreH6 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH7 : (retval_2 <= INT_MAX)) (PreH8 : (retval_2 >= INT_MIN)) (PreH9 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH10 : (retval <> 0)) (PreH11 : (addr_aligned retval 4 )) (PreH12 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH13 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH14 : (Crtos_RTrans before st_lock )) (PreH15 : (current_task_running st_lock )) (PreH16 : (retval <> 0)) (PreH17 : (addr_aligned retval 4 )) (PreH18 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH19 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH20 : (retval <> 0)) (PreH21 : (retval = allocated)) (PreH22 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |-> retval_3)
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((retval)  # "Mutex" ->ₛ "link") (mutex_created (retval) (retval_3)) )
  **  (occupy_dll_node &((retval)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ ((@dll_insert_anchor MutexAbs) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) ( &( "k_mutex_list" ) ) ) ”
).

Definition _MutexCreate_partial_solve_wit_13_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <= INT_MAX)) (PreH2 : (retval_3 >= INT_MIN)) (PreH3 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH4 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH5 : (retval_3 >= 0)) (PreH6 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH7 : (retval_2 <= INT_MAX)) (PreH8 : (retval_2 >= INT_MIN)) (PreH9 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH10 : (retval <> 0)) (PreH11 : (addr_aligned retval 4 )) (PreH12 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH13 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH14 : (Crtos_RTrans before st_lock )) (PreH15 : (current_task_running st_lock )) (PreH16 : (retval <> 0)) (PreH17 : (addr_aligned retval 4 )) (PreH18 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH19 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH20 : (retval <> 0)) (PreH21 : (retval = allocated)) (PreH22 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH23 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((( &( "id" ) )) # Int  |-> retval_3)
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((retval)  # "Mutex" ->ₛ "link") (mutex_created (retval) (retval_3)) )
  **  (occupy_dll_node &((retval)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval_2)
|--
  “ ((@dll_insert_anchor MutexAbs) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) ( &( "k_mutex_list" ) ) ) ”
.

Definition _MutexCreate_partial_solve_wit_13_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH2 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH3 : (retval_3 >= 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((retval)  # "Mutex" ->ₛ "link") (mutex_created (retval) (retval_3)) )
  **  (occupy_dll_node &((retval)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (InsideCritical sg st_lock )
|--
  “ ((@dll_insert_anchor MutexAbs) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) ( &( "k_mutex_list" ) ) ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (retval_3 >= 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((retval)  # "Mutex" ->ₛ "link") (mutex_created (retval) (retval_3)) )
  **  (occupy_dll_node &((retval)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_13 := _MutexCreate_partial_solve_wit_13_pure -> _MutexCreate_partial_solve_wit_13_aux.

Definition _MutexCreate_partial_solve_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH2 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH3 : (retval_3 >= 0)) (PreH4 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH5 : (retval_2 <= INT_MAX)) (PreH6 : (retval_2 >= INT_MIN)) (PreH7 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH8 : (retval <> 0)) (PreH9 : (addr_aligned retval 4 )) (PreH10 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH11 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : (retval <> 0)) (PreH15 : (addr_aligned retval 4 )) (PreH16 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH17 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH18 : (retval <> 0)) (PreH19 : (retval = allocated)) (PreH20 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (retval) (retval_3))) (&((retval)  # "Mutex" ->ₛ "link"))))) )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (retval_3 >= 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (retval_3))) (retval_3) (&((retval)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (retval) (retval_3))) (&((retval)  # "Mutex" ->ₛ "link"))))) )
  **  (InsideCritical sg st_lock )
.

Definition _MutexCreate_partial_solve_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (retval: Z) (allocated: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (0 <= retval_3)) (PreH2 : (retval_3 < 128)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval_3)) X )) (PreH4 : (Crtos_GTrans st_lock (replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)) )) (PreH5 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH6 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH7 : (retval_3 >= 0)) (PreH8 : ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128)))) (PreH9 : (retval_2 <= INT_MAX)) (PreH10 : (retval_2 >= INT_MIN)) (PreH11 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 )) (PreH12 : (retval <> 0)) (PreH13 : (addr_aligned retval 4 )) (PreH14 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH15 : ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH16 : (Crtos_RTrans before st_lock )) (PreH17 : (current_task_running st_lock )) (PreH18 : (retval <> 0)) (PreH19 : (addr_aligned retval 4 )) (PreH20 : (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH21 : (&((retval)  # "Mutex" ->ₛ "link") <> 0)) (PreH22 : (retval <> 0)) (PreH23 : (retval = allocated)) (PreH24 : (valid_malloc_addr allocated sizeof( "Mutex" ) )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )),
  (os_inv sg (replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)) )
  **  (InsideCritical sg st_lock )
|--
  “ (Crtos_GTrans st_lock (replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)) ) ”
  &&  “ (0 <= retval_3) ”
  &&  “ (retval_3 < 128) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval_3)) X ) ”
  &&  “ (Crtos_GTrans st_lock (replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)) ) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (retval_3 >= 0) ”
  &&  “ ((idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) -> ((0 <= retval_3) /\ (retval_3 < 128))) ”
  &&  “ (retval_2 <= INT_MAX) ”
  &&  “ (retval_2 >= INT_MIN) ”
  &&  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) retval_3 ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) retval ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated sizeof( "Mutex" ) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg (replace_mutexes ((mutex_publish (retval) (retval_3) ((st_lock.(os_mutexes) )))) (st_lock)) )
.

Definition _MutexCreate_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (mutex: Z)  (PreH1 : (0 < mutex)) (PreH2 : (mutex <= (UINT_MAX - sizeof( "Mutex" ) ))) (PreH3 : (addr_aligned mutex 4 )),
  (CharArray.full mutex sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
|--
  “ (mutex <> 0) ”
  &&  “ (addr_aligned mutex 4 ) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  (MutexZero mutex )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (mutex: Z)  (PreH1 : (0 < mutex)) (PreH2 : (mutex <= (UINT_MAX - sizeof( "Mutex" ) ))) (PreH3 : (addr_aligned mutex 4 )),
  (CharArray.full mutex sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "link") <> 0) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0) ”
  &&  (MutexZero mutex )
).

Definition _MutexCreate_which_implies_wit_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (mutex: Z)  (PreH1 : (0 < mutex)) (PreH2 : (mutex <= (UINT_MAX - sizeof( "Mutex" ) ))) (PreH3 : (addr_aligned mutex 4 )),
  (CharArray.full mutex sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "link") <> 0) ”
.

Definition _MutexCreate_which_implies_wit_1_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (mutex: Z)  (PreH1 : (0 < mutex)) (PreH2 : (mutex <= (UINT_MAX - sizeof( "Mutex" ) ))) (PreH3 : (addr_aligned mutex 4 )),
  (CharArray.full mutex sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0) ”
.

Definition _MutexCreate_which_implies_wit_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (mutex: Z)  (PreH1 : (0 < mutex)) (PreH2 : (mutex <= (UINT_MAX - sizeof( "Mutex" ) ))) (PreH3 : (addr_aligned mutex 4 )),
  (CharArray.full mutex sizeof( "Mutex" ) ((@repeat_Z Z) (0) (sizeof( "Mutex" ))) )
|--
  (MutexZero mutex )
.

Definition _MutexCreate_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (os_inv sg st_lock )
  **  (MutexZero mutex )
|--
  “ (mutex <> 0) ”
  &&  “ (addr_aligned mutex 4 ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (os_inv sg st_lock )
  **  (MutexZero mutex )
|--
  “ ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ (addr_aligned mutex 4 ) ”
  &&  “ (mutex <> 0) ”
  &&  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
).

Definition _MutexCreate_which_implies_wit_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (os_inv sg st_lock )
  **  (MutexZero mutex )
|--
  “ ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) )) ”
.

Definition _MutexCreate_which_implies_wit_2_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (os_inv sg st_lock )
  **  (MutexZero mutex )
|--
  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
.

Definition _MutexCreate_which_implies_wit_2_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (os_inv sg st_lock )
  **  (MutexZero mutex )
|--
  “ (addr_aligned mutex 4 ) ”
.

Definition _MutexCreate_which_implies_wit_2_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (os_inv sg st_lock )
  **  (MutexZero mutex )
|--
  “ (mutex <> 0) ”
.

Definition _MutexCreate_which_implies_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (os_inv sg st_lock )
  **  (MutexZero mutex )
|--
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
.

Definition _MutexCreate_which_implies_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH4 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  (os_inv sg st_lock )
  **  (MutexRaw mutex )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH4 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  (os_inv sg st_lock )
  **  (MutexRaw mutex )
).

Definition _MutexCreate_which_implies_wit_3_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH4 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
.

Definition _MutexCreate_which_implies_wit_3_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH4 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
.

Definition _MutexCreate_which_implies_wit_3_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "pend_list") <> 0)) (PreH4 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) ))) )
  **  (store_idnode_insert_ready &((mutex)  # "Mutex" ->ₛ "id") )
  **  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  (os_inv sg st_lock )
  **  (MutexRaw mutex )
.

Definition _MutexCreate_which_implies_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
|--
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |->_)
  **  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |->_)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) ,
  (NodeZero &((mutex)  # "Mutex" ->ₛ "pend_list") )
|--
  EX (x: Z)  (x_2: Z) ,
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> x_2)
  **  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |-> x)
).

Definition _MutexCreate_which_implies_wit_5 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (store_node_self_linked &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  “ (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id ) ”
  &&  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "link") (mutex_created (mutex) (id)) )
  **  (occupy_dll_node &((mutex)  # "Mutex" ->ₛ "link") )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (store_node_self_linked &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "link") (mutex_created (mutex) (id)) )
  **  (occupy_dll_node &((mutex)  # "Mutex" ->ₛ "link") )
).

Definition _MutexCreate_which_implies_wit_5_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (&((mutex)  # "Mutex" ->ₛ "link") <> 0)) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> 1)
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  (store_node_self_linked &((mutex)  # "Mutex" ->ₛ "pend_list") )
  **  (NodeZero &((mutex)  # "Mutex" ->ₛ "link") )
  **  (MutexPadding mutex )
|--
  (store_mutex (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "link") (mutex_created (mutex) (id)) )
  **  (occupy_dll_node &((mutex)  # "Mutex" ->ₛ "link") )
.

Definition _MutexCreate_which_implies_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )) (PreH5 : ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (id))) (id) (&((mutex)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (mutex) (id))) (&((mutex)  # "Mutex" ->ₛ "link"))))) )
|--
  “ (0 <= id) ”
  &&  “ (id < 128) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (id)) X ) ”
  &&  “ (Crtos_GTrans st_lock (replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)) ) ”
  &&  (os_inv sg (replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )) (PreH5 : ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (id))) (id) (&((mutex)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (mutex) (id))) (&((mutex)  # "Mutex" ->ₛ "link"))))) )
|--
  “ (Crtos_GTrans st_lock (replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (id)) X ) ”
  &&  “ (id < 128) ”
  &&  “ (0 <= id) ”
  &&  (os_inv sg (replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)) )
).

Definition _MutexCreate_which_implies_wit_6_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )) (PreH5 : ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (id))) (id) (&((mutex)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (mutex) (id))) (&((mutex)  # "Mutex" ->ₛ "link"))))) )
|--
  “ (Crtos_GTrans st_lock (replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)) ) ”
.

Definition _MutexCreate_which_implies_wit_6_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )) (PreH5 : ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (id))) (id) (&((mutex)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (mutex) (id))) (&((mutex)  # "Mutex" ->ₛ "link"))))) )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (id)) X ) ”
.

Definition _MutexCreate_which_implies_wit_6_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )) (PreH5 : ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (id))) (id) (&((mutex)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (mutex) (id))) (&((mutex)  # "Mutex" ->ₛ "link"))))) )
|--
  “ (id < 128) ”
.

Definition _MutexCreate_which_implies_wit_6_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )) (PreH5 : ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (id))) (id) (&((mutex)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (mutex) (id))) (&((mutex)  # "Mutex" ->ₛ "link"))))) )
|--
  “ (0 <= id) ”
.

Definition _MutexCreate_which_implies_wit_6_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (mutex: Z) (id: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (addr_aligned mutex 4 )) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : (idmanager_min_free_id ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((st_lock.(os_mutexes) ))) id )) (PreH5 : ~(((@In Z) mutex ((@map MutexAbs Z) (mutex_addr) ((st_lock.(os_mutexes) ))) ))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_create (sg)) X )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )),
  (mutex_create_frame sg st_lock )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_link (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((idmanager_add ((mutex_manager ((st_lock.(os_mutexes) )))) (id))) (id) (&((mutex)  # "Mutex" ->ₛ "id"))) ( &( "k_mutex_id_manager" ) ) )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@dll_insert_after_dispatch MutexAbs) (( &( "k_mutex_list" ) )) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) ((st_lock.(os_mutexes) )))) (( &( "k_mutex_list" ) )) (((@Build_DL_Node MutexAbs) ((mutex_created (mutex) (id))) (&((mutex)  # "Mutex" ->ₛ "link"))))) )
|--
  (os_inv sg (replace_mutexes ((mutex_publish (mutex) (id) ((st_lock.(os_mutexes) )))) (st_lock)) )
.

Module Type VC_Correct.


Axiom proof_of__MutexCreate_safety_wit_1 : _MutexCreate_safety_wit_1.
Axiom proof_of__MutexCreate_safety_wit_2 : _MutexCreate_safety_wit_2.
Axiom proof_of__MutexCreate_safety_wit_3 : _MutexCreate_safety_wit_3.
Axiom proof_of__MutexCreate_safety_wit_4 : _MutexCreate_safety_wit_4.
Axiom proof_of__MutexCreate_safety_wit_5 : _MutexCreate_safety_wit_5.
Axiom proof_of__MutexCreate_safety_wit_6 : _MutexCreate_safety_wit_6.
Axiom proof_of__MutexCreate_safety_wit_7 : _MutexCreate_safety_wit_7.
Axiom proof_of__MutexCreate_safety_wit_8 : _MutexCreate_safety_wit_8.
Axiom proof_of__MutexCreate_safety_wit_9 : _MutexCreate_safety_wit_9.
Axiom proof_of__MutexCreate_safety_wit_10 : _MutexCreate_safety_wit_10.
Axiom proof_of__MutexCreate_safety_wit_11 : _MutexCreate_safety_wit_11.
Axiom proof_of__MutexCreate_safety_wit_12 : _MutexCreate_safety_wit_12.
Axiom proof_of__MutexCreate_safety_wit_13 : _MutexCreate_safety_wit_13.
Axiom proof_of__MutexCreate_safety_wit_14 : _MutexCreate_safety_wit_14.
Axiom proof_of__MutexCreate_safety_wit_15 : _MutexCreate_safety_wit_15.
Axiom proof_of__MutexCreate_safety_wit_16 : _MutexCreate_safety_wit_16.
Axiom proof_of__MutexCreate_safety_wit_17 : _MutexCreate_safety_wit_17.
Axiom proof_of__MutexCreate_safety_wit_18 : _MutexCreate_safety_wit_18.
Axiom proof_of__MutexCreate_safety_wit_19 : _MutexCreate_safety_wit_19.
Axiom proof_of__MutexCreate_safety_wit_20 : _MutexCreate_safety_wit_20.
Axiom proof_of__MutexCreate_safety_wit_21 : _MutexCreate_safety_wit_21.
Axiom proof_of__MutexCreate_entail_wit_1_1 : _MutexCreate_entail_wit_1_1.
Axiom proof_of__MutexCreate_entail_wit_1_2 : _MutexCreate_entail_wit_1_2.
Axiom proof_of__MutexCreate_return_wit_1 : _MutexCreate_return_wit_1.
Axiom proof_of__MutexCreate_return_wit_2 : _MutexCreate_return_wit_2.
Axiom proof_of__MutexCreate_return_wit_3 : _MutexCreate_return_wit_3.
Axiom proof_of__MutexCreate_return_wit_4 : _MutexCreate_return_wit_4.
Axiom proof_of__MutexCreate_partial_solve_wit_1 : _MutexCreate_partial_solve_wit_1.
Axiom proof_of__MutexCreate_partial_solve_wit_2 : _MutexCreate_partial_solve_wit_2.
Axiom proof_of__MutexCreate_partial_solve_wit_3_pure : _MutexCreate_partial_solve_wit_3_pure.
Axiom proof_of__MutexCreate_partial_solve_wit_3 : _MutexCreate_partial_solve_wit_3.
Axiom proof_of__MutexCreate_partial_solve_wit_4 : _MutexCreate_partial_solve_wit_4.
Axiom proof_of__MutexCreate_partial_solve_wit_5 : _MutexCreate_partial_solve_wit_5.
Axiom proof_of__MutexCreate_partial_solve_wit_6 : _MutexCreate_partial_solve_wit_6.
Axiom proof_of__MutexCreate_partial_solve_wit_7 : _MutexCreate_partial_solve_wit_7.
Axiom proof_of__MutexCreate_partial_solve_wit_8 : _MutexCreate_partial_solve_wit_8.
Axiom proof_of__MutexCreate_partial_solve_wit_9 : _MutexCreate_partial_solve_wit_9.
Axiom proof_of__MutexCreate_partial_solve_wit_10 : _MutexCreate_partial_solve_wit_10.
Axiom proof_of__MutexCreate_partial_solve_wit_11 : _MutexCreate_partial_solve_wit_11.
Axiom proof_of__MutexCreate_partial_solve_wit_12 : _MutexCreate_partial_solve_wit_12.
Axiom proof_of__MutexCreate_partial_solve_wit_13_pure : _MutexCreate_partial_solve_wit_13_pure.
Axiom proof_of__MutexCreate_partial_solve_wit_13 : _MutexCreate_partial_solve_wit_13.
Axiom proof_of__MutexCreate_partial_solve_wit_14 : _MutexCreate_partial_solve_wit_14.
Axiom proof_of__MutexCreate_partial_solve_wit_15 : _MutexCreate_partial_solve_wit_15.
Axiom proof_of__MutexCreate_which_implies_wit_1 : _MutexCreate_which_implies_wit_1.
Axiom proof_of__MutexCreate_which_implies_wit_2 : _MutexCreate_which_implies_wit_2.
Axiom proof_of__MutexCreate_which_implies_wit_3 : _MutexCreate_which_implies_wit_3.
Axiom proof_of__MutexCreate_which_implies_wit_4 : _MutexCreate_which_implies_wit_4.
Axiom proof_of__MutexCreate_which_implies_wit_5 : _MutexCreate_which_implies_wit_5.
Axiom proof_of__MutexCreate_which_implies_wit_6 : _MutexCreate_which_implies_wit_6.

End VC_Correct.
