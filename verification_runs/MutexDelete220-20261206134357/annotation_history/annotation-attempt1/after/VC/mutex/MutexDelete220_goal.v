From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.MutexDelete220_lib.
Local Open Scope sac.

(*----- Function _MutexDelete -----*)

Definition _MutexDelete_safety_wit_1_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexDelete_safety_wit_2_null :=
forall (mutex: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (mutex = NULL_PTR)),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexDelete_safety_wit_3_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexDelete_safety_wit_4_null :=
forall (mutex: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (mutex = NULL_PTR)),
  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexDelete_safety_wit_5_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _MutexDelete_safety_wit_6_null :=
forall (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (mutex = NULL_PTR)),
  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ False ”
.

Definition _MutexDelete_entail_wit_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition _MutexDelete_entail_wit_1_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  (NULL_PTR = 0)
.

Definition _MutexDelete_entail_wit_2_null :=
(
forall (mutex: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (NULL_PTR = 0) ”
  &&  “ (mutex = NULL_PTR) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
) \/
(
forall (mutex: Z)  (PreH1 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition _MutexDelete_entail_wit_2_null_split_goal_1 :=
forall (mutex: Z)  (PreH1 : (mutex = NULL_PTR)),
  (NULL_PTR = 0)
.

Definition _MutexDelete_entail_wit_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  (OutsideCritical sg before )
|--
  EX (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y ) ”
  &&  “ forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )) ”
  &&  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (before)) (abs_mutex_delete (sg) (mutex)) X )),
  TT && emp 
|--
  EX (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y ) ”
  &&  “ forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )) ”
  &&  emp
).

Definition _MutexDelete_entail_wit_4_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) (lock: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) Y )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y )) (PreH6 : forall (seen_2 : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen_2)) (mutex_delete_after_resume (sg) (mutex)) X ))),
  (OutsideCritical sg after )
|--
  EX (seen: VarGlobalState) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  (OutsideCritical sg seen )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) (lock: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) Y )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y )) (PreH6 : forall (seen_2 : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen_2)) (mutex_delete_after_resume (sg) (mutex)) X ))),
  TT && emp 
|--
  EX (seen: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  emp
).

Definition _MutexDelete_entail_wit_5_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (lock: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans seen current )) (PreH2 : (current_task_running current )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (held: VarGlobalState)  (original: MutexAbs)  (prefix: (@list MutexAbs))  (suffix: (@list MutexAbs)) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (lock: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans seen current )) (PreH2 : (current_task_running current )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  TT && emp 
|--
  EX (held: VarGlobalState)  (original: MutexAbs)  (prefix: (@list MutexAbs))  (suffix: (@list MutexAbs)) ,
  “ ((current.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  emp
).

Definition _MutexDelete_entail_wit_6_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs))  (PreH1 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = false)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH5 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH6 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH7 : (mutex <> NULL_PTR)) (PreH8 : (Crtos_RTrans seen held )) (PreH9 : (current_task_running held )) (PreH10 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_addr) ) = mutex)) (PreH13 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))) )
  **  (store_mutex (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "link") original )
  **  (store_node_self_linked &((mutex)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg held )
  **  (InsideCritical sg held )
|--
  EX (after: VarGlobalState) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ ((original.(mutex_id) ) = (original.(mutex_id) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
  **  (MutexRaw mutex )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs))  (PreH1 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = false)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH5 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH6 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH7 : (mutex <> NULL_PTR)) (PreH8 : (Crtos_RTrans seen held )) (PreH9 : (current_task_running held )) (PreH10 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_addr) ) = mutex)) (PreH13 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))) )
  **  (store_mutex (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "link") original )
  **  (store_node_self_linked &((mutex)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg held )
  **  (InsideCritical sg held )
|--
  EX (after: VarGlobalState) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
  **  (MutexRaw mutex )
).

Definition _MutexDelete_entail_wit_6_2_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (idnode: Z)  (PreH1 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH2 : (idmanager_contains ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) (original.(mutex_id) ) idnode )) (PreH3 : (idnode <> 0)) (PreH4 : (&((idnode)  # "IdNode" ->ₛ "link") <> 0)) (PreH5 : (mutex = (original.(mutex_addr) ))) (PreH6 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH7 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH8 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH9 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH10 : (mutex <> NULL_PTR)) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH14 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH15 : ((original.(mutex_addr) ) = mutex)) (PreH16 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))) )
  **  (store_mutex (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "link") original )
  **  (store_node_self_linked &((mutex)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_remove (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((&((idnode)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  (mutex_create_frame sg held )
  **  (InsideCritical sg held )
|--
  EX (after: VarGlobalState) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ ((original.(mutex_id) ) = (original.(mutex_id) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
  **  (MutexRaw mutex )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (idnode: Z)  (PreH1 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH2 : (idmanager_contains ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) (original.(mutex_id) ) idnode )) (PreH3 : (idnode <> 0)) (PreH4 : (&((idnode)  # "IdNode" ->ₛ "link") <> 0)) (PreH5 : (mutex = (original.(mutex_addr) ))) (PreH6 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH7 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH8 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH9 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH10 : (mutex <> NULL_PTR)) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH14 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH15 : ((original.(mutex_addr) ) = mutex)) (PreH16 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))) )
  **  (store_mutex (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "link") original )
  **  (store_node_self_linked &((mutex)  # "Mutex" ->ₛ "link") )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_remove (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((&((idnode)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  (mutex_create_frame sg held )
  **  (InsideCritical sg held )
|--
  EX (after: VarGlobalState) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
  **  (MutexRaw mutex )
).

Definition _MutexDelete_return_wit_1_null :=
forall (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (mutex = NULL_PTR)),
  TT && emp 
|--
  TT && emp 
.

Definition _MutexDelete_return_wit_2_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (after: VarGlobalState) (delete_mutex_id: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (delete_mutex_id = (original.(mutex_id) ))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH4 : (Crtos_GTrans held after )),
  (OutsideCritical sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  (OutsideCritical sg after_2 )
.

Definition _MutexDelete_partial_solve_wit_1_nonnull_oc_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) (lock: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (lock = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y )) (PreH4 : forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ))),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  (OutsideCritical sg before )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) (lock: Z)  (PreH1 : (lock <= INT_MAX)) (PreH2 : (lock >= INT_MIN)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y )) (PreH6 : forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ))),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  (OutsideCritical sg before )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
).

Definition _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) (lock: Z)  (PreH1 : (lock <= INT_MAX)) (PreH2 : (lock >= INT_MIN)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y )) (PreH6 : forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ))),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  (OutsideCritical sg before )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
.

Definition _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) (lock: Z)  (PreH1 : (lock <= INT_MAX)) (PreH2 : (lock >= INT_MIN)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (lock = 0)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y )) (PreH6 : forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ))),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> lock)
  **  (OutsideCritical sg before )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
.

Definition _MutexDelete_partial_solve_wit_1_nonnull_oc_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (Y: (Z -> ((VarGlobalState -> Prop) -> Prop))) (lock: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (lock = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y )) (PreH4 : forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ))),
  (OutsideCritical sg before )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y ) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (mutex)) Y ) ”
  &&  “ forall (seen : VarGlobalState), forall (rc : Z), (((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (rc)) Y ) -> ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )) ”
  &&  (OutsideCritical sg before )
.

Definition _MutexDelete_partial_solve_wit_1_nonnull_oc := _MutexDelete_partial_solve_wit_1_nonnull_oc_pure -> _MutexDelete_partial_solve_wit_1_nonnull_oc_aux.

Definition _MutexDelete_partial_solve_wit_2_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (lock: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (lock = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (OutsideCritical sg seen )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ (lock = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  (OutsideCritical sg seen )
.

Definition _MutexDelete_partial_solve_wit_3_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs))  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (Crtos_RTrans seen held )) (PreH3 : (current_task_running held )) (PreH4 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH5 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH6 : ((original.(mutex_addr) ) = mutex)) (PreH7 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _MutexDelete_partial_solve_wit_4_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs))  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH3 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH4 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH5 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (Crtos_RTrans seen held )) (PreH8 : (current_task_running held )) (PreH9 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
  &&  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
.

Definition _MutexDelete_partial_solve_wit_5_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs))  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH3 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH4 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH5 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (Crtos_RTrans seen held )) (PreH8 : (current_task_running held )) (PreH9 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  ((&((mutex)  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
  &&  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
.

Definition _MutexDelete_partial_solve_wit_6_nonnull_oc_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (saved: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH3 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH4 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH5 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (Crtos_RTrans seen held )) (PreH8 : (current_task_running held )) (PreH9 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "delete_mutex_id" ) )) # UShort  |-> (original.(mutex_id) ))
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_id) ) < 65536) ”
  &&  “ (0 <= (original.(mutex_id) )) ”
  &&  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (saved: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH5 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH6 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH7 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (Crtos_RTrans seen held )) (PreH10 : (current_task_running held )) (PreH11 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "delete_mutex_id" ) )) # UShort  |-> (original.(mutex_id) ))
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
  &&  “ (0 <= (original.(mutex_id) )) ”
  &&  “ ((original.(mutex_id) ) < 65536) ”
).

Definition _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (saved: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH5 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH6 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH7 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (Crtos_RTrans seen held )) (PreH10 : (current_task_running held )) (PreH11 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "delete_mutex_id" ) )) # UShort  |-> (original.(mutex_id) ))
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
.

Definition _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (saved: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH5 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH6 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH7 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (Crtos_RTrans seen held )) (PreH10 : (current_task_running held )) (PreH11 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "delete_mutex_id" ) )) # UShort  |-> (original.(mutex_id) ))
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (0 <= (original.(mutex_id) )) ”
.

Definition _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (saved: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (mutex = (original.(mutex_addr) ))) (PreH4 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH5 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH6 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH7 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (Crtos_RTrans seen held )) (PreH10 : (current_task_running held )) (PreH11 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH15 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((( &( "delete_mutex_id" ) )) # UShort  |-> (original.(mutex_id) ))
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_id) ) < 65536) ”
.

Definition _MutexDelete_partial_solve_wit_6_nonnull_oc_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs))  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH3 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH4 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH5 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (Crtos_RTrans seen held )) (PreH8 : (current_task_running held )) (PreH9 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
|--
  “ (( &( "k_mutex_id_manager" ) ) <> 0) ”
  &&  “ (0 <= (original.(mutex_id) )) ”
  &&  “ ((original.(mutex_id) ) < 65536) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
  &&  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
.

Definition _MutexDelete_partial_solve_wit_6_nonnull_oc := _MutexDelete_partial_solve_wit_6_nonnull_oc_pure -> _MutexDelete_partial_solve_wit_6_nonnull_oc_aux.

Definition _MutexDelete_partial_solve_wit_7_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs))  (PreH1 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = false)) (PreH2 : (mutex = (original.(mutex_addr) ))) (PreH3 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH4 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH5 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH6 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH7 : (mutex <> NULL_PTR)) (PreH8 : (Crtos_RTrans seen held )) (PreH9 : (current_task_running held )) (PreH10 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_addr) ) = mutex)) (PreH13 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
|--
  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = false) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
  &&  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
  **  (mutex_create_frame sg held )
  **  (InsideCritical sg held )
.

Definition _MutexDelete_partial_solve_wit_8_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (idnode: Z)  (PreH1 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH2 : (idmanager_contains ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) (original.(mutex_id) ) idnode )) (PreH3 : (idnode <> 0)) (PreH4 : (&((idnode)  # "IdNode" ->ₛ "link") <> 0)) (PreH5 : (mutex = (original.(mutex_addr) ))) (PreH6 : (mutex_context (sg.(os_mutex_stable) ) )) (PreH7 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) )) (PreH8 : ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) )) (PreH9 : ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true)) (PreH10 : (mutex <> NULL_PTR)) (PreH11 : (Crtos_RTrans seen held )) (PreH12 : (current_task_running held )) (PreH13 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH14 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH15 : ((original.(mutex_addr) ) = mutex)) (PreH16 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X )),
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_remove (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((&((idnode)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (InsideCritical sg held )
|--
  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  “ (idmanager_contains ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) (original.(mutex_id) ) idnode ) ”
  &&  “ (idnode <> 0) ”
  &&  “ (&((idnode)  # "IdNode" ->ₛ "link") <> 0) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
  &&  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix))))) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (seen)) (mutex_delete_after_resume (sg) (mutex)) X ) ”
  &&  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
  **  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (idmanager_remove (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) ( &( "k_mutex_id_manager" ) ) )
  **  ((&((idnode)  # "IdNode" ->ₛ "id")) # UShort  |-> 65535)
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_prev")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  ((&((idnode)  # "IdNode" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> &((idnode)  # "IdNode" ->ₛ "link"))
  **  (mutex_create_frame sg held )
  **  (InsideCritical sg held )
.

Definition _MutexDelete_partial_solve_wit_9_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (after: VarGlobalState) (delete_mutex_id: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (delete_mutex_id = (original.(mutex_id) ))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH4 : (Crtos_GTrans held after )),
  (InsideCritical sg held )
  **  (os_inv sg after )
  **  (MutexRaw mutex )
|--
  “ (Crtos_GTrans held after ) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (delete_mutex_id = (original.(mutex_id) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
  **  (MutexRaw mutex )
.

Definition _MutexDelete_partial_solve_wit_10_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (unit -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (after: VarGlobalState) (delete_mutex_id: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (delete_mutex_id = (original.(mutex_id) ))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X )) (PreH4 : (Crtos_GTrans held after )),
  (OutsideCritical sg after )
  **  (MutexRaw mutex )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ (delete_mutex_id = (original.(mutex_id) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) X ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  (MutexRaw mutex )
  **  (OutsideCritical sg after )
.

Definition _MutexDelete_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (mutex: Z)  (PreH1 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH2 : ((original.(mutex_addr) ) = mutex)),
  (os_inv sg held )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
  &&  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (mutex: Z)  (PreH1 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH2 : ((original.(mutex_addr) ) = mutex)),
  (os_inv sg held )
|--
  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
  &&  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
  &&  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
).

Definition _MutexDelete_which_implies_wit_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (mutex: Z)  (PreH1 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH2 : ((original.(mutex_addr) ) = mutex)),
  (os_inv sg held )
|--
  “ ((idmanager_query ((mutex_manager ((held.(os_mutexes) )))) ((original.(mutex_id) ))) = true) ”
.

Definition _MutexDelete_which_implies_wit_1_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (mutex: Z)  (PreH1 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH2 : ((original.(mutex_addr) ) = mutex)),
  (os_inv sg held )
|--
  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_addr) ((held.(os_mutexes) ))) ) ”
.

Definition _MutexDelete_which_implies_wit_1_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (mutex: Z)  (PreH1 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH2 : ((original.(mutex_addr) ) = mutex)),
  (os_inv sg held )
|--
  “ ((@NoDup Z) ((@map MutexAbs Z) (mutex_id) ((held.(os_mutexes) ))) ) ”
.

Definition _MutexDelete_which_implies_wit_1_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (mutex: Z)  (PreH1 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH2 : ((original.(mutex_addr) ) = mutex)),
  (os_inv sg held )
|--
  “ (mutex_context (sg.(os_mutex_stable) ) ) ”
.

Definition _MutexDelete_which_implies_wit_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (mutex: Z)  (PreH1 : ((held.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (suffix)))))) (PreH2 : ((original.(mutex_addr) ) = mutex)),
  (os_inv sg held )
|--
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
  **  (mutex_create_frame sg held )
  **  ((@store_dll MutexAbs) (store_mutex ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))))) ( &( "k_mutex_list" ) ) ((@app (@DL_Node MutexAbs)) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (prefix))) (((@cons (@DL_Node MutexAbs)) (((@Build_DL_Node MutexAbs) (original) (&((mutex)  # "Mutex" ->ₛ "link")))) (((@map MutexAbs (@DL_Node MutexAbs)) (mutex_link_node) (suffix)))))) )
.

Definition _MutexDelete_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) ,
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
|--
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) ,
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
|--
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
).

Definition _MutexDelete_which_implies_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) ,
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) # UShort  |-> (original.(mutex_id) ))
  **  (wand (store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "id" .ₛ "id")) ((original.(mutex_id) ))) (store_idmanager (((sg.(os_mutex_stable) ).(mutex_manager_stable) )) ((mutex_manager ((held.(os_mutexes) )))) (( &( "k_mutex_id_manager" ) ))) )
|--
  (store_idmanager ((sg.(os_mutex_stable) ).(mutex_manager_stable) ) (mutex_manager ((held.(os_mutexes) ))) ( &( "k_mutex_id_manager" ) ) )
.

(* Shallow FunAssertion specs for LinklistResumeAll. *)
Definition LinklistResumeAll_sig : FuncSig := ([ * struct "SysDoubleLinklistNode"], i32)%ctype.

Definition LinklistResumeAll_published_waiters_oc : Spec LinklistResumeAll_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (queue: ResumeAllQueue),
ALL (X: (Z -> ((VarGlobalState -> Prop) -> Prop))),
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (resume_all_queue_head (queue))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X ) ”
  &&  (OutsideCritical sg before )))
  (fun list_2 retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after )))
  F.

Definition LinklistResumeAll_null_oc : Spec LinklistResumeAll_sig :=
  fun F =>
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 = NULL_PTR) ”
  &&  emp))
  (fun list_2 retval =>
  (“ (retval = (-INVALID)) ”
  &&  emp))
  F.

Definition LinklistResumeAll_mutex_waiters_oc : Spec LinklistResumeAll_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (p: Z),
ALL (X: (Z -> ((VarGlobalState -> Prop) -> Prop))),
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (p))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X ) ”
  &&  (OutsideCritical sg before )))
  (fun list_2 retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after )))
  F.

Definition LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) ,
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (p))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X ) ”
  &&  (OutsideCritical sg before ))
|--
EX (sg_2: StableGlobalState) (before_2: VarGlobalState) (queue: ResumeAllQueue) (X_2: (Z -> ((VarGlobalState -> Prop) -> Prop))) ,
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (resume_all_queue_head (queue))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before_2)) (abs_resume_all_queue (sg_2) (queue)) X_2 ) ”
  &&  (OutsideCritical sg_2 before_2 ))
  **
  (ALL (retval: Z),
  (EX (after_2: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X_2 ) ”
  &&  (OutsideCritical sg_2 after_2 ))
  -*
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) X ) ”
  &&  (OutsideCritical sg after )))
.

Module Type VC_Correct.


Axiom proof_of__MutexDelete_safety_wit_1_nonnull_oc : _MutexDelete_safety_wit_1_nonnull_oc.
Axiom proof_of__MutexDelete_safety_wit_2_null : _MutexDelete_safety_wit_2_null.
Axiom proof_of__MutexDelete_safety_wit_3_nonnull_oc : _MutexDelete_safety_wit_3_nonnull_oc.
Axiom proof_of__MutexDelete_safety_wit_4_null : _MutexDelete_safety_wit_4_null.
Axiom proof_of__MutexDelete_safety_wit_5_nonnull_oc : _MutexDelete_safety_wit_5_nonnull_oc.
Axiom proof_of__MutexDelete_safety_wit_6_null : _MutexDelete_safety_wit_6_null.
Axiom proof_of__MutexDelete_entail_wit_1_nonnull_oc : _MutexDelete_entail_wit_1_nonnull_oc.
Axiom proof_of__MutexDelete_entail_wit_2_null : _MutexDelete_entail_wit_2_null.
Axiom proof_of__MutexDelete_entail_wit_3_nonnull_oc : _MutexDelete_entail_wit_3_nonnull_oc.
Axiom proof_of__MutexDelete_entail_wit_4_nonnull_oc : _MutexDelete_entail_wit_4_nonnull_oc.
Axiom proof_of__MutexDelete_entail_wit_5_nonnull_oc : _MutexDelete_entail_wit_5_nonnull_oc.
Axiom proof_of__MutexDelete_entail_wit_6_1_nonnull_oc : _MutexDelete_entail_wit_6_1_nonnull_oc.
Axiom proof_of__MutexDelete_entail_wit_6_2_nonnull_oc : _MutexDelete_entail_wit_6_2_nonnull_oc.
Axiom proof_of__MutexDelete_return_wit_1_null : _MutexDelete_return_wit_1_null.
Axiom proof_of__MutexDelete_return_wit_2_nonnull_oc : _MutexDelete_return_wit_2_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure.
Axiom proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc : _MutexDelete_partial_solve_wit_1_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_2_nonnull_oc : _MutexDelete_partial_solve_wit_2_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_3_nonnull_oc : _MutexDelete_partial_solve_wit_3_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_4_nonnull_oc : _MutexDelete_partial_solve_wit_4_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_5_nonnull_oc : _MutexDelete_partial_solve_wit_5_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure.
Axiom proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc : _MutexDelete_partial_solve_wit_6_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_7_nonnull_oc : _MutexDelete_partial_solve_wit_7_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_8_nonnull_oc : _MutexDelete_partial_solve_wit_8_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_9_nonnull_oc : _MutexDelete_partial_solve_wit_9_nonnull_oc.
Axiom proof_of__MutexDelete_partial_solve_wit_10_nonnull_oc : _MutexDelete_partial_solve_wit_10_nonnull_oc.
Axiom proof_of__MutexDelete_which_implies_wit_1 : _MutexDelete_which_implies_wit_1.
Axiom proof_of__MutexDelete_which_implies_wit_2 : _MutexDelete_which_implies_wit_2.
Axiom proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.

End VC_Correct.
