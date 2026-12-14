From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.semaphore.SemaphoreDelete_lib.
Local Open Scope sac.

(*----- Function _SemaphoreDelete -----*)

Definition _SemaphoreDelete_safety_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (id <= INT_MAX)) (PreH3 : (id >= INT_MIN)) (PreH4 : ((INT_MIN) <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "resched" ) )) # Int  |->_)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreDelete_safety_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (id <= INT_MAX)) (PreH3 : (id >= INT_MIN)) (PreH4 : ((INT_MIN) <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreDelete_safety_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (id <= INT_MAX)) (PreH3 : (id >= INT_MIN)) (PreH4 : ((INT_MIN) <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "sem" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreDelete_safety_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (id <= INT_MAX)) (PreH3 : (id >= INT_MIN)) (PreH4 : ((INT_MIN) <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "idnode" ) )) # Ptr  |->_)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreDelete_safety_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (id <= INT_MAX)) (PreH3 : (id >= INT_MIN)) (PreH4 : ((INT_MIN) <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreDelete_safety_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id >= 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (id <= INT_MAX)) (PreH4 : (id >= INT_MIN)) (PreH5 : ((INT_MIN) <= id)) (PreH6 : (id <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (65535 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 65535) ”
.

Definition _SemaphoreDelete_safety_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (( &( "k_sem_id_manager" ) ) = 0)) (PreH2 : (retval_2 = NULL_PTR)) (PreH3 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH4 : (semaphore_delete_unreferenced id st_lock )) (PreH5 : (Crtos_RTrans before st_lock )) (PreH6 : (current_task_running st_lock )) (PreH7 : (id <= 65535)) (PreH8 : (id >= 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (id <= INT_MAX)) (PreH11 : (id >= INT_MIN)) (PreH12 : ((INT_MIN) <= id)) (PreH13 : (id <= INT_MAX)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  ((( &( "idnode" ) )) # Ptr  |-> 0)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ False ”
.

Definition _SemaphoreDelete_safety_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH2 : (retval_2 = NULL_PTR)) (PreH3 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = false)) (PreH4 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH5 : (semaphore_delete_unreferenced id st_lock )) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )) (PreH8 : (id <= 65535)) (PreH9 : (id >= 0)) (PreH10 : (NULL_PTR = 0)) (PreH11 : (id <= INT_MAX)) (PreH12 : (id >= INT_MIN)) (PreH13 : ((INT_MIN) <= id)) (PreH14 : (id <= INT_MAX)) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreDelete_safety_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH2 : (retval_2 <> 0)) (PreH3 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH4 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH5 : (semaphore_delete_unreferenced id st_lock )) (PreH6 : (Crtos_RTrans before st_lock )) (PreH7 : (current_task_running st_lock )) (PreH8 : (id <= 65535)) (PreH9 : (id >= 0)) (PreH10 : (NULL_PTR = 0)) (PreH11 : (id <= INT_MAX)) (PreH12 : (id >= INT_MIN)) (PreH13 : ((INT_MIN) <= id)) (PreH14 : (id <= INT_MAX)) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval_2 id )
  **  (delete_manager_frame sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _SemaphoreDelete_safety_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval_2 = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = false)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ False ”
.

Definition _SemaphoreDelete_safety_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval_2 <> 0)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval_2 id )
  **  (delete_manager_frame sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  (InsideCritical sg st_lock )
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  ((( &( "sem" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ False ”
.

Definition _SemaphoreDelete_safety_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z)  (PreH1 : (retval_4 <> 0)) (PreH2 : (retval_4 = 0)) (PreH3 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (retval_3 = (original.(semaphore_addr) ))) (PreH6 : (retval_2 = &((retval_3)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : ((original.(semaphore_id) ) = id)) (PreH9 : (retval_2 = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH10 : ((original.(semaphore_addr) ) <> 0)) (PreH11 : (retval_2 <> 0)) (PreH12 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH13 : (retval_2 <> 0)) (PreH14 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (semaphore_delete_unreferenced id st_lock )) (PreH17 : (Crtos_RTrans before st_lock )) (PreH18 : (current_task_running st_lock )) (PreH19 : (id <= 65535)) (PreH20 : (id >= 0)) (PreH21 : (NULL_PTR = 0)) (PreH22 : (id <= INT_MAX)) (PreH23 : (id >= INT_MIN)) (PreH24 : ((INT_MIN) <= id)) (PreH25 : (id <= INT_MAX)) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ False ”
.

Definition _SemaphoreDelete_safety_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z)  (PreH1 : (retval_4 = 0)) (PreH2 : (retval_4 = 1)) (PreH3 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (retval_3 = (original.(semaphore_addr) ))) (PreH6 : (retval_2 = &((retval_3)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : ((original.(semaphore_id) ) = id)) (PreH9 : (retval_2 = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH10 : ((original.(semaphore_addr) ) <> 0)) (PreH11 : (retval_2 <> 0)) (PreH12 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH13 : (retval_2 <> 0)) (PreH14 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (semaphore_delete_unreferenced id st_lock )) (PreH17 : (Crtos_RTrans before st_lock )) (PreH18 : (current_task_running st_lock )) (PreH19 : (id <= 65535)) (PreH20 : (id >= 0)) (PreH21 : (NULL_PTR = 0)) (PreH22 : (id <= INT_MAX)) (PreH23 : (id >= INT_MIN)) (PreH24 : ((INT_MIN) <= id)) (PreH25 : (id <= INT_MAX)) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ False ”
.

Definition _SemaphoreDelete_safety_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z)  (PreH1 : (retval_4 = 0)) (PreH2 : (retval_4 = 0)) (PreH3 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (retval_3 = (original.(semaphore_addr) ))) (PreH6 : (retval_2 = &((retval_3)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : ((original.(semaphore_id) ) = id)) (PreH9 : (retval_2 = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH10 : ((original.(semaphore_addr) ) <> 0)) (PreH11 : (retval_2 <> 0)) (PreH12 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH13 : (retval_2 <> 0)) (PreH14 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (semaphore_delete_unreferenced id st_lock )) (PreH17 : (Crtos_RTrans before st_lock )) (PreH18 : (current_task_running st_lock )) (PreH19 : (id <= 65535)) (PreH20 : (id >= 0)) (PreH21 : (NULL_PTR = 0)) (PreH22 : (id <= INT_MAX)) (PreH23 : (id >= INT_MIN)) (PreH24 : ((INT_MIN) <= id)) (PreH25 : (id <= INT_MAX)) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 0)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _SemaphoreDelete_safety_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 1)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched = 0)),
  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  (OutsideCritical sg after )
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> delete_sem_id)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ False ”
.

Definition _SemaphoreDelete_safety_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched <> 0)),
  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  (OutsideCritical sg after )
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> delete_sem_id)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ False ”
.

Definition _SemaphoreDelete_entail_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
.

Definition _SemaphoreDelete_entail_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : ((INT_MIN) <= id)) (PreH2 : (id <= INT_MAX)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  ((( &( "id" ) )) # Int  |-> id)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id <= INT_MAX)) (PreH2 : (id >= INT_MIN)) (PreH3 : ((INT_MIN) <= id)) (PreH4 : (id <= INT_MAX)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition _SemaphoreDelete_entail_wit_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id <= INT_MAX)) (PreH2 : (id >= INT_MIN)) (PreH3 : ((INT_MIN) <= id)) (PreH4 : (id <= INT_MAX)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (NULL_PTR = 0)
.

Definition _SemaphoreDelete_entail_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = false)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ (retval = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = false)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
).

Definition _SemaphoreDelete_entail_wit_3_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = false)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
.

Definition _SemaphoreDelete_entail_wit_3_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = false)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
.

Definition _SemaphoreDelete_entail_wit_3_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval = NULL_PTR)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = false)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
.

Definition _SemaphoreDelete_entail_wit_4_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z) (after: VarGlobalState)  (PreH1 : (retval_4 = KOK)) (PreH2 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock after )) (PreH3 : (semaphore_pending_nodes (original.(semaphore_addr) ) after (@nil (@DL_Node Z)) )) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH6 : (retval_3 = 0)) (PreH7 : (retval_3 = 0)) (PreH8 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH9 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH10 : (retval_2 = (original.(semaphore_addr) ))) (PreH11 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH15 : ((original.(semaphore_addr) ) <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH18 : (retval <> 0)) (PreH19 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH20 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH21 : (semaphore_delete_unreferenced id st_lock )) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : (id <= 65535)) (PreH25 : (id >= 0)) (PreH26 : (NULL_PTR = 0)) (PreH27 : (id <= INT_MAX)) (PreH28 : (id >= INT_MIN)) (PreH29 : ((INT_MIN) <= id)) (PreH30 : (id <= INT_MAX)) (PreH31 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (os_inv sg after )
  **  (InsideCritical sg st_lock )
|--
  EX (drained: VarGlobalState) ,
  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (1 = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg drained )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z) (after: VarGlobalState)  (PreH1 : (retval_4 = KOK)) (PreH2 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock after )) (PreH3 : (semaphore_pending_nodes (original.(semaphore_addr) ) after (@nil (@DL_Node Z)) )) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH6 : (retval_3 = 0)) (PreH7 : (retval_3 = 0)) (PreH8 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH9 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH10 : (retval_2 = (original.(semaphore_addr) ))) (PreH11 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : ((original.(semaphore_id) ) = id)) (PreH14 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH15 : ((original.(semaphore_addr) ) <> 0)) (PreH16 : (retval <> 0)) (PreH17 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH18 : (retval <> 0)) (PreH19 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH20 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH21 : (semaphore_delete_unreferenced id st_lock )) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : (id <= 65535)) (PreH25 : (id >= 0)) (PreH26 : (NULL_PTR = 0)) (PreH27 : (id <= INT_MAX)) (PreH28 : (id >= INT_MIN)) (PreH29 : ((INT_MIN) <= id)) (PreH30 : (id <= INT_MAX)) (PreH31 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  TT && emp 
|--
  EX (drained: VarGlobalState) ,
  “ (0 <= (original.(semaphore_id) )) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (semaphore_delete_unreferenced (original.(semaphore_id) ) after ) ”
  &&  emp
).

Definition _SemaphoreDelete_entail_wit_4_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <> 0)) (PreH2 : (retval_3 = 1)) (PreH3 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (retval_2 = (original.(semaphore_addr) ))) (PreH6 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : ((original.(semaphore_id) ) = id)) (PreH9 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH10 : ((original.(semaphore_addr) ) <> 0)) (PreH11 : (retval <> 0)) (PreH12 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH13 : (retval <> 0)) (PreH14 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (semaphore_delete_unreferenced id st_lock )) (PreH17 : (Crtos_RTrans before st_lock )) (PreH18 : (current_task_running st_lock )) (PreH19 : (id <= 65535)) (PreH20 : (id >= 0)) (PreH21 : (NULL_PTR = 0)) (PreH22 : (id <= INT_MAX)) (PreH23 : (id >= INT_MIN)) (PreH24 : ((INT_MIN) <= id)) (PreH25 : (id <= INT_MAX)) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  (InsideCritical sg st_lock )
|--
  EX (drained: VarGlobalState) ,
  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (0 = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg drained )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 <> 0)) (PreH2 : (retval_3 = 1)) (PreH3 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (retval_2 = (original.(semaphore_addr) ))) (PreH6 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : ((original.(semaphore_id) ) = id)) (PreH9 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH10 : ((original.(semaphore_addr) ) <> 0)) (PreH11 : (retval <> 0)) (PreH12 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH13 : (retval <> 0)) (PreH14 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (semaphore_delete_unreferenced id st_lock )) (PreH17 : (Crtos_RTrans before st_lock )) (PreH18 : (current_task_running st_lock )) (PreH19 : (id <= 65535)) (PreH20 : (id >= 0)) (PreH21 : (NULL_PTR = 0)) (PreH22 : (id <= INT_MAX)) (PreH23 : (id >= INT_MIN)) (PreH24 : ((INT_MIN) <= id)) (PreH25 : (id <= INT_MAX)) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  (InsideCritical sg st_lock )
|--
  EX (drained: VarGlobalState) ,
  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg drained )
).

Definition _SemaphoreDelete_entail_wit_5_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 1)) (PreH24 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 1)) (PreH24 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
).

Definition _SemaphoreDelete_entail_wit_5_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH5 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH6 : (idnode_2 <> 0)) (PreH7 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH10 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH11 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH12 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH13 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH14 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH15 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH16 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH17 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH20 : (0 <= id)) (PreH21 : (id <= INT_MAX)) (PreH22 : (sem = (original.(semaphore_addr) ))) (PreH23 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH24 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH25 : ((original.(semaphore_id) ) = id)) (PreH26 : (resched = 1)) (PreH27 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH28 : (Crtos_RTrans before st_lock )) (PreH29 : (current_task_running st_lock )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH31 : (semaphore_delete_unreferenced id drained )) (PreH32 : (id <= 65535)) (PreH33 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH34 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH5 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH6 : (idnode_2 <> 0)) (PreH7 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH10 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH11 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH12 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH13 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH14 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH15 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH16 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH17 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH20 : (0 <= id)) (PreH21 : (id <= INT_MAX)) (PreH22 : (sem = (original.(semaphore_addr) ))) (PreH23 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH24 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH25 : ((original.(semaphore_id) ) = id)) (PreH26 : (resched = 1)) (PreH27 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH28 : (Crtos_RTrans before st_lock )) (PreH29 : (current_task_running st_lock )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH31 : (semaphore_delete_unreferenced id drained )) (PreH32 : (id <= 65535)) (PreH33 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH34 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
).

Definition _SemaphoreDelete_entail_wit_5_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 0)) (PreH24 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 0)) (PreH24 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
).

Definition _SemaphoreDelete_entail_wit_5_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH5 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH6 : (idnode_2 <> 0)) (PreH7 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH10 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH11 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH12 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH13 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH14 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH15 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH16 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH17 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH20 : (0 <= id)) (PreH21 : (id <= INT_MAX)) (PreH22 : (sem = (original.(semaphore_addr) ))) (PreH23 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH24 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH25 : ((original.(semaphore_id) ) = id)) (PreH26 : (resched = 0)) (PreH27 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH28 : (Crtos_RTrans before st_lock )) (PreH29 : (current_task_running st_lock )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH31 : (semaphore_delete_unreferenced id drained )) (PreH32 : (id <= 65535)) (PreH33 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH34 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH5 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH6 : (idnode_2 <> 0)) (PreH7 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH10 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH11 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH12 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH13 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH14 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH15 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH16 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH17 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH20 : (0 <= id)) (PreH21 : (id <= INT_MAX)) (PreH22 : (sem = (original.(semaphore_addr) ))) (PreH23 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH24 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH25 : ((original.(semaphore_id) ) = id)) (PreH26 : (resched = 0)) (PreH27 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH28 : (Crtos_RTrans before st_lock )) (PreH29 : (current_task_running st_lock )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH31 : (semaphore_delete_unreferenced id drained )) (PreH32 : (id <= 65535)) (PreH33 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH34 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))) )
  **  (store_semaphore (pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") current )
  **  (store_node_self_linked &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link") )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired (original.(semaphore_addr) ) (original.(semaphore_value) ) )
).

Definition _SemaphoreDelete_entail_wit_6_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 1)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched = 0)),
  (OutsideCritical sg after )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  “ (resched = 0) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_entail_wit_6_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched = 0)),
  (OutsideCritical sg after )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  “ (resched = 0) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_entail_wit_7_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 1)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched <> 0)),
  (OutsideCritical sg after )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  “ (resched <> 0) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_entail_wit_7_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched <> 0)),
  (OutsideCritical sg after )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  “ (resched <> 0) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_return_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (resched: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= INT_MAX)) (PreH3 : (resched = 0)) (PreH4 : (sem = 0)) (PreH5 : (idnode = 0)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH7 : (Crtos_GTrans st_lock st_lock )),
  (OutsideCritical sg st_lock )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_return_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id < 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (id <= INT_MAX)) (PreH4 : (id >= INT_MIN)) (PreH5 : ((INT_MIN) <= id)) (PreH6 : (id <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id < 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (id <= INT_MAX)) (PreH4 : (id >= INT_MIN)) (PreH5 : ((INT_MIN) <= id)) (PreH6 : (id <= INT_MAX)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  emp
).

Definition _SemaphoreDelete_return_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id > 65535)) (PreH2 : (id >= 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (id <= INT_MAX)) (PreH5 : (id >= INT_MIN)) (PreH6 : ((INT_MIN) <= id)) (PreH7 : (id <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (OutsideCritical sg before )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id > 65535)) (PreH2 : (id >= 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (id <= INT_MAX)) (PreH5 : (id >= INT_MIN)) (PreH6 : ((INT_MIN) <= id)) (PreH7 : (id <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  emp
).

Definition _SemaphoreDelete_return_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z) (after_2: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH2 : (sem = (original.(semaphore_addr) ))) (PreH3 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH4 : (delete_sem_id = (original.(semaphore_id) ))) (PreH5 : (resched = 1)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH7 : (Crtos_GTrans st_lock after )) (PreH8 : (resched <> 0)),
  (OutsideCritical sg after_2 )
|--
  EX (after_3: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after_3)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (OutsideCritical sg after_3 )
.

Definition _SemaphoreDelete_return_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched = 0)),
  (OutsideCritical sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (OutsideCritical sg after_2 )
.

Definition _SemaphoreDelete_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z)  (PreH1 : (id <= 65535)) (PreH2 : (id >= 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (id <= INT_MAX)) (PreH5 : (id >= INT_MIN)) (PreH6 : ((INT_MIN) <= id)) (PreH7 : (id <= INT_MAX)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (OutsideCritical sg before )
|--
  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _SemaphoreDelete_partial_solve_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState)  (PreH1 : (Crtos_RTrans before st_lock )) (PreH2 : (current_task_running st_lock )) (PreH3 : (id <= 65535)) (PreH4 : (id >= 0)) (PreH5 : (NULL_PTR = 0)) (PreH6 : (id <= INT_MAX)) (PreH7 : (id >= INT_MIN)) (PreH8 : ((INT_MIN) <= id)) (PreH9 : (id <= INT_MAX)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  “ (0 <= id) ”
  &&  “ (id <= 65535) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState)  (PreH1 : (semaphore_delete_unreferenced id st_lock )) (PreH2 : (Crtos_RTrans before st_lock )) (PreH3 : (current_task_running st_lock )) (PreH4 : (id <= 65535)) (PreH5 : (id >= 0)) (PreH6 : (NULL_PTR = 0)) (PreH7 : (id <= INT_MAX)) (PreH8 : (id >= INT_MIN)) (PreH9 : ((INT_MIN) <= id)) (PreH10 : (id <= INT_MAX)) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState)  (PreH1 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH2 : (semaphore_delete_unreferenced id st_lock )) (PreH3 : (Crtos_RTrans before st_lock )) (PreH4 : (current_task_running st_lock )) (PreH5 : (id <= 65535)) (PreH6 : (id >= 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (id <= INT_MAX)) (PreH9 : (id >= INT_MIN)) (PreH10 : ((INT_MIN) <= id)) (PreH11 : (id <= INT_MAX)) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (0 <= id) ”
  &&  “ (id < 65536) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (resched: Z) (sem: Z) (idnode: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= INT_MAX)) (PreH3 : (resched = 0)) (PreH4 : (sem = 0)) (PreH5 : (idnode = 0)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH7 : (Crtos_GTrans st_lock st_lock )),
  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
|--
  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (resched = 0) ”
  &&  “ (sem = 0) ”
  &&  “ (idnode = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (st_lock)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock st_lock ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH3 : (retval <> 0)) (PreH4 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH5 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH6 : (semaphore_delete_unreferenced id st_lock )) (PreH7 : (Crtos_RTrans before st_lock )) (PreH8 : (current_task_running st_lock )) (PreH9 : (id <= 65535)) (PreH10 : (id >= 0)) (PreH11 : (NULL_PTR = 0)) (PreH12 : (id <= INT_MAX)) (PreH13 : (id >= INT_MIN)) (PreH14 : ((INT_MIN) <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval id )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (retval <> 0) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) retval id )
  **  (delete_manager_frame sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_id) ) = id)) (PreH3 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH4 : ((original.(semaphore_addr) ) <> 0)) (PreH5 : (retval <> 0)) (PreH6 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH7 : (retval <> 0)) (PreH8 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH9 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH10 : (semaphore_delete_unreferenced id st_lock )) (PreH11 : (Crtos_RTrans before st_lock )) (PreH12 : (current_task_running st_lock )) (PreH13 : (id <= 65535)) (PreH14 : (id >= 0)) (PreH15 : (NULL_PTR = 0)) (PreH16 : (id <= INT_MAX)) (PreH17 : (id >= INT_MIN)) (PreH18 : ((INT_MIN) <= id)) (PreH19 : (id <= INT_MAX)) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_8 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 = (original.(semaphore_addr) ))) (PreH2 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH3 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH4 : ((original.(semaphore_id) ) = id)) (PreH5 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH6 : ((original.(semaphore_addr) ) <> 0)) (PreH7 : (retval <> 0)) (PreH8 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH9 : (retval <> 0)) (PreH10 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH11 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH12 : (semaphore_delete_unreferenced id st_lock )) (PreH13 : (Crtos_RTrans before st_lock )) (PreH14 : (current_task_running st_lock )) (PreH15 : (id <= 65535)) (PreH16 : (id >= 0)) (PreH17 : (NULL_PTR = 0)) (PreH18 : (id <= INT_MAX)) (PreH19 : (id >= INT_MIN)) (PreH20 : ((INT_MIN) <= id)) (PreH21 : (id <= INT_MAX)) (PreH22 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
  **  ((( &( "sem" ) )) # Ptr  |-> retval_2)
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (retval_2 = (original.(semaphore_addr) )) ”
  &&  “ (retval = &((retval_2)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_9 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (retval_2 = (original.(semaphore_addr) ))) (PreH4 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : ((original.(semaphore_id) ) = id)) (PreH7 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH8 : ((original.(semaphore_addr) ) <> 0)) (PreH9 : (retval <> 0)) (PreH10 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH11 : (retval <> 0)) (PreH12 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH13 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH14 : (semaphore_delete_unreferenced id st_lock )) (PreH15 : (Crtos_RTrans before st_lock )) (PreH16 : (current_task_running st_lock )) (PreH17 : (id <= 65535)) (PreH18 : (id >= 0)) (PreH19 : (NULL_PTR = 0)) (PreH20 : (id <= INT_MAX)) (PreH21 : (id >= INT_MIN)) (PreH22 : ((INT_MIN) <= id)) (PreH23 : (id <= INT_MAX)) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  (InsideCritical sg st_lock )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (retval_2 = (original.(semaphore_addr) )) ”
  &&  “ (retval = &((retval_2)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_10 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : (retval_3 = 0)) (PreH2 : (retval_3 = 0)) (PreH3 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH4 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH5 : (retval_2 = (original.(semaphore_addr) ))) (PreH6 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : ((original.(semaphore_id) ) = id)) (PreH9 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH10 : ((original.(semaphore_addr) ) <> 0)) (PreH11 : (retval <> 0)) (PreH12 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH13 : (retval <> 0)) (PreH14 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (semaphore_delete_unreferenced id st_lock )) (PreH17 : (Crtos_RTrans before st_lock )) (PreH18 : (current_task_running st_lock )) (PreH19 : (id <= 65535)) (PreH20 : (id >= 0)) (PreH21 : (NULL_PTR = 0)) (PreH22 : (id <= INT_MAX)) (PreH23 : (id >= INT_MIN)) (PreH24 : ((INT_MIN) <= id)) (PreH25 : (id <= INT_MAX)) (PreH26 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  (InsideCritical sg st_lock )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (retval_3 = 0) ”
  &&  “ (retval_3 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (retval_2 = (original.(semaphore_addr) )) ”
  &&  “ (retval = &((retval_2)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_11_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH4 : (retval_4 = 0)) (PreH5 : (retval_4 = 0)) (PreH6 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : (retval_3 = (original.(semaphore_addr) ))) (PreH9 : (retval_2 = &((retval_3)  # "Semaphore" ->ₛ "id"))) (PreH10 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH11 : ((original.(semaphore_id) ) = id)) (PreH12 : (retval_2 = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH13 : ((original.(semaphore_addr) ) <> 0)) (PreH14 : (retval_2 <> 0)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (retval_2 <> 0)) (PreH17 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH18 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH19 : (semaphore_delete_unreferenced id st_lock )) (PreH20 : (Crtos_RTrans before st_lock )) (PreH21 : (current_task_running st_lock )) (PreH22 : (id <= 65535)) (PreH23 : (id >= 0)) (PreH24 : (NULL_PTR = 0)) (PreH25 : (id <= INT_MAX)) (PreH26 : (id >= INT_MIN)) (PreH27 : ((INT_MIN) <= id)) (PreH28 : (id <= INT_MAX)) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 1)
|--
  “ (&((retval_3)  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head (retval_3))) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z)  (PreH1 : (1 <= INT_MAX)) (PreH2 : (retval <= INT_MAX)) (PreH3 : (1 >= INT_MIN)) (PreH4 : (retval >= INT_MIN)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH7 : (retval_4 = 0)) (PreH8 : (retval_4 = 0)) (PreH9 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH10 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH11 : (retval_3 = (original.(semaphore_addr) ))) (PreH12 : (retval_2 = &((retval_3)  # "Semaphore" ->ₛ "id"))) (PreH13 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : (retval_2 = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH16 : ((original.(semaphore_addr) ) <> 0)) (PreH17 : (retval_2 <> 0)) (PreH18 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH19 : (retval_2 <> 0)) (PreH20 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH21 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH22 : (semaphore_delete_unreferenced id st_lock )) (PreH23 : (Crtos_RTrans before st_lock )) (PreH24 : (current_task_running st_lock )) (PreH25 : (id <= 65535)) (PreH26 : (id >= 0)) (PreH27 : (NULL_PTR = 0)) (PreH28 : (id <= INT_MAX)) (PreH29 : (id >= INT_MIN)) (PreH30 : ((INT_MIN) <= id)) (PreH31 : (id <= INT_MAX)) (PreH32 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 1)
|--
  “ (&((retval_3)  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head (retval_3))) ”
).

Definition _SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z) (retval_4: Z)  (PreH1 : (1 <= INT_MAX)) (PreH2 : (retval <= INT_MAX)) (PreH3 : (1 >= INT_MIN)) (PreH4 : (retval >= INT_MIN)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH7 : (retval_4 = 0)) (PreH8 : (retval_4 = 0)) (PreH9 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH10 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH11 : (retval_3 = (original.(semaphore_addr) ))) (PreH12 : (retval_2 = &((retval_3)  # "Semaphore" ->ₛ "id"))) (PreH13 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH14 : ((original.(semaphore_id) ) = id)) (PreH15 : (retval_2 = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH16 : ((original.(semaphore_addr) ) <> 0)) (PreH17 : (retval_2 <> 0)) (PreH18 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH19 : (retval_2 <> 0)) (PreH20 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH21 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH22 : (semaphore_delete_unreferenced id st_lock )) (PreH23 : (Crtos_RTrans before st_lock )) (PreH24 : (current_task_running st_lock )) (PreH25 : (id <= 65535)) (PreH26 : (id >= 0)) (PreH27 : (NULL_PTR = 0)) (PreH28 : (id <= INT_MAX)) (PreH29 : (id >= INT_MIN)) (PreH30 : ((INT_MIN) <= id)) (PreH31 : (id <= INT_MAX)) (PreH32 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg st_lock )
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> retval_2)
  **  (InsideCritical sg st_lock )
  **  ((( &( "lock" ) )) # Int  |-> retval)
  **  ((( &( "resched" ) )) # Int  |-> 1)
|--
  “ (&((retval_3)  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head (retval_3))) ”
.

Definition _SemaphoreDelete_partial_solve_wit_11_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (retval: Z) (retval_2: Z) (retval_3: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )) (PreH4 : (retval_3 = 0)) (PreH5 : (retval_3 = 0)) (PreH6 : (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : (retval_2 = (original.(semaphore_addr) ))) (PreH9 : (retval = &((retval_2)  # "Semaphore" ->ₛ "id"))) (PreH10 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH11 : ((original.(semaphore_id) ) = id)) (PreH12 : (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id"))) (PreH13 : ((original.(semaphore_addr) ) <> 0)) (PreH14 : (retval <> 0)) (PreH15 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH16 : (retval <> 0)) (PreH17 : ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true)) (PreH18 : (( &( "k_sem_id_manager" ) ) <> 0)) (PreH19 : (semaphore_delete_unreferenced id st_lock )) (PreH20 : (Crtos_RTrans before st_lock )) (PreH21 : (current_task_running st_lock )) (PreH22 : (id <= 65535)) (PreH23 : (id >= 0)) (PreH24 : (NULL_PTR = 0)) (PreH25 : (id <= INT_MAX)) (PreH26 : (id >= INT_MIN)) (PreH27 : ((INT_MIN) <= id)) (PreH28 : (id <= INT_MAX)) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
|--
  “ (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "pend_list") = (semaphore_pending_head ((original.(semaphore_addr) )))) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  “ (retval_3 = 0) ”
  &&  “ (retval_3 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (retval_2 = (original.(semaphore_addr) )) ”
  &&  “ (retval = &((retval_2)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (retval = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (retval <> 0) ”
  &&  “ ((idmanager_query ((semaphore_manager ((st_lock.(os_semaphores) )))) (id)) = true) ”
  &&  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ (id <= 65535) ”
  &&  “ (id >= 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (id >= INT_MIN) ”
  &&  “ ((INT_MIN) <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  (os_inv sg st_lock )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_11 := _SemaphoreDelete_partial_solve_wit_11_pure -> _SemaphoreDelete_partial_solve_wit_11_aux.

Definition _SemaphoreDelete_partial_solve_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= INT_MAX)) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : ((original.(semaphore_id) ) = id)) (PreH7 : (resched = 0)) (PreH8 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH12 : (semaphore_delete_unreferenced id drained )) (PreH13 : (id <= 65535)) (PreH14 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH15 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  (InsideCritical sg st_lock )
  **  (os_inv sg drained )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg drained )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_13 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= INT_MAX)) (PreH3 : (sem = (original.(semaphore_addr) ))) (PreH4 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : ((original.(semaphore_id) ) = id)) (PreH7 : (resched = 1)) (PreH8 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH9 : (Crtos_RTrans before st_lock )) (PreH10 : (current_task_running st_lock )) (PreH11 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH12 : (semaphore_delete_unreferenced id drained )) (PreH13 : (id <= 65535)) (PreH14 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH15 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> sem)
  **  (InsideCritical sg st_lock )
  **  (os_inv sg drained )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (os_inv sg drained )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (0 <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : ((original.(semaphore_id) ) = id)) (PreH10 : (resched = 0)) (PreH11 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH15 : (semaphore_delete_unreferenced id drained )) (PreH16 : (id <= 65535)) (PreH17 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH18 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained (original.(semaphore_addr) ) (original.(semaphore_id) ) )
  **  (InsideCritical sg st_lock )
|--
  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained (original.(semaphore_addr) ) (original.(semaphore_id) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (0 <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : ((original.(semaphore_id) ) = id)) (PreH10 : (resched = 1)) (PreH11 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH15 : (semaphore_delete_unreferenced id drained )) (PreH16 : (id <= 65535)) (PreH17 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH18 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained (original.(semaphore_addr) ) (original.(semaphore_id) ) )
  **  (InsideCritical sg st_lock )
|--
  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained (original.(semaphore_addr) ) (original.(semaphore_id) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH2 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (0 <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : ((original.(semaphore_id) ) = id)) (PreH10 : (resched = 0)) (PreH11 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH15 : (semaphore_delete_unreferenced id drained )) (PreH16 : (id <= 65535)) (PreH17 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH18 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (os_inv sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (os_inv sg drained )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_17 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH2 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (0 <= id)) (PreH5 : (id <= INT_MAX)) (PreH6 : (sem = (original.(semaphore_addr) ))) (PreH7 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : ((original.(semaphore_id) ) = id)) (PreH10 : (resched = 1)) (PreH11 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH12 : (Crtos_RTrans before st_lock )) (PreH13 : (current_task_running st_lock )) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH15 : (semaphore_delete_unreferenced id drained )) (PreH16 : (id <= 65535)) (PreH17 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH18 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (os_inv sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (os_inv sg drained )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_18_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH5 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH6 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH7 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH8 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH9 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH10 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH11 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH14 : (0 <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : (sem = (original.(semaphore_addr) ))) (PreH17 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : ((original.(semaphore_id) ) = id)) (PreH20 : (resched = 1)) (PreH21 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH25 : (semaphore_delete_unreferenced id drained )) (PreH26 : (id <= 65535)) (PreH27 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH28 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> (original.(semaphore_id) ))
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : (resched <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (saved_lock <= INT_MAX)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (saved_lock >= INT_MIN)) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH9 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH10 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH11 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH12 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH13 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH14 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH15 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH16 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH17 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH18 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH19 : (0 <= id)) (PreH20 : (id <= INT_MAX)) (PreH21 : (sem = (original.(semaphore_addr) ))) (PreH22 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH23 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH24 : ((original.(semaphore_id) ) = id)) (PreH25 : (resched = 1)) (PreH26 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH27 : (Crtos_RTrans before st_lock )) (PreH28 : (current_task_running st_lock )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH30 : (semaphore_delete_unreferenced id drained )) (PreH31 : (id <= 65535)) (PreH32 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH33 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> (original.(semaphore_id) ))
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
).

Definition _SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : (resched <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (saved_lock <= INT_MAX)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (saved_lock >= INT_MIN)) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH9 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH10 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH11 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH12 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH13 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH14 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH15 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH16 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH17 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH18 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH19 : (0 <= id)) (PreH20 : (id <= INT_MAX)) (PreH21 : (sem = (original.(semaphore_addr) ))) (PreH22 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH23 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH24 : ((original.(semaphore_id) ) = id)) (PreH25 : (resched = 1)) (PreH26 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH27 : (Crtos_RTrans before st_lock )) (PreH28 : (current_task_running st_lock )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH30 : (semaphore_delete_unreferenced id drained )) (PreH31 : (id <= 65535)) (PreH32 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH33 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> (original.(semaphore_id) ))
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
.

Definition _SemaphoreDelete_partial_solve_wit_18_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH5 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH6 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH7 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH8 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH9 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH10 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH11 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH14 : (0 <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : (sem = (original.(semaphore_addr) ))) (PreH17 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : ((original.(semaphore_id) ) = id)) (PreH20 : (resched = 1)) (PreH21 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH25 : (semaphore_delete_unreferenced id drained )) (PreH26 : (id <= 65535)) (PreH27 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH28 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_id) )) ”
  &&  “ ((original.(semaphore_id) ) < 65536) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_18 := _SemaphoreDelete_partial_solve_wit_18_pure -> _SemaphoreDelete_partial_solve_wit_18_aux.

Definition _SemaphoreDelete_partial_solve_wit_19_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH5 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH6 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH7 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH8 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH9 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH10 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH11 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH14 : (0 <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : (sem = (original.(semaphore_addr) ))) (PreH17 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : ((original.(semaphore_id) ) = id)) (PreH20 : (resched = 0)) (PreH21 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH25 : (semaphore_delete_unreferenced id drained )) (PreH26 : (id <= 65535)) (PreH27 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH28 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> (original.(semaphore_id) ))
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : (resched <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (saved_lock <= INT_MAX)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (saved_lock >= INT_MIN)) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH9 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH10 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH11 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH12 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH13 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH14 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH15 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH16 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH17 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH18 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH19 : (0 <= id)) (PreH20 : (id <= INT_MAX)) (PreH21 : (sem = (original.(semaphore_addr) ))) (PreH22 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH23 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH24 : ((original.(semaphore_id) ) = id)) (PreH25 : (resched = 0)) (PreH26 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH27 : (Crtos_RTrans before st_lock )) (PreH28 : (current_task_running st_lock )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH30 : (semaphore_delete_unreferenced id drained )) (PreH31 : (id <= 65535)) (PreH32 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH33 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> (original.(semaphore_id) ))
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
).

Definition _SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (saved_lock: Z) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : (resched <= INT_MAX)) (PreH2 : (id <= INT_MAX)) (PreH3 : (saved_lock <= INT_MAX)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (id >= INT_MIN)) (PreH6 : (saved_lock >= INT_MIN)) (PreH7 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH8 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH9 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH10 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH11 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH12 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH13 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH14 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH15 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH16 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH17 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH18 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH19 : (0 <= id)) (PreH20 : (id <= INT_MAX)) (PreH21 : (sem = (original.(semaphore_addr) ))) (PreH22 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH23 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH24 : ((original.(semaphore_id) ) = id)) (PreH25 : (resched = 0)) (PreH26 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH27 : (Crtos_RTrans before st_lock )) (PreH28 : (current_task_running st_lock )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH30 : (semaphore_delete_unreferenced id drained )) (PreH31 : (id <= 65535)) (PreH32 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH33 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  ((( &( "sem" ) )) # Ptr  |-> (original.(semaphore_addr) ))
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  ((( &( "delete_sem_id" ) )) # UShort  |-> (original.(semaphore_id) ))
  **  ((( &( "lock" ) )) # Int  |-> saved_lock)
  **  ((( &( "id" ) )) # Int  |-> id)
  **  ((( &( "idnode" ) )) # Ptr  |-> idnode)
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
.

Definition _SemaphoreDelete_partial_solve_wit_19_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : ((original.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH5 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH6 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH7 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH8 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH9 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH10 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH11 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH14 : (0 <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : (sem = (original.(semaphore_addr) ))) (PreH17 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : ((original.(semaphore_id) ) = id)) (PreH20 : (resched = 0)) (PreH21 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH25 : (semaphore_delete_unreferenced id drained )) (PreH26 : (id <= 65535)) (PreH27 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH28 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  “ (0 <= (original.(semaphore_id) )) ”
  &&  “ ((original.(semaphore_id) ) < 65536) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_19 := _SemaphoreDelete_partial_solve_wit_19_pure -> _SemaphoreDelete_partial_solve_wit_19_aux.

Definition _SemaphoreDelete_partial_solve_wit_20 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH2 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH3 : (idnode_2 <> 0)) (PreH4 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 0)) (PreH24 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 ) ”
  &&  “ (idnode_2 <> 0) ”
  &&  “ (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (delete_manager_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_21 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH2 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH5 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH6 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH7 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH8 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH9 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH10 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH11 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH14 : (0 <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : (sem = (original.(semaphore_addr) ))) (PreH17 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : ((original.(semaphore_id) ) = id)) (PreH20 : (resched = 0)) (PreH21 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH25 : (semaphore_delete_unreferenced id drained )) (PreH26 : (id <= 65535)) (PreH27 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH28 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (delete_manager_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_22 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH2 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH3 : (idnode_2 <> 0)) (PreH4 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 1)) (PreH24 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 ) ”
  &&  “ (idnode_2 <> 0) ”
  &&  “ (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (delete_manager_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_23 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH2 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH3 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH5 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH6 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH7 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH8 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH9 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH10 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH11 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH12 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH13 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH14 : (0 <= id)) (PreH15 : (id <= INT_MAX)) (PreH16 : (sem = (original.(semaphore_addr) ))) (PreH17 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : ((original.(semaphore_id) ) = id)) (PreH20 : (resched = 1)) (PreH21 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH22 : (Crtos_RTrans before st_lock )) (PreH23 : (current_task_running st_lock )) (PreH24 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH25 : (semaphore_delete_unreferenced id drained )) (PreH26 : (id <= 65535)) (PreH27 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH28 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  (delete_manager_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_24 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 1)) (PreH24 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (delete_global_frame sg drained )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_25 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH5 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH6 : (idnode_2 <> 0)) (PreH7 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH10 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH11 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH12 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH13 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH14 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH15 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH16 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH17 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH20 : (0 <= id)) (PreH21 : (id <= INT_MAX)) (PreH22 : (sem = (original.(semaphore_addr) ))) (PreH23 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH24 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH25 : ((original.(semaphore_id) ) = id)) (PreH26 : (resched = 1)) (PreH27 : ((original.(semaphore_pending_addrs) ) <> (@nil Z))) (PreH28 : (Crtos_RTrans before st_lock )) (PreH29 : (current_task_running st_lock )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH31 : (semaphore_delete_unreferenced id drained )) (PreH32 : (id <= 65535)) (PreH33 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH34 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (delete_global_frame sg drained )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 ) ”
  &&  “ (idnode_2 <> 0) ”
  &&  “ (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 1) ”
  &&  “ ((original.(semaphore_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_26 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false)) (PreH5 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH6 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH7 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH8 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH9 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH10 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH11 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH12 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH13 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH14 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH15 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH16 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH17 : (0 <= id)) (PreH18 : (id <= INT_MAX)) (PreH19 : (sem = (original.(semaphore_addr) ))) (PreH20 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH21 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH22 : ((original.(semaphore_id) ) = id)) (PreH23 : (resched = 0)) (PreH24 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH25 : (Crtos_RTrans before st_lock )) (PreH26 : (current_task_running st_lock )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH28 : (semaphore_delete_unreferenced id drained )) (PreH29 : (id <= 65535)) (PreH30 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH31 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (delete_global_frame sg drained )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = false) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_27 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (id: Z) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z) (idnode: Z) (resched: Z) (idnode_2: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH3 : (semaphore_context (sg.(os_semaphore_stable) ) )) (PreH4 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH5 : (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 )) (PreH6 : (idnode_2 <> 0)) (PreH7 : (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0)) (PreH8 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH9 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH10 : (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) )) (PreH11 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH12 : ((current.(semaphore_addr) ) = (original.(semaphore_addr) ))) (PreH13 : ((current.(semaphore_id) ) = (original.(semaphore_id) ))) (PreH14 : ((current.(semaphore_value) ) = (original.(semaphore_value) ))) (PreH15 : ((current.(semaphore_pending_addrs) ) = (@nil Z))) (PreH16 : ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) )) (PreH17 : ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true)) (PreH18 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH19 : (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH20 : (0 <= id)) (PreH21 : (id <= INT_MAX)) (PreH22 : (sem = (original.(semaphore_addr) ))) (PreH23 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH24 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH25 : ((original.(semaphore_id) ) = id)) (PreH26 : (resched = 0)) (PreH27 : ((original.(semaphore_pending_addrs) ) = (@nil Z))) (PreH28 : (Crtos_RTrans before st_lock )) (PreH29 : (current_task_running st_lock )) (PreH30 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )) (PreH31 : (semaphore_delete_unreferenced id drained )) (PreH32 : (id <= 65535)) (PreH33 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH34 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (delete_global_frame sg drained )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ (idmanager_contains ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) (original.(semaphore_id) ) idnode_2 ) ”
  &&  “ (idnode_2 <> 0) ”
  &&  “ (&((idnode_2)  # "IdNode" ->ₛ "link") <> 0) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes (original.(semaphore_addr) ) drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = (original.(semaphore_addr) )) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (semaphore_resume_all_effect (original.(semaphore_addr) ) (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (0 <= id) ”
  &&  “ (id <= INT_MAX) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (resched = 0) ”
  &&  “ ((original.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ (Crtos_RTrans before st_lock ) ”
  &&  “ (current_task_running st_lock ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X ) ”
  &&  “ (semaphore_delete_unreferenced id drained ) ”
  &&  “ (id <= 65535) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
  **  (delete_global_frame sg drained )
  **  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (idmanager_remove (((sg.(os_semaphore_stable) ).(semaphore_manager_stable) )) ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) ( &( "k_sem_id_manager" ) ) )
  **  ((&((idnode_2)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode_2)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode_2)  # "IdNode" ->ₛ "link"))
  **  (InsideCritical sg st_lock )
.

Definition _SemaphoreDelete_partial_solve_wit_28 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 1)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH6 : (Crtos_GTrans st_lock after )),
  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired sem (original.(semaphore_value) ) )
|--
  “ (Crtos_GTrans st_lock after ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired sem (original.(semaphore_value) ) )
.

Definition _SemaphoreDelete_partial_solve_wit_29 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH6 : (Crtos_GTrans st_lock after )),
  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired sem (original.(semaphore_value) ) )
|--
  “ (Crtos_GTrans st_lock after ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (InsideCritical sg st_lock )
  **  (os_inv sg after )
  **  (SemaphoreRetired sem (original.(semaphore_value) ) )
.

Definition _SemaphoreDelete_partial_solve_wit_30 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH6 : (Crtos_GTrans st_lock after )),
  (OutsideCritical sg after )
  **  (SemaphoreRetired sem (original.(semaphore_value) ) )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (SemaphoreRetired sem (original.(semaphore_value) ) )
  **  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_partial_solve_wit_31 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 1)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH6 : (Crtos_GTrans st_lock after )),
  (OutsideCritical sg after )
  **  (SemaphoreRetired sem (original.(semaphore_value) ) )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (SemaphoreRetired sem (original.(semaphore_value) ) )
  **  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_partial_solve_wit_32 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 1)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH6 : (Crtos_GTrans st_lock after )),
  (SemaphoreRaw sem )
  **  (OutsideCritical sg after )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (SemaphoreRaw sem )
  **  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_partial_solve_wit_33 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH6 : (Crtos_GTrans st_lock after )),
  (SemaphoreRaw sem )
  **  (OutsideCritical sg after )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  (SemaphoreRaw sem )
  **  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_partial_solve_wit_34 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) (idnode: Z) (delete_sem_id: Z) (resched: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))) (PreH2 : (idnode = &((sem)  # "Semaphore" ->ₛ "id"))) (PreH3 : (delete_sem_id = (original.(semaphore_id) ))) (PreH4 : (resched = 1)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X )) (PreH6 : (Crtos_GTrans st_lock after )) (PreH7 : (resched <> 0)),
  (OutsideCritical sg after )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (idnode = &((sem)  # "Semaphore" ->ₛ "id")) ”
  &&  “ (delete_sem_id = (original.(semaphore_id) )) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign X ) ”
  &&  “ (Crtos_GTrans st_lock after ) ”
  &&  “ (resched <> 0) ”
  &&  (OutsideCritical sg after )
.

Definition _SemaphoreDelete_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (id: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (Crtos_RTrans before st_lock )) (PreH4 : (current_task_running st_lock )) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (os_inv sg st_lock )
|--
  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  (os_inv sg st_lock )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (id: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (Crtos_RTrans before st_lock )) (PreH4 : (current_task_running st_lock )) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  TT && emp 
|--
  “ (semaphore_delete_unreferenced id st_lock ) ”
  &&  emp
).

Definition _SemaphoreDelete_which_implies_wit_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (st_lock: VarGlobalState) (id: Z)  (PreH1 : (0 <= id)) (PreH2 : (id <= 65535)) (PreH3 : (Crtos_RTrans before st_lock )) (PreH4 : (current_task_running st_lock )) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_semaphore_delete (sg) (id)) X )),
  (semaphore_delete_unreferenced id st_lock )
.

Definition _SemaphoreDelete_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) ,
  (os_inv sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) ,
  (os_inv sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
).

Definition _SemaphoreDelete_which_implies_wit_2_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) ,
  (os_inv sg st_lock )
|--
  “ (( &( "k_sem_id_manager" ) ) <> 0) ”
.

Definition _SemaphoreDelete_which_implies_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) ,
  (os_inv sg st_lock )
|--
  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg st_lock )
.

Definition _SemaphoreDelete_which_implies_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (id: Z) (idnode: Z) ,
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) idnode id )
  **  (delete_manager_frame sg st_lock )
|--
  EX (original: SemaphoreAbs) ,
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  (os_inv sg st_lock )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (id: Z) (idnode: Z) ,
  (store_idmanager_found ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((st_lock.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) idnode id )
  **  (delete_manager_frame sg st_lock )
|--
  EX (original: SemaphoreAbs) ,
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ ((original.(semaphore_id) ) = id) ”
  &&  “ (idnode = &(((original.(semaphore_addr) ))  # "Semaphore" ->ₛ "id")) ”
  &&  “ ((original.(semaphore_addr) ) <> 0) ”
  &&  (os_inv sg st_lock )
).

Definition _SemaphoreDelete_which_implies_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  (os_inv sg st_lock )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock sem (original.(semaphore_pending_addrs) ) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  (os_inv sg st_lock )
|--
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock sem (original.(semaphore_pending_addrs) ) )
).

Definition _SemaphoreDelete_which_implies_wit_4_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  (os_inv sg st_lock )
|--
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock sem (original.(semaphore_pending_addrs) ) )
.

Definition _SemaphoreDelete_which_implies_wit_5 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock sem (original.(semaphore_pending_addrs) ) )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_pending_nodes sem st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  (os_inv sg st_lock )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock sem (original.(semaphore_pending_addrs) ) )
|--
  “ (semaphore_pending_nodes sem st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
  &&  (os_inv sg st_lock )
).

Definition _SemaphoreDelete_which_implies_wit_5_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock sem (original.(semaphore_pending_addrs) ) )
|--
  “ (semaphore_pending_nodes sem st_lock ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) ) ”
.

Definition _SemaphoreDelete_which_implies_wit_5_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))),
  ((@store_dll Z) (pure_suspend_sched_link (((st_lock.(os_tasks) ).(task_desc_map) ))) &((sem)  # "Semaphore" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (sched_link_node) ((original.(semaphore_pending_addrs) ))) )
  **  (delete_pending_restore sg st_lock sem (original.(semaphore_pending_addrs) ) )
|--
  (os_inv sg st_lock )
.

Definition _SemaphoreDelete_which_implies_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )),
  (os_inv sg drained )
|--
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  ((&((sem)  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained sem (original.(semaphore_id) ) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )),
  (os_inv sg drained )
|--
  ((&((sem)  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained sem (original.(semaphore_id) ) )
).

Definition _SemaphoreDelete_which_implies_wit_6_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )),
  (os_inv sg drained )
|--
  ((&((sem)  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained sem (original.(semaphore_id) ) )
.

Definition _SemaphoreDelete_which_implies_wit_7 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))),
  ((&((sem)  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained sem (original.(semaphore_id) ) )
|--
  “ (sem = (original.(semaphore_addr) )) ”
  &&  (os_inv sg drained )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))),
  ((&((sem)  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained sem (original.(semaphore_id) ) )
|--
  (os_inv sg drained )
).

Definition _SemaphoreDelete_which_implies_wit_7_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : (sem = (original.(semaphore_addr) ))),
  ((&((sem)  # "Semaphore" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(semaphore_id) ))
  **  (delete_id_restore sg drained sem (original.(semaphore_id) ) )
|--
  (os_inv sg drained )
.

Definition _SemaphoreDelete_which_implies_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (os_inv sg drained )
|--
  EX (current: SemaphoreAbs)  (prefix: (@list SemaphoreAbs))  (suffix: (@list SemaphoreAbs)) ,
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = sem) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (sem: Z)  (PreH1 : ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) )) (PreH2 : (sem = (original.(semaphore_addr) ))) (PreH3 : (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained )) (PreH4 : (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) )),
  (os_inv sg drained )
|--
  EX (current: SemaphoreAbs)  (prefix: (@list SemaphoreAbs))  (suffix: (@list SemaphoreAbs)) ,
  “ ((@In SemaphoreAbs) original (st_lock.(os_semaphores) ) ) ”
  &&  “ (sem = (original.(semaphore_addr) )) ”
  &&  “ (semaphore_resume_all_effect sem (original.(semaphore_pending_addrs) ) st_lock drained ) ”
  &&  “ (semaphore_pending_nodes sem drained (@nil (@DL_Node Z)) ) ”
  &&  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = sem) ”
  &&  “ ((current.(semaphore_id) ) = (original.(semaphore_id) )) ”
  &&  “ ((current.(semaphore_value) ) = (original.(semaphore_value) )) ”
  &&  “ ((current.(semaphore_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@NoDup Z) ((@map SemaphoreAbs Z) (semaphore_id) ((drained.(os_semaphores) ))) ) ”
  &&  “ ((idmanager_query ((semaphore_manager ((drained.(os_semaphores) )))) ((original.(semaphore_id) ))) = true) ”
  &&  (store_idmanager ((sg.(os_semaphore_stable) ).(semaphore_manager_stable) ) (semaphore_manager ((drained.(os_semaphores) ))) ( &( "k_sem_id_manager" ) ) )
  **  (delete_manager_frame sg drained )
).

Definition _SemaphoreDelete_which_implies_wit_9 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = sem)),
  (delete_manager_frame sg drained )
|--
  “ ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix))))) ”
  &&  “ ((current.(semaphore_addr) ) = sem) ”
  &&  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  (delete_global_frame sg drained )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&((sem)  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = sem)),
  (delete_manager_frame sg drained )
|--
  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
  &&  (delete_global_frame sg drained )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&((sem)  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
).

Definition _SemaphoreDelete_which_implies_wit_9_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = sem)),
  (delete_manager_frame sg drained )
|--
  “ (semaphore_context (sg.(os_semaphore_stable) ) ) ”
.

Definition _SemaphoreDelete_which_implies_wit_9_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (prefix: (@list SemaphoreAbs)) (suffix: (@list SemaphoreAbs)) (sem: Z)  (PreH1 : ((drained.(os_semaphores) ) = ((@app SemaphoreAbs) (prefix) (((@cons SemaphoreAbs) (current) (suffix)))))) (PreH2 : ((current.(semaphore_addr) ) = sem)),
  (delete_manager_frame sg drained )
|--
  (delete_global_frame sg drained )
  **  ((@store_dll SemaphoreAbs) (store_semaphore ((pure_suspend_sched_link (((drained.(os_tasks) ).(task_desc_map) ))))) ( &( "k_sem_list" ) ) ((@app (@DL_Node SemaphoreAbs)) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (prefix))) (((@cons (@DL_Node SemaphoreAbs)) (((@Build_DL_Node SemaphoreAbs) (current) (&((sem)  # "Semaphore" ->ₛ "link")))) (((@map SemaphoreAbs (@DL_Node SemaphoreAbs)) (semaphore_link_node) (suffix)))))) )
.

Definition _SemaphoreDelete_which_implies_wit_10 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) ,
  (SemaphoreRetired sem (original.(semaphore_value) ) )
|--
  (SemaphoreRaw sem )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) ,
  (SemaphoreRetired sem (original.(semaphore_value) ) )
|--
  (SemaphoreRaw sem )
).

Definition _SemaphoreDelete_which_implies_wit_10_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (st_lock: VarGlobalState) (original: SemaphoreAbs) (drained: VarGlobalState) (current: SemaphoreAbs) (after: VarGlobalState) (sem: Z) ,
  (SemaphoreRetired sem (original.(semaphore_value) ) )
|--
  (SemaphoreRaw sem )
.

Module Type VC_Correct.


Axiom proof_of__SemaphoreDelete_safety_wit_1 : _SemaphoreDelete_safety_wit_1.
Axiom proof_of__SemaphoreDelete_safety_wit_2 : _SemaphoreDelete_safety_wit_2.
Axiom proof_of__SemaphoreDelete_safety_wit_3 : _SemaphoreDelete_safety_wit_3.
Axiom proof_of__SemaphoreDelete_safety_wit_4 : _SemaphoreDelete_safety_wit_4.
Axiom proof_of__SemaphoreDelete_safety_wit_5 : _SemaphoreDelete_safety_wit_5.
Axiom proof_of__SemaphoreDelete_safety_wit_6 : _SemaphoreDelete_safety_wit_6.
Axiom proof_of__SemaphoreDelete_safety_wit_7 : _SemaphoreDelete_safety_wit_7.
Axiom proof_of__SemaphoreDelete_safety_wit_8 : _SemaphoreDelete_safety_wit_8.
Axiom proof_of__SemaphoreDelete_safety_wit_9 : _SemaphoreDelete_safety_wit_9.
Axiom proof_of__SemaphoreDelete_safety_wit_10 : _SemaphoreDelete_safety_wit_10.
Axiom proof_of__SemaphoreDelete_safety_wit_11 : _SemaphoreDelete_safety_wit_11.
Axiom proof_of__SemaphoreDelete_safety_wit_12 : _SemaphoreDelete_safety_wit_12.
Axiom proof_of__SemaphoreDelete_safety_wit_13 : _SemaphoreDelete_safety_wit_13.
Axiom proof_of__SemaphoreDelete_safety_wit_14 : _SemaphoreDelete_safety_wit_14.
Axiom proof_of__SemaphoreDelete_safety_wit_15 : _SemaphoreDelete_safety_wit_15.
Axiom proof_of__SemaphoreDelete_safety_wit_16 : _SemaphoreDelete_safety_wit_16.
Axiom proof_of__SemaphoreDelete_entail_wit_1 : _SemaphoreDelete_entail_wit_1.
Axiom proof_of__SemaphoreDelete_entail_wit_2 : _SemaphoreDelete_entail_wit_2.
Axiom proof_of__SemaphoreDelete_entail_wit_3 : _SemaphoreDelete_entail_wit_3.
Axiom proof_of__SemaphoreDelete_entail_wit_4_1 : _SemaphoreDelete_entail_wit_4_1.
Axiom proof_of__SemaphoreDelete_entail_wit_4_2 : _SemaphoreDelete_entail_wit_4_2.
Axiom proof_of__SemaphoreDelete_entail_wit_5_1 : _SemaphoreDelete_entail_wit_5_1.
Axiom proof_of__SemaphoreDelete_entail_wit_5_2 : _SemaphoreDelete_entail_wit_5_2.
Axiom proof_of__SemaphoreDelete_entail_wit_5_3 : _SemaphoreDelete_entail_wit_5_3.
Axiom proof_of__SemaphoreDelete_entail_wit_5_4 : _SemaphoreDelete_entail_wit_5_4.
Axiom proof_of__SemaphoreDelete_entail_wit_6_1 : _SemaphoreDelete_entail_wit_6_1.
Axiom proof_of__SemaphoreDelete_entail_wit_6_2 : _SemaphoreDelete_entail_wit_6_2.
Axiom proof_of__SemaphoreDelete_entail_wit_7_1 : _SemaphoreDelete_entail_wit_7_1.
Axiom proof_of__SemaphoreDelete_entail_wit_7_2 : _SemaphoreDelete_entail_wit_7_2.
Axiom proof_of__SemaphoreDelete_return_wit_1 : _SemaphoreDelete_return_wit_1.
Axiom proof_of__SemaphoreDelete_return_wit_2 : _SemaphoreDelete_return_wit_2.
Axiom proof_of__SemaphoreDelete_return_wit_3 : _SemaphoreDelete_return_wit_3.
Axiom proof_of__SemaphoreDelete_return_wit_4 : _SemaphoreDelete_return_wit_4.
Axiom proof_of__SemaphoreDelete_return_wit_5 : _SemaphoreDelete_return_wit_5.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_1 : _SemaphoreDelete_partial_solve_wit_1.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_2 : _SemaphoreDelete_partial_solve_wit_2.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_3 : _SemaphoreDelete_partial_solve_wit_3.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_4 : _SemaphoreDelete_partial_solve_wit_4.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_5 : _SemaphoreDelete_partial_solve_wit_5.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_6 : _SemaphoreDelete_partial_solve_wit_6.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_7 : _SemaphoreDelete_partial_solve_wit_7.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_8 : _SemaphoreDelete_partial_solve_wit_8.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_9 : _SemaphoreDelete_partial_solve_wit_9.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_10 : _SemaphoreDelete_partial_solve_wit_10.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_11_pure : _SemaphoreDelete_partial_solve_wit_11_pure.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_11 : _SemaphoreDelete_partial_solve_wit_11.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_12 : _SemaphoreDelete_partial_solve_wit_12.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_13 : _SemaphoreDelete_partial_solve_wit_13.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_14 : _SemaphoreDelete_partial_solve_wit_14.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_15 : _SemaphoreDelete_partial_solve_wit_15.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_16 : _SemaphoreDelete_partial_solve_wit_16.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_17 : _SemaphoreDelete_partial_solve_wit_17.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_18_pure : _SemaphoreDelete_partial_solve_wit_18_pure.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_18 : _SemaphoreDelete_partial_solve_wit_18.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_19_pure : _SemaphoreDelete_partial_solve_wit_19_pure.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_19 : _SemaphoreDelete_partial_solve_wit_19.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_20 : _SemaphoreDelete_partial_solve_wit_20.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_21 : _SemaphoreDelete_partial_solve_wit_21.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_22 : _SemaphoreDelete_partial_solve_wit_22.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_23 : _SemaphoreDelete_partial_solve_wit_23.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_24 : _SemaphoreDelete_partial_solve_wit_24.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_25 : _SemaphoreDelete_partial_solve_wit_25.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_26 : _SemaphoreDelete_partial_solve_wit_26.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_27 : _SemaphoreDelete_partial_solve_wit_27.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_28 : _SemaphoreDelete_partial_solve_wit_28.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_29 : _SemaphoreDelete_partial_solve_wit_29.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_30 : _SemaphoreDelete_partial_solve_wit_30.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_31 : _SemaphoreDelete_partial_solve_wit_31.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_32 : _SemaphoreDelete_partial_solve_wit_32.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_33 : _SemaphoreDelete_partial_solve_wit_33.
Axiom proof_of__SemaphoreDelete_partial_solve_wit_34 : _SemaphoreDelete_partial_solve_wit_34.
Axiom proof_of__SemaphoreDelete_which_implies_wit_1 : _SemaphoreDelete_which_implies_wit_1.
Axiom proof_of__SemaphoreDelete_which_implies_wit_2 : _SemaphoreDelete_which_implies_wit_2.
Axiom proof_of__SemaphoreDelete_which_implies_wit_3 : _SemaphoreDelete_which_implies_wit_3.
Axiom proof_of__SemaphoreDelete_which_implies_wit_4 : _SemaphoreDelete_which_implies_wit_4.
Axiom proof_of__SemaphoreDelete_which_implies_wit_5 : _SemaphoreDelete_which_implies_wit_5.
Axiom proof_of__SemaphoreDelete_which_implies_wit_6 : _SemaphoreDelete_which_implies_wit_6.
Axiom proof_of__SemaphoreDelete_which_implies_wit_7 : _SemaphoreDelete_which_implies_wit_7.
Axiom proof_of__SemaphoreDelete_which_implies_wit_8 : _SemaphoreDelete_which_implies_wit_8.
Axiom proof_of__SemaphoreDelete_which_implies_wit_9 : _SemaphoreDelete_which_implies_wit_9.
Axiom proof_of__SemaphoreDelete_which_implies_wit_10 : _SemaphoreDelete_which_implies_wit_10.

End VC_Correct.
