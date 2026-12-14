From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
Require Import CRTOS_Verify.VC.mutex.MutexAbandon220_lib.
Local Open Scope sac.

(*----- Function _MutexAbandon -----*)

Definition _MutexAbandon_safety_wit_1_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "resched" ) )) # Int  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_2_null :=
forall (mutex: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "resched" ) )) # Int  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_3_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_4_null :=
forall (mutex: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "lock" ) )) # Int  |->_)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_5_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_6_null :=
forall (mutex: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_7_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (0 <= INT_MAX)) (PreH3 : (0 >= INT_MIN)) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_8_null :=
forall (mutex: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (0 <= INT_MAX)) (PreH3 : (0 >= INT_MIN)) (PreH4 : (mutex = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_9_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition _MutexAbandon_safety_wit_10_null :=
forall (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ False ”
.

Definition _MutexAbandon_safety_wit_11_null :=
forall (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (10 <> (INT_MIN)) ”
.

Definition _MutexAbandon_safety_wit_12_null :=
forall (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (10 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 10) ”
.

Definition _MutexAbandon_safety_wit_13_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (cached <> (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexAbandon_safety_wit_14_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (cached <> (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexAbandon_safety_wit_15_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z)  (PreH1 : (resched = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH3 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) (held)) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ (1 <> (INT_MIN)) ”
.

Definition _MutexAbandon_safety_wit_16_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z)  (PreH1 : (resched = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH3 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) (held)) )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexAbandon_safety_wit_17_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (cached = (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_18_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = 0)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH4 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH5 : (cached = (original.(mutex_holder) ))) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (resched = 0)) (PreH8 : (Crtos_RTrans seen held )) (PreH9 : (current_task_running held )) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  (InsideCritical sg held )
|--
  “ False ”
.

Definition _MutexAbandon_safety_wit_19_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = 1)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH4 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH5 : (cached = (original.(mutex_holder) ))) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (resched = 0)) (PreH8 : (Crtos_RTrans seen held )) (PreH9 : (current_task_running held )) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  (InsideCritical sg held )
|--
  “ False ”
.

Definition _MutexAbandon_safety_wit_20_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z) (retval_2: Z) (after: VarGlobalState)  (PreH1 : (retval_2 = KOK)) (PreH2 : (linklist_resume_head_effect &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) after )) (PreH3 : (addr_aligned waiter ALIGN_SIZE )) (PreH4 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH5 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH6 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (addr_aligned waiter ALIGN_SIZE )) (PreH8 : (retval = 0)) (PreH9 : (retval = 0)) (PreH10 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH11 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH12 : (cached = (original.(mutex_holder) ))) (PreH13 : (mutex <> NULL_PTR)) (PreH14 : (resched = 0)) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH18 : ((original.(mutex_addr) ) = mutex)) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (os_inv sg after )
  **  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> waiter)
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexAbandon_safety_wit_21_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH3 : (retval <> 0)) (PreH4 : (retval = 1)) (PreH5 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH6 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH7 : (cached = (original.(mutex_holder) ))) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (resched = 0)) (PreH10 : (Crtos_RTrans seen held )) (PreH11 : (current_task_running held )) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  (InsideCritical sg held )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_22_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH3 : (retval <> 0)) (PreH4 : (retval = 1)) (PreH5 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH6 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH7 : (cached = (original.(mutex_holder) ))) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (resched = 0)) (PreH10 : (Crtos_RTrans seen held )) (PreH11 : (current_task_running held )) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> cached)
  **  (InsideCritical sg held )
|--
  “ (255 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 255) ”
.

Definition _MutexAbandon_safety_wit_23_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (released: VarGlobalState) (final_task: Z) (resched: Z)  (PreH1 : (resched = 1)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) )) (PreH3 : (Crtos_GTrans held released )),
  (OutsideCritical sg released )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> final_task)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexAbandon_safety_wit_24_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (released: VarGlobalState) (final_task: Z) (resched: Z)  (PreH1 : (resched = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans held released )),
  (OutsideCritical sg released )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> final_task)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition _MutexAbandon_safety_wit_25_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (released: VarGlobalState) (final_task: Z) (resched: Z)  (PreH1 : (resched <> 1)) (PreH2 : (resched = 1)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) )) (PreH4 : (Crtos_GTrans held released )),
  (OutsideCritical sg released )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> final_task)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ False ”
.

Definition _MutexAbandon_safety_wit_26_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (released: VarGlobalState) (final_task: Z) (resched: Z)  (PreH1 : (resched = 1)) (PreH2 : (resched = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH4 : (Crtos_GTrans held released )),
  (OutsideCritical sg released )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> final_task)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ False ”
.

Definition _MutexAbandon_safety_wit_27_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (released: VarGlobalState) (final_task: Z) (resched: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) (mutex_abandon_schedule_post (X)) )) (PreH2 : (resched = 1)) (PreH3 : (resched = 1)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) )) (PreH5 : (Crtos_GTrans held released )),
  (OutsideCritical sg after )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> final_task)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_safety_wit_28_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (released: VarGlobalState) (final_task: Z) (resched: Z)  (PreH1 : (resched <> 1)) (PreH2 : (resched = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH4 : (Crtos_GTrans held released )),
  (OutsideCritical sg released )
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> final_task)
  **  ((( &( "resched" ) )) # Int  |-> resched)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition _MutexAbandon_entail_wit_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X ) ”
  &&  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition _MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  (NULL_PTR = 0)
.

Definition _MutexAbandon_entail_wit_2_null :=
(
forall (mutex: Z)  (PreH1 : (mutex = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
|--
  “ (NULL_PTR = 0) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex = NULL_PTR) ”
  &&  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
) \/
(
forall (mutex: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition _MutexAbandon_entail_wit_2_null_split_goal_1 :=
forall (mutex: Z)  (PreH1 : (0 <= INT_MAX)) (PreH2 : (0 >= INT_MIN)) (PreH3 : (mutex = NULL_PTR)),
  (NULL_PTR = 0)
.

Definition _MutexAbandon_entail_wit_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) (mutex_abandon_get_post (sg) (mutex) (X)) )) (PreH2 : (mutex <> 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (0 <= INT_MAX)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  (OutsideCritical sg after )
|--
  EX (seen: VarGlobalState) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ (0 = 0) ”
  &&  “ (0 = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (retval)) X ) ”
  &&  (OutsideCritical sg seen )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (retval)) (mutex_abandon_get_post (sg) (mutex) (X)) )) (PreH2 : (mutex <> 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (0 <= INT_MAX)) (PreH5 : (0 >= INT_MIN)) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  TT && emp 
|--
  EX (seen: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) (mutex_abandon_after_get (sg) (mutex) (retval)) X ) ”
  &&  emp
).

Definition _MutexAbandon_entail_wit_4_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (resched: Z) (lock: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans seen current )) (PreH2 : (current_task_running current )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (lock = 0)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (held: VarGlobalState)  (original: MutexAbs) ,
  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (resched: Z) (lock: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans seen current )) (PreH2 : (current_task_running current )) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (lock = 0)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  TT && emp 
|--
  EX (held: VarGlobalState)  (original: MutexAbs) ,
  “ ((mutex_delete_find_addr (mutex) ((current.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  emp
).

Definition _MutexAbandon_entail_wit_5_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (cached <> (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : (cached <> (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (held)) )
).

Definition _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : (cached <> (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) ) ”
.

Definition _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : (cached <> (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
.

Definition _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-1) <= INT_MAX)) (PreH2 : ((-1) >= INT_MIN)) (PreH3 : (cached <> (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
  **  (InsideCritical sg held )
|--
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (held)) )
.

Definition _MutexAbandon_entail_wit_6_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z) (retval_2: Z) (after: VarGlobalState)  (PreH1 : (retval_2 = KOK)) (PreH2 : (linklist_resume_head_effect &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) after )) (PreH3 : (addr_aligned waiter ALIGN_SIZE )) (PreH4 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH5 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH6 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (addr_aligned waiter ALIGN_SIZE )) (PreH8 : (retval = 0)) (PreH9 : (retval = 0)) (PreH10 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH11 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH12 : (cached = (original.(mutex_holder) ))) (PreH13 : (mutex <> NULL_PTR)) (PreH14 : (resched = 0)) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH18 : ((original.(mutex_addr) ) = mutex)) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (os_inv sg after )
  **  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (InsideCritical sg held )
|--
  EX (released: VarGlobalState) ,
  “ (1 = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg released )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z) (retval_2: Z) (after: VarGlobalState)  (PreH1 : (retval_2 = KOK)) (PreH2 : (linklist_resume_head_effect &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) after )) (PreH3 : (addr_aligned waiter ALIGN_SIZE )) (PreH4 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH5 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH6 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (addr_aligned waiter ALIGN_SIZE )) (PreH8 : (retval = 0)) (PreH9 : (retval = 0)) (PreH10 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH11 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH12 : (cached = (original.(mutex_holder) ))) (PreH13 : (mutex <> NULL_PTR)) (PreH14 : (resched = 0)) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH18 : ((original.(mutex_addr) ) = mutex)) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  TT && emp 
|--
  EX (released: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) abs_ktask_assign (mutex_abandon_schedule_post (X)) ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  emp
).

Definition _MutexAbandon_entail_wit_6_2_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH3 : (retval <> 0)) (PreH4 : (retval = 1)) (PreH5 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH6 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH7 : (cached = (original.(mutex_holder) ))) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (resched = 0)) (PreH10 : (Crtos_RTrans seen held )) (PreH11 : (current_task_running held )) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
  **  (InsideCritical sg held )
|--
  EX (released: VarGlobalState) ,
  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg released )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH2 : (retval <> 0)) (PreH3 : (retval = 1)) (PreH4 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH5 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH6 : (cached = (original.(mutex_holder) ))) (PreH7 : (mutex <> NULL_PTR)) (PreH8 : (resched = 0)) (PreH9 : (Crtos_RTrans seen held )) (PreH10 : (current_task_running held )) (PreH11 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH12 : ((original.(mutex_addr) ) = mutex)) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
  **  (InsideCritical sg held )
|--
  EX (released: VarGlobalState) ,
  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg released )
).

Definition _MutexAbandon_entail_wit_6_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) <> 0)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : (cached = (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  EX (released: VarGlobalState) ,
  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg released )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) <> 0)) (PreH2 : (cached = (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  EX (released: VarGlobalState) ,
  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg released )
).

Definition _MutexAbandon_return_wit_1_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (released: VarGlobalState) (resched: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) (mutex_abandon_schedule_post (X)) )) (PreH2 : (resched = 1)) (PreH3 : (resched = 1)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) )) (PreH5 : (Crtos_GTrans held released )),
  (OutsideCritical sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after_2 )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (released: VarGlobalState) (resched: Z) (after: VarGlobalState)  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) unit) (tt)) (mutex_abandon_schedule_post (X)) )) (PreH2 : (resched = 1)) (PreH3 : (resched = 1)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) )) (PreH5 : (Crtos_GTrans held released )),
  TT && emp 
|--
  EX (after_2: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition _MutexAbandon_return_wit_2_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (released: VarGlobalState) (resched: Z)  (PreH1 : (resched <> 1)) (PreH2 : (resched = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH4 : (Crtos_GTrans held released )),
  (OutsideCritical sg released )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (released: VarGlobalState) (resched: Z)  (PreH1 : (resched <> 1)) (PreH2 : (resched = 0)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH4 : (Crtos_GTrans held released )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition _MutexAbandon_return_wit_3_nonnull_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : (resched = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH3 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) )),
  (OutsideCritical sg (mutex_task_status (cached) ((-KERROR)) (held)) )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : (resched = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH3 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-1))) X ) ”
  &&  emp
).

Definition _MutexAbandon_return_wit_4_null :=
(
forall (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
) \/
(
forall (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
).

Definition _MutexAbandon_return_wit_4_null_split_goal_1 :=
forall (mutex: Z)  (PreH1 : (mutex = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex = NULL_PTR)),
  ((-10) = (-INVALID))
.

Definition _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_abandon_get_post (sg) (mutex) (X)) ) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_abandon_get_post (sg) (mutex) (X)) ) ”
).

Definition _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  ((( &( "resched" ) )) # Int  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_abandon_get_post (sg) (mutex) (X)) ) ”
.

Definition _MutexAbandon_partial_solve_wit_1_nonnull_oc_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z)  (PreH1 : (mutex <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= INT_MAX)) (PreH4 : (0 >= INT_MIN)) (PreH5 : (mutex <> NULL_PTR)) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X )),
  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor (mutex_abandon_get_post (sg) (mutex) (X)) ) ”
  &&  “ (mutex <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (0 <= INT_MAX) ”
  &&  “ (0 >= INT_MIN) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_mutex_abandon (sg) (mutex)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition _MutexAbandon_partial_solve_wit_1_nonnull_oc := _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure -> _MutexAbandon_partial_solve_wit_1_nonnull_oc_aux.

Definition _MutexAbandon_partial_solve_wit_2_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (resched: Z) (lock: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (resched = 0)) (PreH3 : (lock = 0)) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (OutsideCritical sg seen )
|--
  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (lock = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  (OutsideCritical sg seen )
.

Definition _MutexAbandon_partial_solve_wit_3_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : (mutex <> NULL_PTR)) (PreH2 : (resched = 0)) (PreH3 : (Crtos_RTrans seen held )) (PreH4 : (current_task_running held )) (PreH5 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH6 : ((original.(mutex_addr) ) = mutex)) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_4_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (mutex <> NULL_PTR)) (PreH3 : (resched = 0)) (PreH4 : (Crtos_RTrans seen held )) (PreH5 : (current_task_running held )) (PreH6 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH7 : ((original.(mutex_addr) ) = mutex)) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_5_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : (cached <> (original.(mutex_holder) ))) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (cached <> (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_6_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (cached <> (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (os_inv sg held )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) ((original.(mutex_addr) )) (cached)) X ) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (cached <> (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_7_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : (resched = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X )) (PreH3 : (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) )),
  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (held)) )
|--
  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) ) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen ((mutex_task_status (cached) ((-KERROR)) (held)))) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) ((-KERROR))) X ) ”
  &&  “ (Crtos_GTrans held (mutex_task_status (cached) ((-KERROR)) (held)) ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg (mutex_task_status (cached) ((-KERROR)) (held)) )
.

Definition _MutexAbandon_partial_solve_wit_8_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : (cached = (original.(mutex_holder) ))) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_9_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (cached = (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (os_inv sg held )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  (os_inv sg held )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_10_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (cached = (original.(mutex_holder) ))) (PreH3 : (mutex <> NULL_PTR)) (PreH4 : (resched = 0)) (PreH5 : (Crtos_RTrans seen held )) (PreH6 : (current_task_running held )) (PreH7 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH8 : ((original.(mutex_addr) ) = mutex)) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_11_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH2 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH3 : (cached = (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_12_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH3 : (cached = (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_13_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH3 : (cached = (original.(mutex_holder) ))) (PreH4 : (mutex <> NULL_PTR)) (PreH5 : (resched = 0)) (PreH6 : (Crtos_RTrans seen held )) (PreH7 : (current_task_running held )) (PreH8 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH9 : ((original.(mutex_addr) ) = mutex)) (PreH10 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_14_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (retval: Z)  (PreH1 : (retval = 0)) (PreH2 : (retval = 0)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH4 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH5 : (cached = (original.(mutex_holder) ))) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (resched = 0)) (PreH8 : (Crtos_RTrans seen held )) (PreH9 : (current_task_running held )) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_15_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (addr_aligned waiter ALIGN_SIZE )) (PreH5 : (retval = 0)) (PreH6 : (retval = 0)) (PreH7 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH8 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH9 : (cached = (original.(mutex_holder) ))) (PreH10 : (mutex <> NULL_PTR)) (PreH11 : (resched = 0)) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH15 : ((original.(mutex_addr) ) = mutex)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_16_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (addr_aligned waiter ALIGN_SIZE )) (PreH5 : (retval = 0)) (PreH6 : (retval = 0)) (PreH7 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH8 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH9 : (cached = (original.(mutex_holder) ))) (PreH10 : (mutex <> NULL_PTR)) (PreH11 : (resched = 0)) (PreH12 : (Crtos_RTrans seen held )) (PreH13 : (current_task_running held )) (PreH14 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH15 : ((original.(mutex_addr) ) = mutex)) (PreH16 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (waiter)) = (sched_link_of (waiter))) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_17_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : (addr_aligned waiter ALIGN_SIZE )) (PreH2 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH4 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (addr_aligned waiter ALIGN_SIZE )) (PreH6 : (retval = 0)) (PreH7 : (retval = 0)) (PreH8 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH9 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH10 : (cached = (original.(mutex_holder) ))) (PreH11 : (mutex <> NULL_PTR)) (PreH12 : (resched = 0)) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH16 : ((original.(mutex_addr) ) = mutex)) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_18_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (addr_aligned waiter ALIGN_SIZE )) (PreH3 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH5 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (addr_aligned waiter ALIGN_SIZE )) (PreH7 : (retval = 0)) (PreH8 : (retval = 0)) (PreH9 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH10 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH11 : (cached = (original.(mutex_holder) ))) (PreH12 : (mutex <> NULL_PTR)) (PreH13 : (resched = 0)) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH17 : ((original.(mutex_addr) ) = mutex)) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_19_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (addr_aligned waiter ALIGN_SIZE )) (PreH3 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH5 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (addr_aligned waiter ALIGN_SIZE )) (PreH7 : (retval = 0)) (PreH8 : (retval = 0)) (PreH9 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH10 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH11 : (cached = (original.(mutex_holder) ))) (PreH12 : (mutex <> NULL_PTR)) (PreH13 : (resched = 0)) (PreH14 : (Crtos_RTrans seen held )) (PreH15 : (current_task_running held )) (PreH16 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH17 : ((original.(mutex_addr) ) = mutex)) (PreH18 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_20_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : (addr_aligned waiter ALIGN_SIZE )) (PreH2 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH4 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (addr_aligned waiter ALIGN_SIZE )) (PreH6 : (retval = 0)) (PreH7 : (retval = 0)) (PreH8 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH9 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH10 : (cached = (original.(mutex_holder) ))) (PreH11 : (mutex <> NULL_PTR)) (PreH12 : (resched = 0)) (PreH13 : (Crtos_RTrans seen held )) (PreH14 : (current_task_running held )) (PreH15 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH16 : ((original.(mutex_addr) ) = mutex)) (PreH17 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> waiter)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (0 + 1 ))
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> waiter)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (waiter = waiter)) (PreH3 : (addr_aligned waiter ALIGN_SIZE )) (PreH4 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH5 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH6 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (addr_aligned waiter ALIGN_SIZE )) (PreH8 : (retval = 0)) (PreH9 : (retval = 0)) (PreH10 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH11 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH12 : (cached = (original.(mutex_holder) ))) (PreH13 : (mutex <> NULL_PTR)) (PreH14 : (resched = 0)) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH18 : ((original.(mutex_addr) ) = mutex)) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> waiter)
  **  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") (mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) (original.(mutex_pending_addrs) ) ) ”
  &&  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (resched <= INT_MAX)) (PreH3 : (saved >= INT_MIN)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (addr_aligned waiter ALIGN_SIZE )) (PreH6 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH7 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH8 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH9 : (addr_aligned waiter ALIGN_SIZE )) (PreH10 : (retval = 0)) (PreH11 : (retval = 0)) (PreH12 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH13 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH14 : (cached = (original.(mutex_holder) ))) (PreH15 : (mutex <> NULL_PTR)) (PreH16 : (resched = 0)) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH20 : ((original.(mutex_addr) ) = mutex)) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> waiter)
  **  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
  &&  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
  &&  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") (mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) (original.(mutex_pending_addrs) ) ) ”
).

Definition _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (resched <= INT_MAX)) (PreH3 : (saved >= INT_MIN)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (addr_aligned waiter ALIGN_SIZE )) (PreH6 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH7 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH8 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH9 : (addr_aligned waiter ALIGN_SIZE )) (PreH10 : (retval = 0)) (PreH11 : (retval = 0)) (PreH12 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH13 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH14 : (cached = (original.(mutex_holder) ))) (PreH15 : (mutex <> NULL_PTR)) (PreH16 : (resched = 0)) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH20 : ((original.(mutex_addr) ) = mutex)) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> waiter)
  **  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
.

Definition _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (resched <= INT_MAX)) (PreH3 : (saved >= INT_MIN)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (addr_aligned waiter ALIGN_SIZE )) (PreH6 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH7 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH8 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH9 : (addr_aligned waiter ALIGN_SIZE )) (PreH10 : (retval = 0)) (PreH11 : (retval = 0)) (PreH12 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH13 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH14 : (cached = (original.(mutex_holder) ))) (PreH15 : (mutex <> NULL_PTR)) (PreH16 : (resched = 0)) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH20 : ((original.(mutex_addr) ) = mutex)) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> waiter)
  **  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (&((mutex)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (mutex))) ”
.

Definition _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (resched <= INT_MAX)) (PreH3 : (saved >= INT_MIN)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (addr_aligned waiter ALIGN_SIZE )) (PreH6 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH7 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH8 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH9 : (addr_aligned waiter ALIGN_SIZE )) (PreH10 : (retval = 0)) (PreH11 : (retval = 0)) (PreH12 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH13 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH14 : (cached = (original.(mutex_holder) ))) (PreH15 : (mutex <> NULL_PTR)) (PreH16 : (resched = 0)) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH20 : ((original.(mutex_addr) ) = mutex)) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> waiter)
  **  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
.

Definition _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (saved: Z) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (resched <= INT_MAX)) (PreH3 : (saved >= INT_MIN)) (PreH4 : (resched >= INT_MIN)) (PreH5 : (addr_aligned waiter ALIGN_SIZE )) (PreH6 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH7 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH8 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH9 : (addr_aligned waiter ALIGN_SIZE )) (PreH10 : (retval = 0)) (PreH11 : (retval = 0)) (PreH12 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH13 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH14 : (cached = (original.(mutex_holder) ))) (PreH15 : (mutex <> NULL_PTR)) (PreH16 : (resched = 0)) (PreH17 : (Crtos_RTrans seen held )) (PreH18 : (current_task_running held )) (PreH19 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH20 : ((original.(mutex_addr) ) = mutex)) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((( &( "task" ) )) # Ptr  |-> waiter)
  **  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  ((( &( "resched" ) )) # Int  |-> resched)
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") (mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) (original.(mutex_pending_addrs) ) ) ”
.

Definition _MutexAbandon_partial_solve_wit_21_nonnull_oc_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (waiter = waiter)) (PreH3 : (addr_aligned waiter ALIGN_SIZE )) (PreH4 : ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH5 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest)))) (PreH6 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (addr_aligned waiter ALIGN_SIZE )) (PreH8 : (retval = 0)) (PreH9 : (retval = 0)) (PreH10 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH11 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH12 : (cached = (original.(mutex_holder) ))) (PreH13 : (mutex <> NULL_PTR)) (PreH14 : (resched = 0)) (PreH15 : (Crtos_RTrans seen held )) (PreH16 : (current_task_running held )) (PreH17 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH18 : ((original.(mutex_addr) ) = mutex)) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  (InsideCritical sg held )
|--
  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
  &&  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head ((original.(mutex_addr) )))) ”
  &&  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) (original.(mutex_pending_addrs) ) ) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (waiter)) = &((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  “ (retval = 0) ”
  &&  “ (retval = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  (os_inv sg (mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_21_nonnull_oc := _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure -> _MutexAbandon_partial_solve_wit_21_nonnull_oc_aux.

Definition _MutexAbandon_partial_solve_wit_22_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (retval: Z)  (PreH1 : (retval <> 0)) (PreH2 : (retval = 1)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH4 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH5 : (cached = (original.(mutex_holder) ))) (PreH6 : (mutex <> NULL_PTR)) (PreH7 : (resched = 0)) (PreH8 : (Crtos_RTrans seen held )) (PreH9 : (current_task_running held )) (PreH10 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH11 : ((original.(mutex_addr) ) = mutex)) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z))) ”
  &&  “ ((mutex_delete_find_addr ((original.(mutex_addr) )) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = 1) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_23_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (mutex: Z) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (resched: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH3 : (retval <> 0)) (PreH4 : (retval = 1)) (PreH5 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH6 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)) (PreH7 : (cached = (original.(mutex_holder) ))) (PreH8 : (mutex <> NULL_PTR)) (PreH9 : (resched = 0)) (PreH10 : (Crtos_RTrans seen held )) (PreH11 : (current_task_running held )) (PreH12 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH13 : ((original.(mutex_addr) ) = mutex)) (PreH14 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
  **  (InsideCritical sg held )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ (retval <> 0) ”
  &&  “ (retval = 1) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z))) ”
  &&  “ ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0) ”
  &&  “ (cached = (original.(mutex_holder) )) ”
  &&  “ (mutex <> NULL_PTR) ”
  &&  “ (resched = 0) ”
  &&  “ (Crtos_RTrans seen held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original))) ”
  &&  “ ((original.(mutex_addr) ) = mutex) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write ((original.(mutex_addr) )) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
  **  (InsideCritical sg held )
.

Definition _MutexAbandon_partial_solve_wit_24_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (released: VarGlobalState) (resched: Z)  (PreH1 : (resched = 1)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) )) (PreH3 : (Crtos_GTrans held released )),
  (InsideCritical sg held )
  **  (os_inv sg released )
|--
  “ (Crtos_GTrans held released ) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg released )
.

Definition _MutexAbandon_partial_solve_wit_25_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (released: VarGlobalState) (resched: Z)  (PreH1 : (resched = 0)) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )) (PreH3 : (Crtos_GTrans held released )),
  (InsideCritical sg held )
  **  (os_inv sg released )
|--
  “ (Crtos_GTrans held released ) ”
  &&  “ (resched = 0) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (released)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg released )
.

Definition _MutexAbandon_partial_solve_wit_26_nonnull_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (released: VarGlobalState) (resched: Z)  (PreH1 : (resched = 1)) (PreH2 : (resched = 1)) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) )) (PreH4 : (Crtos_GTrans held released )),
  (OutsideCritical sg released )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) ) ”
  &&  “ (resched = 1) ”
  &&  “ (resched = 1) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) unit) (LastSeen (released)) abs_ktask_assign (mutex_abandon_schedule_post (X)) ) ”
  &&  “ (Crtos_GTrans held released ) ”
  &&  (OutsideCritical sg released )
.

Definition _MutexAbandon_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg held )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg held )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
).

Definition _MutexAbandon_which_implies_wit_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg held )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
.

Definition _MutexAbandon_which_implies_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
.

Definition _MutexAbandon_which_implies_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
).

Definition _MutexAbandon_which_implies_wit_3_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
.

Definition _MutexAbandon_which_implies_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )) (PreH3 : (Crtos_RTrans seen held )) (PreH4 : (current_task_running held )),
  (os_inv sg held )
|--
  EX (desc: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (seen: VarGlobalState) (cached: Z) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (seen)) (mutex_abandon_after_get (sg) (mutex) (cached)) X )) (PreH3 : (Crtos_RTrans seen held )) (PreH4 : (current_task_running held )),
  (os_inv sg held )
|--
  EX (desc: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (desc.(tdExstatus) ))
  **  (wand (store_int (&((cached)  # "TaskDescriptor" ->ₛ "exstatus")) ((-KERROR))) (os_inv (sg) ((mutex_task_status (cached) ((-KERROR)) (held)))) )
).

Definition _MutexAbandon_which_implies_wit_5 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg held )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
).

Definition _MutexAbandon_which_implies_wit_5_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (held)) )
|--
  (os_inv sg held )
.

Definition _MutexAbandon_which_implies_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg held )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg held )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
).

Definition _MutexAbandon_which_implies_wit_6_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg held )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
.

Definition _MutexAbandon_which_implies_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
.

Definition _MutexAbandon_which_implies_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
).

Definition _MutexAbandon_which_implies_wit_8_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)) = 0)),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) ((unsigned_last_nbits (((original.(mutex_recursive_count) ) - 1 )) (8))) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
.

Definition _MutexAbandon_which_implies_wit_9 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
|--
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
).

Definition _MutexAbandon_which_implies_wit_9_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
|--
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
.

Definition _MutexAbandon_which_implies_wit_10 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  EX (waiter: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  EX (waiter: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (waiter) (rest))) ”
  &&  “ (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned waiter ALIGN_SIZE ) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
).

Definition _MutexAbandon_which_implies_wit_11 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
.

Definition _MutexAbandon_which_implies_wit_12 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
).

Definition _MutexAbandon_which_implies_wit_12_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (waiter)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (waiter)))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
.

Definition _MutexAbandon_which_implies_wit_13 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
).

Definition _MutexAbandon_which_implies_wit_13_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))) (PreH3 : (((held.(os_tasks) ).(task_desc_map) (waiter)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((waiter)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
.

Definition _MutexAbandon_which_implies_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (desc: TaskDescriptorAbs) (task: Z) ,
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
|--
  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
.

Definition _MutexAbandon_which_implies_wit_15 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z) (task: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> waiter)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (task = waiter) ”
  &&  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z) (task: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> waiter)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
|--
  “ (task = waiter) ”
  &&  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
).

Definition _MutexAbandon_which_implies_wit_15_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z) (task: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> waiter)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
|--
  “ (task = waiter) ”
.

Definition _MutexAbandon_which_implies_wit_15_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (waiter: Z) (desc: TaskDescriptorAbs) (mutex: Z) (task: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> waiter)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (waiter))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((task)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)))) )
|--
  (os_inv sg (mutex_abandon_write (mutex) ((original.(mutex_value) )) (1) (waiter) (((desc.(tdSchedMember) ).(tsmCurPrio) )) (held)) )
.

Definition _MutexAbandon_which_implies_wit_16 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
).

Definition _MutexAbandon_which_implies_wit_16_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
.

Definition _MutexAbandon_which_implies_wit_16_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : ((mutex_delete_find_addr (mutex) ((held.(os_mutexes) ))) = ((@Some MutexAbs) (original)))),
  ((@store_dll Z) (pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((held.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )) (held)))) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((mutex_abandon_write (mutex) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255) (held)))) )
.

Definition _MutexAbandon_which_implies_wit_17 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (seen: VarGlobalState) (held: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
.

(* Shallow FunAssertion specs for LinklistResume. *)
Definition LinklistResume_sig : FuncSig := ([ * struct "SysDoubleLinklistNode"], i32)%ctype.

Definition LinklistResume_general_ic : Spec LinklistResume_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (waiting: (@list Z)),
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )))
  (fun list_2 retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after ) ”
  &&  (os_inv sg after )))
  F.

Definition LinklistResume_null_ic : Spec LinklistResume_sig :=
  fun F =>
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 = NULL_PTR) ”
  &&  emp))
  (fun list_2 retval =>
  (“ (retval = (-INVALID)) ”
  &&  emp))
  F.

Definition LinklistResume_mutex_head_ic : Spec LinklistResume_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (waiting: (@list Z)),
ALL (mutex: Z),
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )))
  (fun list_2 retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after ) ”
  &&  (os_inv sg after )))
  F.

Definition LinklistResume_general_ic_entail_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) ,
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before ))
|--
EX (sg_2: StableGlobalState) (before_2: VarGlobalState) (waiting_2: (@list Z)) ,
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (waiting_2 <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before_2 waiting_2 ) ”
  &&  (os_inv sg_2 before_2 ))
  **
  (ALL (retval: Z),
  (EX (after_2: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before_2 after_2 ) ”
  &&  (os_inv sg_2 after_2 ))
  -*
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after ) ”
  &&  (os_inv sg after )))
.

Module Type VC_Correct.


Axiom proof_of__MutexAbandon_safety_wit_1_nonnull_oc : _MutexAbandon_safety_wit_1_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_2_null : _MutexAbandon_safety_wit_2_null.
Axiom proof_of__MutexAbandon_safety_wit_3_nonnull_oc : _MutexAbandon_safety_wit_3_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_4_null : _MutexAbandon_safety_wit_4_null.
Axiom proof_of__MutexAbandon_safety_wit_5_nonnull_oc : _MutexAbandon_safety_wit_5_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_6_null : _MutexAbandon_safety_wit_6_null.
Axiom proof_of__MutexAbandon_safety_wit_7_nonnull_oc : _MutexAbandon_safety_wit_7_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_8_null : _MutexAbandon_safety_wit_8_null.
Axiom proof_of__MutexAbandon_safety_wit_9_nonnull_oc : _MutexAbandon_safety_wit_9_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_10_null : _MutexAbandon_safety_wit_10_null.
Axiom proof_of__MutexAbandon_safety_wit_11_null : _MutexAbandon_safety_wit_11_null.
Axiom proof_of__MutexAbandon_safety_wit_12_null : _MutexAbandon_safety_wit_12_null.
Axiom proof_of__MutexAbandon_safety_wit_13_nonnull_oc : _MutexAbandon_safety_wit_13_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_14_nonnull_oc : _MutexAbandon_safety_wit_14_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_15_nonnull_oc : _MutexAbandon_safety_wit_15_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_16_nonnull_oc : _MutexAbandon_safety_wit_16_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_17_nonnull_oc : _MutexAbandon_safety_wit_17_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_18_nonnull_oc : _MutexAbandon_safety_wit_18_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_19_nonnull_oc : _MutexAbandon_safety_wit_19_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_20_nonnull_oc : _MutexAbandon_safety_wit_20_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_21_nonnull_oc : _MutexAbandon_safety_wit_21_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_22_nonnull_oc : _MutexAbandon_safety_wit_22_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_23_nonnull_oc : _MutexAbandon_safety_wit_23_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_24_nonnull_oc : _MutexAbandon_safety_wit_24_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_25_nonnull_oc : _MutexAbandon_safety_wit_25_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_26_nonnull_oc : _MutexAbandon_safety_wit_26_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_27_nonnull_oc : _MutexAbandon_safety_wit_27_nonnull_oc.
Axiom proof_of__MutexAbandon_safety_wit_28_nonnull_oc : _MutexAbandon_safety_wit_28_nonnull_oc.
Axiom proof_of__MutexAbandon_entail_wit_1_nonnull_oc : _MutexAbandon_entail_wit_1_nonnull_oc.
Axiom proof_of__MutexAbandon_entail_wit_2_null : _MutexAbandon_entail_wit_2_null.
Axiom proof_of__MutexAbandon_entail_wit_3_nonnull_oc : _MutexAbandon_entail_wit_3_nonnull_oc.
Axiom proof_of__MutexAbandon_entail_wit_4_nonnull_oc : _MutexAbandon_entail_wit_4_nonnull_oc.
Axiom proof_of__MutexAbandon_entail_wit_5_nonnull_oc : _MutexAbandon_entail_wit_5_nonnull_oc.
Axiom proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc : _MutexAbandon_entail_wit_6_1_nonnull_oc.
Axiom proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc : _MutexAbandon_entail_wit_6_2_nonnull_oc.
Axiom proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc : _MutexAbandon_entail_wit_6_3_nonnull_oc.
Axiom proof_of__MutexAbandon_return_wit_1_nonnull_oc : _MutexAbandon_return_wit_1_nonnull_oc.
Axiom proof_of__MutexAbandon_return_wit_2_nonnull_oc : _MutexAbandon_return_wit_2_nonnull_oc.
Axiom proof_of__MutexAbandon_return_wit_3_nonnull_oc : _MutexAbandon_return_wit_3_nonnull_oc.
Axiom proof_of__MutexAbandon_return_wit_4_null : _MutexAbandon_return_wit_4_null.
Axiom proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure.
Axiom proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc : _MutexAbandon_partial_solve_wit_1_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_2_nonnull_oc : _MutexAbandon_partial_solve_wit_2_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_3_nonnull_oc : _MutexAbandon_partial_solve_wit_3_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_4_nonnull_oc : _MutexAbandon_partial_solve_wit_4_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_5_nonnull_oc : _MutexAbandon_partial_solve_wit_5_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_6_nonnull_oc : _MutexAbandon_partial_solve_wit_6_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_7_nonnull_oc : _MutexAbandon_partial_solve_wit_7_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_8_nonnull_oc : _MutexAbandon_partial_solve_wit_8_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_9_nonnull_oc : _MutexAbandon_partial_solve_wit_9_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_10_nonnull_oc : _MutexAbandon_partial_solve_wit_10_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_11_nonnull_oc : _MutexAbandon_partial_solve_wit_11_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_12_nonnull_oc : _MutexAbandon_partial_solve_wit_12_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_13_nonnull_oc : _MutexAbandon_partial_solve_wit_13_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_14_nonnull_oc : _MutexAbandon_partial_solve_wit_14_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_15_nonnull_oc : _MutexAbandon_partial_solve_wit_15_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_16_nonnull_oc : _MutexAbandon_partial_solve_wit_16_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_17_nonnull_oc : _MutexAbandon_partial_solve_wit_17_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_18_nonnull_oc : _MutexAbandon_partial_solve_wit_18_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_19_nonnull_oc : _MutexAbandon_partial_solve_wit_19_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_20_nonnull_oc : _MutexAbandon_partial_solve_wit_20_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure.
Axiom proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc : _MutexAbandon_partial_solve_wit_21_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_22_nonnull_oc : _MutexAbandon_partial_solve_wit_22_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_23_nonnull_oc : _MutexAbandon_partial_solve_wit_23_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_24_nonnull_oc : _MutexAbandon_partial_solve_wit_24_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_25_nonnull_oc : _MutexAbandon_partial_solve_wit_25_nonnull_oc.
Axiom proof_of__MutexAbandon_partial_solve_wit_26_nonnull_oc : _MutexAbandon_partial_solve_wit_26_nonnull_oc.
Axiom proof_of__MutexAbandon_which_implies_wit_1 : _MutexAbandon_which_implies_wit_1.
Axiom proof_of__MutexAbandon_which_implies_wit_2 : _MutexAbandon_which_implies_wit_2.
Axiom proof_of__MutexAbandon_which_implies_wit_3 : _MutexAbandon_which_implies_wit_3.
Axiom proof_of__MutexAbandon_which_implies_wit_4 : _MutexAbandon_which_implies_wit_4.
Axiom proof_of__MutexAbandon_which_implies_wit_5 : _MutexAbandon_which_implies_wit_5.
Axiom proof_of__MutexAbandon_which_implies_wit_6 : _MutexAbandon_which_implies_wit_6.
Axiom proof_of__MutexAbandon_which_implies_wit_7 : _MutexAbandon_which_implies_wit_7.
Axiom proof_of__MutexAbandon_which_implies_wit_8 : _MutexAbandon_which_implies_wit_8.
Axiom proof_of__MutexAbandon_which_implies_wit_9 : _MutexAbandon_which_implies_wit_9.
Axiom proof_of__MutexAbandon_which_implies_wit_10 : _MutexAbandon_which_implies_wit_10.
Axiom proof_of__MutexAbandon_which_implies_wit_11 : _MutexAbandon_which_implies_wit_11.
Axiom proof_of__MutexAbandon_which_implies_wit_12 : _MutexAbandon_which_implies_wit_12.
Axiom proof_of__MutexAbandon_which_implies_wit_13 : _MutexAbandon_which_implies_wit_13.
Axiom proof_of__MutexAbandon_which_implies_wit_14 : _MutexAbandon_which_implies_wit_14.
Axiom proof_of__MutexAbandon_which_implies_wit_15 : _MutexAbandon_which_implies_wit_15.
Axiom proof_of__MutexAbandon_which_implies_wit_16 : _MutexAbandon_which_implies_wit_16.
Axiom proof_of__MutexAbandon_which_implies_wit_17 : _MutexAbandon_which_implies_wit_17.
Axiom proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.

End VC_Correct.
