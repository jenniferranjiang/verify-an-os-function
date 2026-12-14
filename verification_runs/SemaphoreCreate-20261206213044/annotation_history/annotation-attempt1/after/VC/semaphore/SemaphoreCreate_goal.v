From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.common.AllocationAddress.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreCreate.
Require Import CRTOS_Verify.lib.common.CrtosInv CRTOS_Verify.lib.semaphore.SemaphoreInv.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec.
Import IDNode DLL.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.semaphore.SemaphoreCreate_lib.
Local Open Scope sac.

(*----- Function _SemaphoreCreate -----*)

Definition _SemaphoreCreate_safety_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "id" ) )) # Int  |->_)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "sem" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (32 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 32) ”
.

Definition _SemaphoreCreate_safety_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = allocated)) (PreH2 : (valid_malloc_addr allocated 32 )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
  **  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = allocated)) (PreH2 : (allocated = 0)) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _SemaphoreCreate_safety_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (5 <> (INT_MIN)) ”
.

Definition _SemaphoreCreate_safety_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
  **  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (5 <> (INT_MIN)) ”
.

Definition _SemaphoreCreate_safety_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
  **  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (5 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 5) ”
.

Definition _SemaphoreCreate_safety_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (5 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 5) ”
.

Definition _SemaphoreCreate_safety_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
  **  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
  **  ((( &( "sem" ) )) # Ptr  |-> retval)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> 0)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (32 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 32) ”
.

Definition _SemaphoreCreate_safety_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (retval = (-KERROR))) (PreH2 : ((idmanager_first_free_id (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((st_lock.(os_semaphores) ))))) = (@None Z))) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH12 : (id = 0)) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> retval)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH2 : (0 <= val)) (PreH3 : (val <= 65535)) (PreH4 : (sem <> 0)) (PreH5 : (addr_aligned sem 4 )) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH8 : (Crtos_RTrans before st_lock )) (PreH9 : (current_task_running st_lock )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH11 : (id = 0)) (PreH12 : (os_world_wf sg st_lock )) (PreH13 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH14 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> retval)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreCreate_safety_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = (-KERROR))) (PreH11 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  (OutsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
|--
  “ (5 <> (INT_MIN)) ”
.

Definition _SemaphoreCreate_safety_wit_17 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = (-KERROR))) (PreH11 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  (OutsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
|--
  “ (5 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 5) ”
.

Definition _SemaphoreCreate_entail_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  ((( &( "val" ) )) # UShort  |-> val)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  TT && emp 
|--
  “ (val <= 65535) ”
  &&  “ (0 <= val) ”
  &&  emp
).

Definition _SemaphoreCreate_entail_wit_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (val <= 65535)
.

Definition _SemaphoreCreate_entail_wit_1_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (0 <= val)
.

Definition _SemaphoreCreate_entail_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.full retval 32 ((@repeat_Z Z) (0) (32)) )
  **  (OutsideCritical sg before )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (retval <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  “ (&((retval)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((retval)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  (OutsideCritical sg before )
  **  (SemaphoreZero retval )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.full retval 32 ((@repeat_Z Z) (0) (32)) )
  **  (OutsideCritical sg before )
|--
  “ (&((retval)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (&((retval)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (addr_aligned retval 4 ) ”
  &&  (OutsideCritical sg before )
  **  (SemaphoreZero retval )
).

Definition _SemaphoreCreate_entail_wit_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.full retval 32 ((@repeat_Z Z) (0) (32)) )
  **  (OutsideCritical sg before )
|--
  “ (&((retval)  # "Semaphore" ->ₛ "link") <> 0) ”
.

Definition _SemaphoreCreate_entail_wit_2_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.full retval 32 ((@repeat_Z Z) (0) (32)) )
  **  (OutsideCritical sg before )
|--
  “ (&((retval)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
.

Definition _SemaphoreCreate_entail_wit_2_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.full retval 32 ((@repeat_Z Z) (0) (32)) )
  **  (OutsideCritical sg before )
|--
  “ (addr_aligned retval 4 ) ”
.

Definition _SemaphoreCreate_entail_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.full retval 32 ((@repeat_Z Z) (0) (32)) )
  **  (OutsideCritical sg before )
|--
  (OutsideCritical sg before )
  **  (SemaphoreZero retval )
.

Definition _SemaphoreCreate_entail_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (lock: Z)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (id = 0)) (PreH10 : (lock = 0)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreZero sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (id = 0) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (lock: Z)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (id = 0)) (PreH10 : (lock = 0)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreZero sem )
|--
  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
).

Definition _SemaphoreCreate_entail_wit_3_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (lock: Z)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (id = 0)) (PreH10 : (lock = 0)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreZero sem )
|--
  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
.

Definition _SemaphoreCreate_entail_wit_3_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (lock: Z)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (id = 0)) (PreH10 : (lock = 0)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreZero sem )
|--
  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
.

Definition _SemaphoreCreate_entail_wit_3_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (lock: Z)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (id = 0)) (PreH10 : (lock = 0)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreZero sem )
|--
  “ (os_world_wf sg st_lock ) ”
.

Definition _SemaphoreCreate_entail_wit_3_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (lock: Z)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (id = 0)) (PreH10 : (lock = 0)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreZero sem )
|--
  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
.

Definition _SemaphoreCreate_entail_wit_4_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (retval < 0)) (PreH2 : (retval = (-KERROR))) (PreH3 : ((idmanager_first_free_id (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((st_lock.(os_semaphores) ))))) = (@None Z))) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : (sem <> 0)) (PreH7 : (addr_aligned sem 4 )) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH13 : (id = 0)) (PreH14 : (os_world_wf sg st_lock )) (PreH15 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH16 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (retval = (-KERROR)) ”
  &&  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreRaw sem )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (retval < 0)) (PreH4 : (retval = (-KERROR))) (PreH5 : ((idmanager_first_free_id (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((st_lock.(os_semaphores) ))))) = (@None Z))) (PreH6 : (0 <= val)) (PreH7 : (val <= 65535)) (PreH8 : (sem <> 0)) (PreH9 : (addr_aligned sem 4 )) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH11 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH15 : (id = 0)) (PreH16 : (os_world_wf sg st_lock )) (PreH17 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH18 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreRaw sem )
).

Definition _SemaphoreCreate_entail_wit_4_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (retval < 0)) (PreH4 : (retval = (-KERROR))) (PreH5 : ((idmanager_first_free_id (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((st_lock.(os_semaphores) ))))) = (@None Z))) (PreH6 : (0 <= val)) (PreH7 : (val <= 65535)) (PreH8 : (sem <> 0)) (PreH9 : (addr_aligned sem 4 )) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH11 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH15 : (id = 0)) (PreH16 : (os_world_wf sg st_lock )) (PreH17 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH18 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
.

Definition _SemaphoreCreate_entail_wit_4_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (retval < 0)) (PreH4 : (retval = (-KERROR))) (PreH5 : ((idmanager_first_free_id (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((st_lock.(os_semaphores) ))))) = (@None Z))) (PreH6 : (0 <= val)) (PreH7 : (val <= 65535)) (PreH8 : (sem <> 0)) (PreH9 : (addr_aligned sem 4 )) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH11 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH15 : (id = 0)) (PreH16 : (os_world_wf sg st_lock )) (PreH17 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH18 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreRaw sem )
.

Definition _SemaphoreCreate_entail_wit_4_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (retval < 0)) (PreH2 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH12 : (id = 0)) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (retval = (-KERROR)) ”
  &&  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreRaw sem )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (retval < 0)) (PreH4 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH5 : (0 <= val)) (PreH6 : (val <= 65535)) (PreH7 : (sem <> 0)) (PreH8 : (addr_aligned sem 4 )) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH14 : (id = 0)) (PreH15 : (os_world_wf sg st_lock )) (PreH16 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH17 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
  &&  “ (retval = (-KERROR)) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreRaw sem )
).

Definition _SemaphoreCreate_entail_wit_4_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (retval < 0)) (PreH4 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH5 : (0 <= val)) (PreH6 : (val <= 65535)) (PreH7 : (sem <> 0)) (PreH8 : (addr_aligned sem 4 )) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH14 : (id = 0)) (PreH15 : (os_world_wf sg st_lock )) (PreH16 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH17 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
.

Definition _SemaphoreCreate_entail_wit_4_2_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (retval < 0)) (PreH4 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH5 : (0 <= val)) (PreH6 : (val <= 65535)) (PreH7 : (sem <> 0)) (PreH8 : (addr_aligned sem 4 )) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH14 : (id = 0)) (PreH15 : (os_world_wf sg st_lock )) (PreH16 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH17 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (retval = (-KERROR)) ”
.

Definition _SemaphoreCreate_entail_wit_4_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (retval < 0)) (PreH4 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH5 : (0 <= val)) (PreH6 : (val <= 65535)) (PreH7 : (sem <> 0)) (PreH8 : (addr_aligned sem 4 )) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH14 : (id = 0)) (PreH15 : (os_world_wf sg st_lock )) (PreH16 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH17 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreRaw sem )
.

Definition _SemaphoreCreate_entail_wit_5_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (retval >= 0)) (PreH2 : (retval = (-KERROR))) (PreH3 : ((idmanager_first_free_id (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((st_lock.(os_semaphores) ))))) = (@None Z))) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : (sem <> 0)) (PreH7 : (addr_aligned sem 4 )) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH13 : (id = 0)) (PreH14 : (os_world_wf sg st_lock )) (PreH15 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH16 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= retval) ”
  &&  “ (retval < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (SemaphorePadding sem )
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |->_)
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |->_)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (retval >= 0)) (PreH2 : (retval = (-KERROR))) (PreH3 : ((idmanager_first_free_id (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((st_lock.(os_semaphores) ))))) = (@None Z))) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : (sem <> 0)) (PreH7 : (addr_aligned sem 4 )) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH10 : (Crtos_RTrans before st_lock )) (PreH11 : (current_task_running st_lock )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH13 : (id = 0)) (PreH14 : (os_world_wf sg st_lock )) (PreH15 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH16 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  EX (x: Z)  (x_2: Z) ,
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= retval) ”
  &&  “ (retval < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> x_2)
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |-> x)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (SemaphorePadding sem )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
).

Definition _SemaphoreCreate_entail_wit_5_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (retval >= 0)) (PreH2 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH12 : (id = 0)) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= retval) ”
  &&  “ (retval < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (SemaphorePadding sem )
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |->_)
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |->_)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z) (retval: Z)  (PreH1 : (retval >= 0)) (PreH2 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval )) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH12 : (id = 0)) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  EX (x: Z)  (x_2: Z) ,
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= retval) ”
  &&  “ (retval < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) retval ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> x_2)
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |-> x)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (retval))) (retval) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (SemaphorePadding sem )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
).

Definition _SemaphoreCreate_entail_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH2 : (0 <= val)) (PreH3 : (val <= 65535)) (PreH4 : (sem <> 0)) (PreH5 : (addr_aligned sem 4 )) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH8 : (Crtos_RTrans before st_lock )) (PreH9 : (current_task_running st_lock )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH11 : (0 <= id)) (PreH12 : (id < 128)) (PreH13 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH14 : (os_world_wf sg st_lock )) (PreH15 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH16 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_node_self_linked &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (SemaphorePadding sem )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= id) ”
  &&  “ (id < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH2 : (0 <= val)) (PreH3 : (val <= 65535)) (PreH4 : (sem <> 0)) (PreH5 : (addr_aligned sem 4 )) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH8 : (Crtos_RTrans before st_lock )) (PreH9 : (current_task_running st_lock )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH11 : (0 <= id)) (PreH12 : (id < 128)) (PreH13 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH14 : (os_world_wf sg st_lock )) (PreH15 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH16 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_node_self_linked &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (SemaphorePadding sem )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
|--
  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
).

Definition _SemaphoreCreate_entail_wit_6_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH2 : (0 <= val)) (PreH3 : (val <= 65535)) (PreH4 : (sem <> 0)) (PreH5 : (addr_aligned sem 4 )) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH8 : (Crtos_RTrans before st_lock )) (PreH9 : (current_task_running st_lock )) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH11 : (0 <= id)) (PreH12 : (id < 128)) (PreH13 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH14 : (os_world_wf sg st_lock )) (PreH15 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH16 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (store_node_self_linked &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (SemaphorePadding sem )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
|--
  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
.

Definition _SemaphoreCreate_entail_wit_7 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (0 <= id)) (PreH11 : (id < 128)) (PreH12 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@dll_insert_after_dispatch SemaphoreAbs) (( &( "k_sem_list" ) )) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) )))) (( &( "k_sem_list" ) )) (((@Build_DL_Node SemaphoreAbs) ((semaphore_created (sem) (id) (val))) (&((sem)  # "Semaphore" ->ₛ "link"))))) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= id) ”
  &&  “ (id < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  “ (Crtos_GTrans st_lock (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH12 : (0 <= id)) (PreH13 : (id < 128)) (PreH14 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH15 : (os_world_wf sg st_lock )) (PreH16 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH17 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@dll_insert_after_dispatch SemaphoreAbs) (( &( "k_sem_list" ) )) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) )))) (( &( "k_sem_list" ) )) (((@Build_DL_Node SemaphoreAbs) ((semaphore_created (sem) (id) (val))) (&((sem)  # "Semaphore" ->ₛ "link"))))) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
|--
  “ (Crtos_GTrans st_lock (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )
).

Definition _SemaphoreCreate_entail_wit_7_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH12 : (0 <= id)) (PreH13 : (id < 128)) (PreH14 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH15 : (os_world_wf sg st_lock )) (PreH16 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH17 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@dll_insert_after_dispatch SemaphoreAbs) (( &( "k_sem_list" ) )) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) )))) (( &( "k_sem_list" ) )) (((@Build_DL_Node SemaphoreAbs) ((semaphore_created (sem) (id) (val))) (&((sem)  # "Semaphore" ->ₛ "link"))))) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
|--
  “ (Crtos_GTrans st_lock (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) ) ”
.

Definition _SemaphoreCreate_entail_wit_7_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH3 : (0 <= val)) (PreH4 : (val <= 65535)) (PreH5 : (sem <> 0)) (PreH6 : (addr_aligned sem 4 )) (PreH7 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH8 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH12 : (0 <= id)) (PreH13 : (id < 128)) (PreH14 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH15 : (os_world_wf sg st_lock )) (PreH16 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH17 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@dll_insert_after_dispatch SemaphoreAbs) (( &( "k_sem_list" ) )) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) )))) (( &( "k_sem_list" ) )) (((@Build_DL_Node SemaphoreAbs) ((semaphore_created (sem) (id) (val))) (&((sem)  # "Semaphore" ->ₛ "link"))))) )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
|--
  (InsideCritical sg st_lock )
  **  (os_inv sg (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )
.

Definition _SemaphoreCreate_return_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (0 <= id)) (PreH11 : (id < 128)) (PreH12 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH13 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))) (PreH14 : (Crtos_GTrans st_lock (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )),
  (OutsideCritical sg (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )
|--
  (EX (after: VarGlobalState) ,
  “ (id = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  (OutsideCritical sg after ))
  ||
  (EX (after_2: VarGlobalState) ,
  “ (0 <= id) ”
  &&  “ (id < 128) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (id)) X ) ”
  &&  (OutsideCritical sg after_2 ))
.

Definition _SemaphoreCreate_return_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = (-KERROR))) (PreH11 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  (OutsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = (-KERROR))) (PreH11 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  emp
).

Definition _SemaphoreCreate_return_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
  **  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  emp
).

Definition _SemaphoreCreate_return_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = allocated)) (PreH3 : (allocated = 0)) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((-5) = (-NOMEMORY)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-NOMEMORY))) X ) ”
  &&  emp
).

Definition _SemaphoreCreate_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (OutsideCritical sg before )
|--
  “ (0 <= 32) ”
  &&  “ (32 <= UINT_MAX) ”
  &&  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _SemaphoreCreate_partial_solve_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (retval: Z) (allocated: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = allocated)) (PreH3 : (valid_malloc_addr allocated 32 )) (PreH4 : (0 <= val)) (PreH5 : (val <= 65535)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (CharArray.undef_full allocated 32 )
  **  (OutsideCritical sg before )
|--
  “ (0 <= 32) ”
  &&  “ (32 <= UINT_MAX) ”
  &&  “ (0 <= 0) ”
  &&  “ (0 <= 127) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = allocated) ”
  &&  “ (valid_malloc_addr allocated 32 ) ”
  &&  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  (CharArray.undef_full retval 32 )
  **  (OutsideCritical sg before )
.

Definition _SemaphoreCreate_partial_solve_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (sem: Z) (id: Z) (lock: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (id = 0)) (PreH8 : (lock = 0)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )),
  (OutsideCritical sg before )
  **  (SemaphoreZero sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (id = 0) ”
  &&  “ (lock = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  (OutsideCritical sg before )
  **  (SemaphoreZero sem )
.

Definition _SemaphoreCreate_partial_solve_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = 0)) (PreH11 : (os_world_wf sg st_lock )) (PreH12 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH13 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (id = 0) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (store_idnode_insert_ready &((sem)  # "Semaphore" ->ₛ "id") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> 0)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "pend_list") )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
  **  (SemaphorePadding sem )
.

Definition _SemaphoreCreate_partial_solve_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = (-KERROR))) (PreH11 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
  **  (SemaphoreRaw sem )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (id = (-KERROR)) ”
  &&  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
  &&  (SemaphoreRaw sem )
  **  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
.

Definition _SemaphoreCreate_partial_solve_wit_6_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = (-KERROR))) (PreH11 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : (id <= INT_MAX)) (PreH2 : (saved_lock <= INT_MAX)) (PreH3 : (id >= INT_MIN)) (PreH4 : (saved_lock >= INT_MIN)) (PreH5 : (0 <= val)) (PreH6 : (val <= 65535)) (PreH7 : (sem <> 0)) (PreH8 : (addr_aligned sem 4 )) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH14 : (id = (-KERROR))) (PreH15 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
).

Definition _SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : (id <= INT_MAX)) (PreH2 : (saved_lock <= INT_MAX)) (PreH3 : (id >= INT_MIN)) (PreH4 : (saved_lock >= INT_MIN)) (PreH5 : (0 <= val)) (PreH6 : (val <= 65535)) (PreH7 : (sem <> 0)) (PreH8 : (addr_aligned sem 4 )) (PreH9 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH10 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH14 : (id = (-KERROR))) (PreH15 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
.

Definition _SemaphoreCreate_partial_solve_wit_6_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (id = (-KERROR))) (PreH11 : (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (id = (-KERROR)) ”
  &&  “ (idmanager_full ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
.

Definition _SemaphoreCreate_partial_solve_wit_6 := _SemaphoreCreate_partial_solve_wit_6_pure -> _SemaphoreCreate_partial_solve_wit_6_aux.

Definition _SemaphoreCreate_partial_solve_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (0 <= id)) (PreH11 : (id < 128)) (PreH12 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (SemaphorePadding sem )
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |->_)
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |->_)
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
|--
  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= id) ”
  &&  “ (id < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_prev")) # Ptr  |->_)
  **  ((&((sem)  # "Semaphore" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |->_)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  ((&((sem)  # "Semaphore" ->ₛ "value")) # UShort  |-> val)
  **  (SemaphorePadding sem )
  **  (NodeZero &((sem)  # "Semaphore" ->ₛ "link") )
.

Definition _SemaphoreCreate_partial_solve_wit_8_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (0 <= id)) (PreH11 : (id < 128)) (PreH12 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
|--
  “ ((@dll_insert_anchor SemaphoreAbs) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) ( &( "k_sem_list" ) ) ) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (saved_lock <= INT_MAX)) (PreH4 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (saved_lock >= INT_MIN)) (PreH7 : (0 <= val)) (PreH8 : (val <= 65535)) (PreH9 : (sem <> 0)) (PreH10 : (addr_aligned sem 4 )) (PreH11 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH12 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH13 : (Crtos_RTrans before st_lock )) (PreH14 : (current_task_running st_lock )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH16 : (0 <= id)) (PreH17 : (id < 128)) (PreH18 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH19 : (os_world_wf sg st_lock )) (PreH20 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH21 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
|--
  “ ((@dll_insert_anchor SemaphoreAbs) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) ( &( "k_sem_list" ) ) ) ”
).

Definition _SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (saved_lock: Z) (sem: Z) (id: Z)  (PreH1 : ((service_id ((st_lock.(os_recycle) ))) <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (saved_lock <= INT_MAX)) (PreH4 : ((service_id ((st_lock.(os_recycle) ))) >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (saved_lock >= INT_MIN)) (PreH7 : (0 <= val)) (PreH8 : (val <= 65535)) (PreH9 : (sem <> 0)) (PreH10 : (addr_aligned sem 4 )) (PreH11 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH12 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH13 : (Crtos_RTrans before st_lock )) (PreH14 : (current_task_running st_lock )) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH16 : (0 <= id)) (PreH17 : (id < 128)) (PreH18 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH19 : (os_world_wf sg st_lock )) (PreH20 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH21 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "val" ) )) # UShort  |-> val)
  **  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
|--
  “ ((@dll_insert_anchor SemaphoreAbs) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) ( &( "k_sem_list" ) ) ) ”
.

Definition _SemaphoreCreate_partial_solve_wit_8_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (0 <= id)) (PreH11 : (id < 128)) (PreH12 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH13 : (os_world_wf sg st_lock )) (PreH14 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH15 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))),
  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
|--
  “ ((@dll_insert_anchor SemaphoreAbs) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) ( &( "k_sem_list" ) ) ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= id) ”
  &&  “ (id < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id ) ”
  &&  “ (os_world_wf sg st_lock ) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) ((st_lock.(os_semaphores) ))) )
  **  (store_semaphore (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "link") (semaphore_created (sem) (id) (val)) )
  **  (occupy_dll_node &((sem)  # "Semaphore" ->ₛ "link") )
  **  (InsideCritical sg st_lock )
  **  (task_inv sg st_lock )
  **  (tick_inv sg st_lock )
  **  (delay_inv sg st_lock )
  **  (assign_inv sg st_lock )
  **  (store_prio_lookup_table )
  **  (store_zombie_queue ((st_lock.(os_tasks) ).(task_desc_map) ) (sg.(os_zombie_head) ) (st_lock.(zombie_queue) ) )
  **  (((sg.(os_recycler_slot) )) # Int  |-> (service_id ((st_lock.(os_recycle) ))))
  **  (IntArray.full (sg.(os_idle_array) ) CORE_COUNT ((@map ServiceSlotAbs Z) (service_id) ((st_lock.(os_idle) ))) )
  **  (mutex_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_mutex_stable) ) (st_lock.(os_mutexes) ) )
  **  (dataqueue_inv (st_lock.(os_semaphores) ) (st_lock.(os_dataqueues) ) )
  **  (event_inv (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) (sg.(os_event_stable) ) (st_lock.(os_events) ) )
  **  (isrmanager_inv (sg.(os_isr_stable) ) (st_lock.(os_isr) ) )
  **  (exstatus_inv sg st_lock )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_link (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((idmanager_add ((semaphore_manager ((st_lock.(os_semaphores) )))) (id))) (id) (&((sem)  # "Semaphore" ->ₛ "id"))) ( &( "k_sem_id_manager" ) ) )
.

Definition _SemaphoreCreate_partial_solve_wit_8 := _SemaphoreCreate_partial_solve_wit_8_pure -> _SemaphoreCreate_partial_solve_wit_8_aux.

Definition _SemaphoreCreate_partial_solve_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (val: Z) (st_lock: VarGlobalState) (sem: Z) (id: Z)  (PreH1 : (0 <= val)) (PreH2 : (val <= 65535)) (PreH3 : (sem <> 0)) (PreH4 : (addr_aligned sem 4 )) (PreH5 : (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0)) (PreH6 : (&((sem)  # "Semaphore" ->ₛ "link") <> 0)) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X )) (PreH10 : (0 <= id)) (PreH11 : (id < 128)) (PreH12 : (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id )) (PreH13 : ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) ))) (PreH14 : (Crtos_GTrans st_lock (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )),
  (InsideCritical sg st_lock )
  **  (os_inv sg (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )
|--
  “ (Crtos_GTrans st_lock (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) ) ”
  &&  “ (0 <= val) ”
  &&  “ (val <= 65535) ”
  &&  “ (sem <> 0) ”
  &&  “ (addr_aligned sem 4 ) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "pend_list") <> 0) ”
  &&  “ (&((sem)  # "Semaphore" ->ₛ "link") <> 0) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_semaphore_create (sg) (val)) X ) ”
  &&  “ (0 <= id) ”
  &&  “ (id < 128) ”
  &&  “ (idmanager_min_free_id ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) id ) ”
  &&  “ ~(((@In Z) sem ((@map SemaphoreAbs Z) (semaphore_addr) ((st_lock.(os_semaphores) ))) )) ”
  &&  “ (Crtos_GTrans st_lock (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg (replace_semaphores ((semaphore_publish (sem) (id) (val) ((st_lock.(os_semaphores) )))) (st_lock)) )
.

Module Type VC_Correct.


Axiom proof_of__SemaphoreCreate_safety_wit_1 : _SemaphoreCreate_safety_wit_1.
Axiom proof_of__SemaphoreCreate_safety_wit_2 : _SemaphoreCreate_safety_wit_2.
Axiom proof_of__SemaphoreCreate_safety_wit_3 : _SemaphoreCreate_safety_wit_3.
Axiom proof_of__SemaphoreCreate_safety_wit_4 : _SemaphoreCreate_safety_wit_4.
Axiom proof_of__SemaphoreCreate_safety_wit_5 : _SemaphoreCreate_safety_wit_5.
Axiom proof_of__SemaphoreCreate_safety_wit_6 : _SemaphoreCreate_safety_wit_6.
Axiom proof_of__SemaphoreCreate_safety_wit_7 : _SemaphoreCreate_safety_wit_7.
Axiom proof_of__SemaphoreCreate_safety_wit_8 : _SemaphoreCreate_safety_wit_8.
Axiom proof_of__SemaphoreCreate_safety_wit_9 : _SemaphoreCreate_safety_wit_9.
Axiom proof_of__SemaphoreCreate_safety_wit_10 : _SemaphoreCreate_safety_wit_10.
Axiom proof_of__SemaphoreCreate_safety_wit_11 : _SemaphoreCreate_safety_wit_11.
Axiom proof_of__SemaphoreCreate_safety_wit_12 : _SemaphoreCreate_safety_wit_12.
Axiom proof_of__SemaphoreCreate_safety_wit_13 : _SemaphoreCreate_safety_wit_13.
Axiom proof_of__SemaphoreCreate_safety_wit_14 : _SemaphoreCreate_safety_wit_14.
Axiom proof_of__SemaphoreCreate_safety_wit_15 : _SemaphoreCreate_safety_wit_15.
Axiom proof_of__SemaphoreCreate_safety_wit_16 : _SemaphoreCreate_safety_wit_16.
Axiom proof_of__SemaphoreCreate_safety_wit_17 : _SemaphoreCreate_safety_wit_17.
Axiom proof_of__SemaphoreCreate_entail_wit_1 : _SemaphoreCreate_entail_wit_1.
Axiom proof_of__SemaphoreCreate_entail_wit_2 : _SemaphoreCreate_entail_wit_2.
Axiom proof_of__SemaphoreCreate_entail_wit_3 : _SemaphoreCreate_entail_wit_3.
Axiom proof_of__SemaphoreCreate_entail_wit_4_1 : _SemaphoreCreate_entail_wit_4_1.
Axiom proof_of__SemaphoreCreate_entail_wit_4_2 : _SemaphoreCreate_entail_wit_4_2.
Axiom proof_of__SemaphoreCreate_entail_wit_5_1 : _SemaphoreCreate_entail_wit_5_1.
Axiom proof_of__SemaphoreCreate_entail_wit_5_2 : _SemaphoreCreate_entail_wit_5_2.
Axiom proof_of__SemaphoreCreate_entail_wit_6 : _SemaphoreCreate_entail_wit_6.
Axiom proof_of__SemaphoreCreate_entail_wit_7 : _SemaphoreCreate_entail_wit_7.
Axiom proof_of__SemaphoreCreate_return_wit_1 : _SemaphoreCreate_return_wit_1.
Axiom proof_of__SemaphoreCreate_return_wit_2 : _SemaphoreCreate_return_wit_2.
Axiom proof_of__SemaphoreCreate_return_wit_3 : _SemaphoreCreate_return_wit_3.
Axiom proof_of__SemaphoreCreate_return_wit_4 : _SemaphoreCreate_return_wit_4.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_1 : _SemaphoreCreate_partial_solve_wit_1.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_2 : _SemaphoreCreate_partial_solve_wit_2.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_3 : _SemaphoreCreate_partial_solve_wit_3.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_4 : _SemaphoreCreate_partial_solve_wit_4.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_5 : _SemaphoreCreate_partial_solve_wit_5.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_6_pure : _SemaphoreCreate_partial_solve_wit_6_pure.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_6 : _SemaphoreCreate_partial_solve_wit_6.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_7 : _SemaphoreCreate_partial_solve_wit_7.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_8_pure : _SemaphoreCreate_partial_solve_wit_8_pure.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_8 : _SemaphoreCreate_partial_solve_wit_8.
Axiom proof_of__SemaphoreCreate_partial_solve_wit_9 : _SemaphoreCreate_partial_solve_wit_9.

End VC_Correct.
