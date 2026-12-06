From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.LinklistResumeAll_lib.
Local Open Scope sac.

(*----- Function LinklistResumeAll -----*)

Definition LinklistResumeAll_safety_wit_1_published_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (resume_all_queue_head (queue)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  ((( &( "lock" ) )) # UInt  |->_)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_2_null_oc :=
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  ((( &( "lock" ) )) # UInt  |->_)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_3_mutex_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (p)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  ((( &( "lock" ) )) # UInt  |->_)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_4_published_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (resume_all_queue_head (queue)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_5_null_oc :=
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_6_mutex_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (p)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_7_published_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (resume_all_queue_head (queue)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_8_null_oc :=
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_9_mutex_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (p)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_10_published_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (0 <= UINT_MAX)) (PreH3 : (0 >= 0)) (PreH4 : (list_2 <> NULL_PTR)) (PreH5 : (list_2 = (resume_all_queue_head (queue)))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_11_null_oc :=
forall (list_2: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (0 <= UINT_MAX)) (PreH3 : (0 >= 0)) (PreH4 : (list_2 = NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_12_mutex_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (0 <= UINT_MAX)) (PreH3 : (0 >= 0)) (PreH4 : (list_2 <> NULL_PTR)) (PreH5 : (list_2 = (mutex_pending_head (p)))) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_13_published_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 <> NULL_PTR)) (PreH6 : (list_2 = (resume_all_queue_head (queue)))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition LinklistResumeAll_safety_wit_14_null_oc :=
forall (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 = NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ False ”
.

Definition LinklistResumeAll_safety_wit_15_mutex_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 <> NULL_PTR)) (PreH6 : (list_2 = (mutex_pending_head (p)))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ False ”
.

Definition LinklistResumeAll_safety_wit_16_null_oc :=
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 = NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (10 <> (INT_MIN)) ”
.

Definition LinklistResumeAll_safety_wit_17_null_oc :=
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 = NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (10 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 10) ”
.

Definition LinklistResumeAll_safety_wit_18_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z))  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (Crtos_RTrans before held )) (PreH4 : (current_task_running held )) (PreH5 : (resume_queue_pending selected current remaining )) (PreH6 : (resume_queue_progress selected held current remaining )) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH8 : (Crtos_GTrans held current )),
  ((( &( "lock" ) )) # UInt  |-> saved)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (InsideCritical sg held )
  **  (os_inv sg current )
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition LinklistResumeAll_safety_wit_19_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z))  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (Crtos_RTrans before held )) (PreH4 : (current_task_running held )) (PreH5 : (resume_queue_pending selected current remaining )) (PreH6 : (resume_queue_progress selected held current remaining )) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH8 : (Crtos_GTrans held current )),
  ((( &( "lock" ) )) # UInt  |-> saved)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (InsideCritical sg held )
  **  (os_inv sg current )
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition LinklistResumeAll_safety_wit_20_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition LinklistResumeAll_safety_wit_21_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition LinklistResumeAll_safety_wit_22_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (1 <> (INT_MIN)) ”
.

Definition LinklistResumeAll_safety_wit_23_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ (1 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 1) ”
.

Definition LinklistResumeAll_safety_wit_24_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  (OutsideCritical sg after )
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_safety_wit_25_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  (OutsideCritical sg after )
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResumeAll_entail_wit_1_published_waiters_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (resume_all_queue_head (queue)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (0 <= UINT_MAX) ”
  &&  “ (0 >= 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (resume_all_queue_head (queue))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X ) ”
  &&  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (0 <= UINT_MAX)) (PreH2 : (0 >= 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (resume_all_queue_head (queue)))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (0 <= UINT_MAX)) (PreH2 : (0 >= 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (resume_all_queue_head (queue)))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  (NULL_PTR = 0)
.

Definition LinklistResumeAll_entail_wit_2_null_oc :=
(
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (NULL_PTR = 0) ”
  &&  “ (0 <= UINT_MAX) ”
  &&  “ (0 >= 0) ”
  &&  “ (list_2 = NULL_PTR) ”
  &&  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
) \/
(
forall (list_2: Z)  (PreH1 : (0 <= UINT_MAX)) (PreH2 : (0 >= 0)) (PreH3 : (list_2 = NULL_PTR)),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_2_null_oc_split_goal_1 :=
forall (list_2: Z)  (PreH1 : (0 <= UINT_MAX)) (PreH2 : (0 >= 0)) (PreH3 : (list_2 = NULL_PTR)),
  (NULL_PTR = 0)
.

Definition LinklistResumeAll_entail_wit_3_mutex_waiters_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (p)))) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (0 <= UINT_MAX) ”
  &&  “ (0 >= 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (p))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X ) ”
  &&  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "lock" ) )) # UInt  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (OutsideCritical sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (0 <= UINT_MAX)) (PreH2 : (0 >= 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (mutex_pending_head (p)))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (0 <= UINT_MAX)) (PreH2 : (0 >= 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (mutex_pending_head (p)))) (PreH5 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  (NULL_PTR = 0)
.

Definition LinklistResumeAll_entail_wit_4_published_waiters_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans before current )) (PreH2 : (current_task_running current )) (PreH3 : (list_2 <> 0)) (PreH4 : (NULL_PTR = 0)) (PreH5 : (0 <= UINT_MAX)) (PreH6 : (0 >= 0)) (PreH7 : (list_2 <> NULL_PTR)) (PreH8 : (list_2 = (resume_all_queue_head (queue)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
|--
  EX (held: VarGlobalState)  (waiting: (@list Z))  (selected: ResumeAllQueue) ,
  “ (list_2 <> 0) ”
  &&  “ (selected = queue) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected held waiting ) ”
  &&  “ (resume_queue_progress selected held held waiting ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans before current )) (PreH2 : (current_task_running current )) (PreH3 : (list_2 <> 0)) (PreH4 : (NULL_PTR = 0)) (PreH5 : (0 <= UINT_MAX)) (PreH6 : (0 >= 0)) (PreH7 : (list_2 <> NULL_PTR)) (PreH8 : (list_2 = (resume_all_queue_head (queue)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  TT && emp 
|--
  EX (held: VarGlobalState)  (waiting: (@list Z)) ,
  “ (resume_queue_pending queue current waiting ) ”
  &&  “ (resume_queue_progress queue current current waiting ) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_5_mutex_waiters_oc :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans before current )) (PreH2 : (current_task_running current )) (PreH3 : (list_2 <> 0)) (PreH4 : (NULL_PTR = 0)) (PreH5 : (0 <= UINT_MAX)) (PreH6 : (0 >= 0)) (PreH7 : (list_2 <> NULL_PTR)) (PreH8 : (list_2 = (mutex_pending_head (p)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> 0)
|--
  EX (held: VarGlobalState)  (waiting: (@list Z))  (selected: ResumeAllQueue) ,
  “ (list_2 <> 0) ”
  &&  “ (selected = (ResumeMutex (p))) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected held waiting ) ”
  &&  “ (resume_queue_progress selected held held waiting ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg held )
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans before current )) (PreH2 : (current_task_running current )) (PreH3 : (list_2 <> 0)) (PreH4 : (NULL_PTR = 0)) (PreH5 : (0 <= UINT_MAX)) (PreH6 : (0 >= 0)) (PreH7 : (list_2 <> NULL_PTR)) (PreH8 : (list_2 = (mutex_pending_head (p)))) (PreH9 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  TT && emp 
|--
  EX (held: VarGlobalState)  (waiting: (@list Z)) ,
  “ ((mutex_pending_head (p)) = (resume_all_queue_head ((ResumeMutex (p))))) ”
  &&  “ (resume_queue_pending (ResumeMutex (p)) current waiting ) ”
  &&  “ (resume_queue_progress (ResumeMutex (p)) current current waiting ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) ((ResumeMutex (p)))) X ) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_6_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (waiting: (@list Z)) (selected: ResumeAllQueue)  (PreH1 : (list_2 <> 0)) (PreH2 : (selected = queue)) (PreH3 : (list_2 = (resume_all_queue_head (selected)))) (PreH4 : (Crtos_RTrans before held )) (PreH5 : (current_task_running held )) (PreH6 : (resume_queue_pending selected held waiting )) (PreH7 : (resume_queue_progress selected held held waiting )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  EX (current: VarGlobalState)  (remaining: (@list Z)) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (waiting: (@list Z)) (selected: ResumeAllQueue)  (PreH1 : (list_2 <> 0)) (PreH2 : (selected = queue)) (PreH3 : (list_2 = (resume_all_queue_head (selected)))) (PreH4 : (Crtos_RTrans before held )) (PreH5 : (current_task_running held )) (PreH6 : (resume_queue_pending selected held waiting )) (PreH7 : (resume_queue_progress selected held held waiting )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )),
  TT && emp 
|--
  EX (current: VarGlobalState)  (remaining: (@list Z)) ,
  “ (resume_queue_pending queue held remaining ) ”
  &&  “ (resume_queue_progress queue held held remaining ) ”
  &&  “ (Crtos_GTrans held held ) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_7_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (waiting: (@list Z)) (selected: ResumeAllQueue)  (PreH1 : (list_2 <> 0)) (PreH2 : (selected = (ResumeMutex (p)))) (PreH3 : (list_2 = (resume_all_queue_head (selected)))) (PreH4 : (Crtos_RTrans before held )) (PreH5 : (current_task_running held )) (PreH6 : (resume_queue_pending selected held waiting )) (PreH7 : (resume_queue_progress selected held held waiting )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )),
  (InsideCritical sg held )
  **  (os_inv sg held )
|--
  EX (current: VarGlobalState)  (remaining: (@list Z)) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (waiting: (@list Z)) (selected: ResumeAllQueue)  (PreH1 : (list_2 <> 0)) (PreH2 : (selected = (ResumeMutex (p)))) (PreH3 : (list_2 = (resume_all_queue_head (selected)))) (PreH4 : (Crtos_RTrans before held )) (PreH5 : (current_task_running held )) (PreH6 : (resume_queue_pending selected held waiting )) (PreH7 : (resume_queue_progress selected held held waiting )) (PreH8 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )),
  TT && emp 
|--
  EX (current: VarGlobalState)  (remaining: (@list Z)) ,
  “ (resume_queue_pending (ResumeMutex (p)) held remaining ) ”
  &&  “ (resume_queue_progress (ResumeMutex (p)) held held remaining ) ”
  &&  “ (Crtos_GTrans held held ) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_8_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target (set_task_desc_exstatus (desc) ((-KERROR))) (mutex_delete_set_exstatus (target) (desc) (current)) after )) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= task_id)) (PreH5 : (task_id < 65536)) (PreH6 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH7 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH8 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH12 : (remaining = ((@cons Z) (target) (rest)))) (PreH13 : (next = (sched_link_of (target)))) (PreH14 : (addr_aligned target ALIGN_SIZE )) (PreH15 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (next <> list_2)) (PreH18 : ((resume_all_queue_head (selected)) <> 0)) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (os_world_wf sg current )) (PreH21 : (resume_queue_unique selected current )) (PreH22 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH23 : (list_2 <> 0)) (PreH24 : (list_2 = (resume_all_queue_head (selected)))) (PreH25 : (Crtos_RTrans before held )) (PreH26 : (current_task_running held )) (PreH27 : (resume_queue_pending selected current remaining )) (PreH28 : (resume_queue_progress selected held current remaining )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH30 : (Crtos_GTrans held current )),
  (os_inv sg after )
  **  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  (InsideCritical sg held )
|--
  EX (current_2: VarGlobalState)  (remaining_2: (@list Z)) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current_2 remaining_2 ) ”
  &&  “ (resume_queue_progress selected held current_2 remaining_2 ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current_2 ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (InsideCritical sg held )
  **  (os_inv sg current_2 )
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target (set_task_desc_exstatus (desc) ((-KERROR))) (mutex_delete_set_exstatus (target) (desc) (current)) after )) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= task_id)) (PreH5 : (task_id < 65536)) (PreH6 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH7 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH8 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH12 : (remaining = ((@cons Z) (target) (rest)))) (PreH13 : (next = (sched_link_of (target)))) (PreH14 : (addr_aligned target ALIGN_SIZE )) (PreH15 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (next <> list_2)) (PreH18 : ((resume_all_queue_head (selected)) <> 0)) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (os_world_wf sg current )) (PreH21 : (resume_queue_unique selected current )) (PreH22 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH23 : (list_2 <> 0)) (PreH24 : (list_2 = (resume_all_queue_head (selected)))) (PreH25 : (Crtos_RTrans before held )) (PreH26 : (current_task_running held )) (PreH27 : (resume_queue_pending selected current remaining )) (PreH28 : (resume_queue_progress selected held current remaining )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH30 : (Crtos_GTrans held current )),
  TT && emp 
|--
  EX (current_2: VarGlobalState)  (remaining_2: (@list Z)) ,
  “ ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected after remaining_2 ) ”
  &&  “ (resume_queue_progress selected held after remaining_2 ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_9_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target (set_task_desc_exstatus (desc) ((-KERROR))) (mutex_delete_set_exstatus (target) (desc) (current)) after )) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= task_id)) (PreH5 : (task_id < 65536)) (PreH6 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH7 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH8 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH12 : (remaining = ((@cons Z) (target) (rest)))) (PreH13 : (next = (sched_link_of (target)))) (PreH14 : (addr_aligned target ALIGN_SIZE )) (PreH15 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (next <> list_2)) (PreH18 : ((resume_all_queue_head (selected)) <> 0)) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (os_world_wf sg current )) (PreH21 : (resume_queue_unique selected current )) (PreH22 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH23 : (list_2 <> 0)) (PreH24 : (list_2 = (resume_all_queue_head (selected)))) (PreH25 : (Crtos_RTrans before held )) (PreH26 : (current_task_running held )) (PreH27 : (resume_queue_pending selected current remaining )) (PreH28 : (resume_queue_progress selected held current remaining )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH30 : (Crtos_GTrans held current )),
  (os_inv sg after )
  **  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  (InsideCritical sg held )
|--
  EX (current_2: VarGlobalState)  (remaining_2: (@list Z)) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current_2 remaining_2 ) ”
  &&  “ (resume_queue_progress selected held current_2 remaining_2 ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current_2 ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (InsideCritical sg held )
  **  (os_inv sg current_2 )
  **  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |->_)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target (set_task_desc_exstatus (desc) ((-KERROR))) (mutex_delete_set_exstatus (target) (desc) (current)) after )) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= task_id)) (PreH5 : (task_id < 65536)) (PreH6 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH7 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH8 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH12 : (remaining = ((@cons Z) (target) (rest)))) (PreH13 : (next = (sched_link_of (target)))) (PreH14 : (addr_aligned target ALIGN_SIZE )) (PreH15 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH16 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH17 : (next <> list_2)) (PreH18 : ((resume_all_queue_head (selected)) <> 0)) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (os_world_wf sg current )) (PreH21 : (resume_queue_unique selected current )) (PreH22 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH23 : (list_2 <> 0)) (PreH24 : (list_2 = (resume_all_queue_head (selected)))) (PreH25 : (Crtos_RTrans before held )) (PreH26 : (current_task_running held )) (PreH27 : (resume_queue_pending selected current remaining )) (PreH28 : (resume_queue_progress selected held current remaining )) (PreH29 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH30 : (Crtos_GTrans held current )),
  TT && emp 
|--
  EX (current_2: VarGlobalState)  (remaining_2: (@list Z)) ,
  “ ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected after remaining_2 ) ”
  &&  “ (resume_queue_progress selected held after remaining_2 ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_10_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : (next = list_2)) (PreH2 : ((resume_all_queue_head (selected)) <> 0)) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  (os_inv sg current )
  **  (InsideCritical sg held )
  **  ((( &( "node" ) )) # Ptr  |-> next)
|--
  EX (after: VarGlobalState) ,
  “ (Crtos_GTrans held after ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
  **  ((( &( "node" ) )) # Ptr  |->_)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : (next = list_2)) (PreH2 : ((resume_all_queue_head (selected)) <> 0)) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  emp
).

Definition LinklistResumeAll_entail_wit_11_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : (next = list_2)) (PreH2 : ((resume_all_queue_head (selected)) <> 0)) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  (os_inv sg current )
  **  (InsideCritical sg held )
  **  ((( &( "node" ) )) # Ptr  |-> next)
|--
  EX (after: VarGlobalState) ,
  “ (Crtos_GTrans held after ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
  **  ((( &( "node" ) )) # Ptr  |->_)
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : (next = list_2)) (PreH2 : ((resume_all_queue_head (selected)) <> 0)) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  emp
).

Definition LinklistResumeAll_return_wit_1_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (held: VarGlobalState) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  (OutsideCritical sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after_2 )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (held: VarGlobalState) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  TT && emp 
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition LinklistResumeAll_return_wit_2_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (held: VarGlobalState) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  (OutsideCritical sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after_2)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  (OutsideCritical sg after_2 )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (held: VarGlobalState) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  TT && emp 
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition LinklistResumeAll_return_wit_3_null_oc :=
(
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
) \/
(
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
).

Definition LinklistResumeAll_return_wit_3_null_oc_split_goal_1 :=
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 = NULL_PTR)),
  ((-10) = (-INVALID))
.

Definition LinklistResumeAll_partial_solve_wit_1_published_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 <> NULL_PTR)) (PreH6 : (list_2 = (resume_all_queue_head (queue)))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X )),
  (OutsideCritical sg before )
|--
  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (0 <= UINT_MAX) ”
  &&  “ (0 >= 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (resume_all_queue_head (queue))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (queue)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition LinklistResumeAll_partial_solve_wit_2_mutex_waiters_oc :=
forall (sg: StableGlobalState) (before: VarGlobalState) (p: Z) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (0 <= UINT_MAX)) (PreH4 : (0 >= 0)) (PreH5 : (list_2 <> NULL_PTR)) (PreH6 : (list_2 = (mutex_pending_head (p)))) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X )),
  (OutsideCritical sg before )
|--
  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (0 <= UINT_MAX) ”
  &&  “ (0 >= 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (p))) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_linklist_resume_all (sg) (p)) X ) ”
  &&  (OutsideCritical sg before )
.

Definition LinklistResumeAll_partial_solve_wit_3_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z))  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (Crtos_RTrans before held )) (PreH4 : (current_task_running held )) (PreH5 : (resume_queue_pending selected current remaining )) (PreH6 : (resume_queue_progress selected held current remaining )) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH8 : (Crtos_GTrans held current )),
  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (InsideCritical sg held )
  **  (os_inv sg current )
|--
  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_4_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z))  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (Crtos_RTrans before held )) (PreH4 : (current_task_running held )) (PreH5 : (resume_queue_pending selected current remaining )) (PreH6 : (resume_queue_progress selected held current remaining )) (PreH7 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH8 : (Crtos_GTrans held current )),
  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (InsideCritical sg held )
  **  (os_inv sg current )
|--
  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_5_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : ((resume_all_queue_head (selected)) <> 0)) (PreH2 : ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected)))) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((&(((resume_all_queue_head (selected)))  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
|--
  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_6_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : ((resume_all_queue_head (selected)) <> 0)) (PreH2 : ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected)))) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((&(((resume_all_queue_head (selected)))  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
|--
  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_7_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : ((resume_all_queue_head (selected)) <> 0)) (PreH2 : (resume_queue_pending selected current remaining )) (PreH3 : (os_world_wf sg current )) (PreH4 : (resume_queue_unique selected current )) (PreH5 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH6 : (list_2 <> 0)) (PreH7 : (list_2 = (resume_all_queue_head (selected)))) (PreH8 : (Crtos_RTrans before held )) (PreH9 : (current_task_running held )) (PreH10 : (resume_queue_pending selected current remaining )) (PreH11 : (resume_queue_progress selected held current remaining )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH13 : (Crtos_GTrans held current )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
|--
  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_8_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : ((resume_all_queue_head (selected)) <> 0)) (PreH2 : (resume_queue_pending selected current remaining )) (PreH3 : (os_world_wf sg current )) (PreH4 : (resume_queue_unique selected current )) (PreH5 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH6 : (list_2 <> 0)) (PreH7 : (list_2 = (resume_all_queue_head (selected)))) (PreH8 : (Crtos_RTrans before held )) (PreH9 : (current_task_running held )) (PreH10 : (resume_queue_pending selected current remaining )) (PreH11 : (resume_queue_progress selected held current remaining )) (PreH12 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH13 : (Crtos_GTrans held current )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
|--
  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_9_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : (next <> list_2)) (PreH2 : ((resume_all_queue_head (selected)) <> 0)) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg current )
  **  (InsideCritical sg held )
|--
  “ ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected))) ”
  &&  “ (next <> (resume_all_queue_head (selected))) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_10_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z)  (PreH1 : (next <> list_2)) (PreH2 : ((resume_all_queue_head (selected)) <> 0)) (PreH3 : (resume_queue_pending selected current remaining )) (PreH4 : (os_world_wf sg current )) (PreH5 : (resume_queue_unique selected current )) (PreH6 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH7 : (list_2 <> 0)) (PreH8 : (list_2 = (resume_all_queue_head (selected)))) (PreH9 : (Crtos_RTrans before held )) (PreH10 : (current_task_running held )) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (resume_queue_progress selected held current remaining )) (PreH13 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH14 : (Crtos_GTrans held current )),
  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg current )
  **  (InsideCritical sg held )
|--
  “ ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected))) ”
  &&  “ (next <> (resume_all_queue_head (selected))) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_11_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected)))) (PreH2 : (remaining = ((@cons Z) (target) (rest)))) (PreH3 : (next = (sched_link_of (target)))) (PreH4 : (addr_aligned target ALIGN_SIZE )) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (next <> list_2)) (PreH8 : ((resume_all_queue_head (selected)) <> 0)) (PreH9 : (resume_queue_pending selected current remaining )) (PreH10 : (os_world_wf sg current )) (PreH11 : (resume_queue_unique selected current )) (PreH12 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH13 : (list_2 <> 0)) (PreH14 : (list_2 = (resume_all_queue_head (selected)))) (PreH15 : (Crtos_RTrans before held )) (PreH16 : (current_task_running held )) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (resume_queue_progress selected held current remaining )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH20 : (Crtos_GTrans held current )),
  (os_inv sg current )
  **  (InsideCritical sg held )
|--
  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_12_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : ((resume_all_queue_head (selected)) = (resume_all_queue_head (selected)))) (PreH2 : (remaining = ((@cons Z) (target) (rest)))) (PreH3 : (next = (sched_link_of (target)))) (PreH4 : (addr_aligned target ALIGN_SIZE )) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (next <> list_2)) (PreH8 : ((resume_all_queue_head (selected)) <> 0)) (PreH9 : (resume_queue_pending selected current remaining )) (PreH10 : (os_world_wf sg current )) (PreH11 : (resume_queue_unique selected current )) (PreH12 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH13 : (list_2 <> 0)) (PreH14 : (list_2 = (resume_all_queue_head (selected)))) (PreH15 : (Crtos_RTrans before held )) (PreH16 : (current_task_running held )) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (resume_queue_progress selected held current remaining )) (PreH19 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH20 : (Crtos_GTrans held current )),
  (os_inv sg current )
  **  (InsideCritical sg held )
|--
  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_13_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target ALIGN_SIZE )) (PreH2 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (remaining = ((@cons Z) (target) (rest)))) (PreH4 : (next = (sched_link_of (target)))) (PreH5 : (addr_aligned target ALIGN_SIZE )) (PreH6 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (next <> list_2)) (PreH9 : ((resume_all_queue_head (selected)) <> 0)) (PreH10 : (resume_queue_pending selected current remaining )) (PreH11 : (os_world_wf sg current )) (PreH12 : (resume_queue_unique selected current )) (PreH13 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH14 : (list_2 <> 0)) (PreH15 : (list_2 = (resume_all_queue_head (selected)))) (PreH16 : (Crtos_RTrans before held )) (PreH17 : (current_task_running held )) (PreH18 : (resume_queue_pending selected current remaining )) (PreH19 : (resume_queue_progress selected held current remaining )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH21 : (Crtos_GTrans held current )),
  (os_inv sg current )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_14_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target ALIGN_SIZE )) (PreH2 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (remaining = ((@cons Z) (target) (rest)))) (PreH4 : (next = (sched_link_of (target)))) (PreH5 : (addr_aligned target ALIGN_SIZE )) (PreH6 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (next <> list_2)) (PreH9 : ((resume_all_queue_head (selected)) <> 0)) (PreH10 : (resume_queue_pending selected current remaining )) (PreH11 : (os_world_wf sg current )) (PreH12 : (resume_queue_unique selected current )) (PreH13 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH14 : (list_2 <> 0)) (PreH15 : (list_2 = (resume_all_queue_head (selected)))) (PreH16 : (Crtos_RTrans before held )) (PreH17 : (current_task_running held )) (PreH18 : (resume_queue_pending selected current remaining )) (PreH19 : (resume_queue_progress selected held current remaining )) (PreH20 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH21 : (Crtos_GTrans held current )),
  (os_inv sg current )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg current )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_15_live_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((-1) = (-KERROR)) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (saved <= UINT_MAX)) (PreH2 : (saved >= 0)) (PreH3 : ((-1) <= INT_MAX)) (PreH4 : ((-1) >= INT_MIN)) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (remaining = ((@cons Z) (target) (rest)))) (PreH9 : (next = (sched_link_of (target)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (next <> list_2)) (PreH14 : ((resume_all_queue_head (selected)) <> 0)) (PreH15 : (resume_queue_pending selected current remaining )) (PreH16 : (os_world_wf sg current )) (PreH17 : (resume_queue_unique selected current )) (PreH18 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH19 : (list_2 <> 0)) (PreH20 : (list_2 = (resume_all_queue_head (selected)))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : (resume_queue_pending selected current remaining )) (PreH24 : (resume_queue_progress selected held current remaining )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH26 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((-1) = (-KERROR)) ”
).

Definition LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (saved <= UINT_MAX)) (PreH2 : (saved >= 0)) (PreH3 : ((-1) <= INT_MAX)) (PreH4 : ((-1) >= INT_MIN)) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (remaining = ((@cons Z) (target) (rest)))) (PreH9 : (next = (sched_link_of (target)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (next <> list_2)) (PreH14 : ((resume_all_queue_head (selected)) <> 0)) (PreH15 : (resume_queue_pending selected current remaining )) (PreH16 : (os_world_wf sg current )) (PreH17 : (resume_queue_unique selected current )) (PreH18 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH19 : (list_2 <> 0)) (PreH20 : (list_2 = (resume_all_queue_head (selected)))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : (resume_queue_pending selected current remaining )) (PreH24 : (resume_queue_progress selected held current remaining )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH26 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((-1) = (-KERROR)) ”
.

Definition LinklistResumeAll_partial_solve_wit_15_live_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_15_live := LinklistResumeAll_partial_solve_wit_15_live_pure -> LinklistResumeAll_partial_solve_wit_15_live_aux.

Definition LinklistResumeAll_partial_solve_wit_16_live_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((-1) = (-KERROR)) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (saved <= UINT_MAX)) (PreH2 : (saved >= 0)) (PreH3 : ((-1) <= INT_MAX)) (PreH4 : ((-1) >= INT_MIN)) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (remaining = ((@cons Z) (target) (rest)))) (PreH9 : (next = (sched_link_of (target)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (next <> list_2)) (PreH14 : ((resume_all_queue_head (selected)) <> 0)) (PreH15 : (resume_queue_pending selected current remaining )) (PreH16 : (os_world_wf sg current )) (PreH17 : (resume_queue_unique selected current )) (PreH18 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH19 : (list_2 <> 0)) (PreH20 : (list_2 = (resume_all_queue_head (selected)))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : (resume_queue_pending selected current remaining )) (PreH24 : (resume_queue_progress selected held current remaining )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH26 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((-1) = (-KERROR)) ”
).

Definition LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (saved: Z) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (saved <= UINT_MAX)) (PreH2 : (saved >= 0)) (PreH3 : ((-1) <= INT_MAX)) (PreH4 : ((-1) >= INT_MIN)) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (remaining = ((@cons Z) (target) (rest)))) (PreH9 : (next = (sched_link_of (target)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (next <> list_2)) (PreH14 : ((resume_all_queue_head (selected)) <> 0)) (PreH15 : (resume_queue_pending selected current remaining )) (PreH16 : (os_world_wf sg current )) (PreH17 : (resume_queue_unique selected current )) (PreH18 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH19 : (list_2 <> 0)) (PreH20 : (list_2 = (resume_all_queue_head (selected)))) (PreH21 : (Crtos_RTrans before held )) (PreH22 : (current_task_running held )) (PreH23 : (resume_queue_pending selected current remaining )) (PreH24 : (resume_queue_progress selected held current remaining )) (PreH25 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH26 : (Crtos_GTrans held current )),
  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((( &( "list" ) )) # Ptr  |-> (resume_all_queue_head (selected)))
  **  ((( &( "lock" ) )) # UInt  |-> saved)
  **  (InsideCritical sg held )
|--
  “ ((-1) = (-KERROR)) ”
.

Definition LinklistResumeAll_partial_solve_wit_16_live_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-1))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_16_live := LinklistResumeAll_partial_solve_wit_16_live_pure -> LinklistResumeAll_partial_solve_wit_16_live_aux.

Definition LinklistResumeAll_partial_solve_wit_17_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_18_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : (remaining = ((@cons Z) (target) (rest)))) (PreH5 : (next = (sched_link_of (target)))) (PreH6 : (addr_aligned target ALIGN_SIZE )) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH9 : (next <> list_2)) (PreH10 : ((resume_all_queue_head (selected)) <> 0)) (PreH11 : (resume_queue_pending selected current remaining )) (PreH12 : (os_world_wf sg current )) (PreH13 : (resume_queue_unique selected current )) (PreH14 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH15 : (list_2 <> 0)) (PreH16 : (list_2 = (resume_all_queue_head (selected)))) (PreH17 : (Crtos_RTrans before held )) (PreH18 : (current_task_running held )) (PreH19 : (resume_queue_pending selected current remaining )) (PreH20 : (resume_queue_progress selected held current remaining )) (PreH21 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH22 : (Crtos_GTrans held current )),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_19_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (0 <= task_id)) (PreH3 : (task_id < 65536)) (PreH4 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH5 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH6 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : (remaining = ((@cons Z) (target) (rest)))) (PreH11 : (next = (sched_link_of (target)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (next <> list_2)) (PreH16 : ((resume_all_queue_head (selected)) <> 0)) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (os_world_wf sg current )) (PreH19 : (resume_queue_unique selected current )) (PreH20 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH21 : (list_2 <> 0)) (PreH22 : (list_2 = (resume_all_queue_head (selected)))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : (resume_queue_pending selected current remaining )) (PreH26 : (resume_queue_progress selected held current remaining )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH28 : (Crtos_GTrans held current )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_20_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (0 <= task_id)) (PreH3 : (task_id < 65536)) (PreH4 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH5 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH6 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : (remaining = ((@cons Z) (target) (rest)))) (PreH11 : (next = (sched_link_of (target)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (next <> list_2)) (PreH16 : ((resume_all_queue_head (selected)) <> 0)) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (os_world_wf sg current )) (PreH19 : (resume_queue_unique selected current )) (PreH20 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH21 : (list_2 <> 0)) (PreH22 : (list_2 = (resume_all_queue_head (selected)))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : (resume_queue_pending selected current remaining )) (PreH26 : (resume_queue_progress selected held current remaining )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH28 : (Crtos_GTrans held current )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_21_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (0 <= task_id)) (PreH3 : (task_id < 65536)) (PreH4 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH5 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH6 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : (remaining = ((@cons Z) (target) (rest)))) (PreH11 : (next = (sched_link_of (target)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (next <> list_2)) (PreH16 : ((resume_all_queue_head (selected)) <> 0)) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (os_world_wf sg current )) (PreH19 : (resume_queue_unique selected current )) (PreH20 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH21 : (list_2 <> 0)) (PreH22 : (list_2 = (resume_all_queue_head (selected)))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : (resume_queue_pending selected current remaining )) (PreH26 : (resume_queue_progress selected held current remaining )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH28 : (Crtos_GTrans held current )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_22_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (0 <= task_id)) (PreH3 : (task_id < 65536)) (PreH4 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH5 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH6 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : (remaining = ((@cons Z) (target) (rest)))) (PreH11 : (next = (sched_link_of (target)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (next <> list_2)) (PreH16 : ((resume_all_queue_head (selected)) <> 0)) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (os_world_wf sg current )) (PreH19 : (resume_queue_unique selected current )) (PreH20 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH21 : (list_2 <> 0)) (PreH22 : (list_2 = (resume_all_queue_head (selected)))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : (resume_queue_pending selected current remaining )) (PreH26 : (resume_queue_progress selected held current remaining )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH28 : (Crtos_GTrans held current )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_23_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (0 <= task_id)) (PreH3 : (task_id < 65536)) (PreH4 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH5 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH6 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : (remaining = ((@cons Z) (target) (rest)))) (PreH11 : (next = (sched_link_of (target)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (next <> list_2)) (PreH16 : ((resume_all_queue_head (selected)) <> 0)) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (os_world_wf sg current )) (PreH19 : (resume_queue_unique selected current )) (PreH20 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH21 : (list_2 <> 0)) (PreH22 : (list_2 = (resume_all_queue_head (selected)))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : (resume_queue_pending selected current remaining )) (PreH26 : (resume_queue_progress selected held current remaining )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH28 : (Crtos_GTrans held current )),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
|--
  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_24_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (0 <= task_id)) (PreH3 : (task_id < 65536)) (PreH4 : (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target )) (PreH5 : ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR))))))) (PreH6 : ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH7 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : (remaining = ((@cons Z) (target) (rest)))) (PreH11 : (next = (sched_link_of (target)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH14 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH15 : (next <> list_2)) (PreH16 : ((resume_all_queue_head (selected)) <> 0)) (PreH17 : (resume_queue_pending selected current remaining )) (PreH18 : (os_world_wf sg current )) (PreH19 : (resume_queue_unique selected current )) (PreH20 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )) (PreH21 : (list_2 <> 0)) (PreH22 : (list_2 = (resume_all_queue_head (selected)))) (PreH23 : (Crtos_RTrans before held )) (PreH24 : (current_task_running held )) (PreH25 : (resume_queue_pending selected current remaining )) (PreH26 : (resume_queue_progress selected held current remaining )) (PreH27 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X )) (PreH28 : (Crtos_GTrans held current )),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
|--
  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (next = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (next <> list_2) ”
  &&  “ ((resume_all_queue_head (selected)) <> 0) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (Crtos_RTrans before held ) ”
  &&  “ (current_task_running held ) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (resume_queue_progress selected held current remaining ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) (abs_resume_all_queue (sg) (selected)) X ) ”
  &&  “ (Crtos_GTrans held current ) ”
  &&  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
  **  (InsideCritical sg held )
.

Definition LinklistResumeAll_partial_solve_wit_25_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (held: VarGlobalState) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  (InsideCritical sg held )
  **  (os_inv sg after )
|--
  “ (Crtos_GTrans held after ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
.

Definition LinklistResumeAll_partial_solve_wit_26_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (held: VarGlobalState) (selected: ResumeAllQueue) (after: VarGlobalState)  (PreH1 : (Crtos_GTrans held after )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X )),
  (InsideCritical sg held )
  **  (os_inv sg after )
|--
  “ (Crtos_GTrans held after ) ”
  &&  “ (Crtos_GTrans held after ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (KOK)) X ) ”
  &&  (InsideCritical sg held )
  **  (os_inv sg after )
.

Definition LinklistResumeAll_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (resume_queue_pending selected current remaining )),
  (os_inv sg current )
|--
  EX (next: Z) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (resume_queue_pending selected current remaining )),
  (os_inv sg current )
|--
  EX (next: Z) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
).

Definition LinklistResumeAll_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (resume_queue_pending selected current remaining )),
  (os_inv sg current )
|--
  EX (next: Z) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (list_2 = (resume_all_queue_head (selected)))) (PreH3 : (resume_queue_pending selected current remaining )),
  (os_inv sg current )
|--
  EX (next: Z) ,
  “ (list_2 <> 0) ”
  &&  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (resume_queue_pending selected current remaining ) ”
  &&  “ (os_world_wf sg current ) ”
  &&  “ (resume_queue_unique selected current ) ”
  &&  “ (resume_next_select current (resume_all_queue_head (selected)) remaining next ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
).

Definition LinklistResumeAll_which_implies_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
|--
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
.

Definition LinklistResumeAll_which_implies_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
|--
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
.

Definition LinklistResumeAll_which_implies_wit_5 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
|--
  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
|--
  (os_inv sg current )
).

Definition LinklistResumeAll_which_implies_wit_5_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
|--
  (os_inv sg current )
.

Definition LinklistResumeAll_which_implies_wit_6 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
|--
  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
|--
  (os_inv sg current )
).

Definition LinklistResumeAll_which_implies_wit_6_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (list_2: Z) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (next: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (mutex_resume_next_restore sg current (resume_all_queue_head (selected)) next )
|--
  (os_inv sg current )
.

Definition LinklistResumeAll_which_implies_wit_7 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (list_2: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))) (PreH2 : (next <> list_2)) (PreH3 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )),
  TT && emp 
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  emp
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (list_2: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))) (PreH2 : (next <> list_2)) (PreH3 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )),
  TT && emp 
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  emp
).

Definition LinklistResumeAll_which_implies_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (list_2: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))) (PreH2 : (next <> list_2)) (PreH3 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )),
  TT && emp 
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (list_2 = (resume_all_queue_head (selected))) ”
  &&  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  emp
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (remaining: (@list Z)) (next: Z) (list_2: Z)  (PreH1 : (list_2 = (resume_all_queue_head (selected)))) (PreH2 : (next <> list_2)) (PreH3 : (resume_next_select current (resume_all_queue_head (selected)) remaining next )),
  TT && emp 
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (remaining = ((@cons Z) (target) (rest))) ”
  &&  “ (next = (sched_link_of (target))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  emp
).

Definition LinklistResumeAll_which_implies_wit_9 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg current )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg current )
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
).

Definition LinklistResumeAll_which_implies_wit_9_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg current )
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
.

Definition LinklistResumeAll_which_implies_wit_10 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg current )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg current )
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
).

Definition LinklistResumeAll_which_implies_wit_10_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))),
  (os_inv sg current )
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (tdExstatus (desc)))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
.

Definition LinklistResumeAll_which_implies_wit_11 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-KERROR) <= INT_MAX)) (PreH2 : ((-KERROR) >= INT_MIN)),
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
).

Definition LinklistResumeAll_which_implies_wit_11_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-KERROR) <= INT_MAX)) (PreH2 : ((-KERROR) >= INT_MIN)),
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
.

Definition LinklistResumeAll_which_implies_wit_12 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-KERROR) <= INT_MAX)) (PreH2 : ((-KERROR) >= INT_MIN)),
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
).

Definition LinklistResumeAll_which_implies_wit_12_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : ((-KERROR) <= INT_MAX)) (PreH2 : ((-KERROR) >= INT_MIN)),
  ((&((target)  # "TaskDescriptor" ->ₛ "exstatus")) # Int  |-> (-KERROR))
  **  (mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target (-KERROR) )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
.

Definition LinklistResumeAll_which_implies_wit_13 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
|--
  EX (task_id: Z) ,
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
|--
  EX (task_id: Z) ,
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
).

Definition LinklistResumeAll_which_implies_wit_14 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
|--
  EX (task_id: Z) ,
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
|--
  EX (task_id: Z) ,
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg (mutex_delete_set_exstatus (target) (desc) (current)) task_id target ) ”
  &&  “ ((((mutex_delete_set_exstatus (target) (desc) (current)).(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) ((set_task_desc_exstatus (desc) ((-KERROR)))))) ”
  &&  “ ((((set_task_desc_exstatus (desc) ((-KERROR))).(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
).

Definition LinklistResumeAll_which_implies_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
.

Definition LinklistResumeAll_which_implies_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
.

Definition LinklistResumeAll_which_implies_wit_17 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
).

Definition LinklistResumeAll_which_implies_wit_17_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
.

Definition LinklistResumeAll_which_implies_wit_18 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
).

Definition LinklistResumeAll_which_implies_wit_18_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (queue: ResumeAllQueue) (held: VarGlobalState) (selected: ResumeAllQueue) (current: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (mutex_resume_id_restore sg (mutex_delete_set_exstatus (target) (desc) (current)) target task_id )
|--
  (os_inv sg (mutex_delete_set_exstatus (target) (desc) (current)) )
.

(* Shallow FunAssertion specs for LinklistResumeAll. *)
Definition LinklistResumeAll_sig : FuncSig := ([ * struct "SysDoubleLinklistNode"], i32)%ctype.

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

(* Shallow FunAssertion specs for KTaskWakeup. *)
Definition KTaskWakeup_sig : FuncSig := ([i32], i32)%ctype.

Definition KTaskWakeup_wakeup_by_id_ic : Spec KTaskWakeup_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
HoareFun ([i32], i32)%ctype
  (fun id =>
  (“ (id < 65536) ”
  &&  (os_inv sg before )))
  (fun id retval =>
(orp
  (EX (task: Z)  (desc: TaskDescriptorAbs)  (after: VarGlobalState) ,
  “ (task <> 0) ”
  &&  “ (get_task_with_idnode_success sg before id task ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) <> TSK_SUSPEND) ”
  &&  “ (retval = (-KERROR)) ”
  &&  “ (after = before) ”
  &&  (os_inv sg after ))
  (EX (task_2: Z)  (desc_2: TaskDescriptorAbs)  (after_2: VarGlobalState) ,
  “ (task_2 <> 0) ”
  &&  “ (get_task_with_idnode_success sg before id task_2 ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (task_2)) = ((@Some TaskDescriptorAbs) (desc_2))) ”
  &&  “ (((desc_2.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (retval = KOK) ”
  &&  “ (ktask_wakeup_step task_2 desc_2 before after_2 ) ”
  &&  (os_inv sg after_2 ))))
  F.

Definition KTaskWakeup_registered_suspended_ic : Spec KTaskWakeup_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (task: Z),
ALL (desc: TaskDescriptorAbs),
HoareFun ([i32], i32)%ctype
  (fun id =>
  (“ (id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before id task ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  (os_inv sg before )))
  (fun id retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (ktask_wakeup_step task desc before after ) ”
  &&  (os_inv sg after )))
  F.

Definition KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (desc: TaskDescriptorAbs) (id: Z) ,
  (“ (id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before id task ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  (os_inv sg before ))
|--
EX (sg_2: StableGlobalState) (before_2: VarGlobalState) ,
  (“ (id < 65536) ”
  &&  (os_inv sg_2 before_2 ))
  **
  (ALL (retval: Z),
(orp
  (EX (task_2: Z)  (desc_2: TaskDescriptorAbs)  (after_2: VarGlobalState) ,
  “ (task_2 <> 0) ”
  &&  “ (get_task_with_idnode_success sg_2 before_2 id task_2 ) ”
  &&  “ (((before_2.(os_tasks) ).(task_desc_map) (task_2)) = ((@Some TaskDescriptorAbs) (desc_2))) ”
  &&  “ (((desc_2.(tdSchedMember) ).(tsmStat) ) <> TSK_SUSPEND) ”
  &&  “ (retval = (-KERROR)) ”
  &&  “ (after_2 = before_2) ”
  &&  (os_inv sg_2 after_2 ))
  (EX (task_3: Z)  (desc_3: TaskDescriptorAbs)  (after_3: VarGlobalState) ,
  “ (task_3 <> 0) ”
  &&  “ (get_task_with_idnode_success sg_2 before_2 id task_3 ) ”
  &&  “ (((before_2.(os_tasks) ).(task_desc_map) (task_3)) = ((@Some TaskDescriptorAbs) (desc_3))) ”
  &&  “ (((desc_3.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (retval = KOK) ”
  &&  “ (ktask_wakeup_step task_3 desc_3 before_2 after_3 ) ”
  &&  (os_inv sg_2 after_3 )))
  -*
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (ktask_wakeup_step task desc before after ) ”
  &&  (os_inv sg after )))
.

Module Type VC_Correct.


Axiom proof_of_LinklistResumeAll_safety_wit_1_published_waiters_oc : LinklistResumeAll_safety_wit_1_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_2_null_oc : LinklistResumeAll_safety_wit_2_null_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_3_mutex_waiters_oc : LinklistResumeAll_safety_wit_3_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_4_published_waiters_oc : LinklistResumeAll_safety_wit_4_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_5_null_oc : LinklistResumeAll_safety_wit_5_null_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_6_mutex_waiters_oc : LinklistResumeAll_safety_wit_6_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_7_published_waiters_oc : LinklistResumeAll_safety_wit_7_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_8_null_oc : LinklistResumeAll_safety_wit_8_null_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_9_mutex_waiters_oc : LinklistResumeAll_safety_wit_9_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_10_published_waiters_oc : LinklistResumeAll_safety_wit_10_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_11_null_oc : LinklistResumeAll_safety_wit_11_null_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_12_mutex_waiters_oc : LinklistResumeAll_safety_wit_12_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_13_published_waiters_oc : LinklistResumeAll_safety_wit_13_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_14_null_oc : LinklistResumeAll_safety_wit_14_null_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_15_mutex_waiters_oc : LinklistResumeAll_safety_wit_15_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_16_null_oc : LinklistResumeAll_safety_wit_16_null_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_17_null_oc : LinklistResumeAll_safety_wit_17_null_oc.
Axiom proof_of_LinklistResumeAll_safety_wit_18_live : LinklistResumeAll_safety_wit_18_live.
Axiom proof_of_LinklistResumeAll_safety_wit_19_live : LinklistResumeAll_safety_wit_19_live.
Axiom proof_of_LinklistResumeAll_safety_wit_20_live : LinklistResumeAll_safety_wit_20_live.
Axiom proof_of_LinklistResumeAll_safety_wit_21_live : LinklistResumeAll_safety_wit_21_live.
Axiom proof_of_LinklistResumeAll_safety_wit_22_live : LinklistResumeAll_safety_wit_22_live.
Axiom proof_of_LinklistResumeAll_safety_wit_23_live : LinklistResumeAll_safety_wit_23_live.
Axiom proof_of_LinklistResumeAll_safety_wit_24_live : LinklistResumeAll_safety_wit_24_live.
Axiom proof_of_LinklistResumeAll_safety_wit_25_live : LinklistResumeAll_safety_wit_25_live.
Axiom proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc : LinklistResumeAll_entail_wit_1_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_entail_wit_2_null_oc : LinklistResumeAll_entail_wit_2_null_oc.
Axiom proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc : LinklistResumeAll_entail_wit_3_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc : LinklistResumeAll_entail_wit_4_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc : LinklistResumeAll_entail_wit_5_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_entail_wit_6_live : LinklistResumeAll_entail_wit_6_live.
Axiom proof_of_LinklistResumeAll_entail_wit_7_live : LinklistResumeAll_entail_wit_7_live.
Axiom proof_of_LinklistResumeAll_entail_wit_8_live : LinklistResumeAll_entail_wit_8_live.
Axiom proof_of_LinklistResumeAll_entail_wit_9_live : LinklistResumeAll_entail_wit_9_live.
Axiom proof_of_LinklistResumeAll_entail_wit_10_live : LinklistResumeAll_entail_wit_10_live.
Axiom proof_of_LinklistResumeAll_entail_wit_11_live : LinklistResumeAll_entail_wit_11_live.
Axiom proof_of_LinklistResumeAll_return_wit_1_live : LinklistResumeAll_return_wit_1_live.
Axiom proof_of_LinklistResumeAll_return_wit_2_live : LinklistResumeAll_return_wit_2_live.
Axiom proof_of_LinklistResumeAll_return_wit_3_null_oc : LinklistResumeAll_return_wit_3_null_oc.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_1_published_waiters_oc : LinklistResumeAll_partial_solve_wit_1_published_waiters_oc.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_2_mutex_waiters_oc : LinklistResumeAll_partial_solve_wit_2_mutex_waiters_oc.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_3_live : LinklistResumeAll_partial_solve_wit_3_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_4_live : LinklistResumeAll_partial_solve_wit_4_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_5_live : LinklistResumeAll_partial_solve_wit_5_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_6_live : LinklistResumeAll_partial_solve_wit_6_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_7_live : LinklistResumeAll_partial_solve_wit_7_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_8_live : LinklistResumeAll_partial_solve_wit_8_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_9_live : LinklistResumeAll_partial_solve_wit_9_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_10_live : LinklistResumeAll_partial_solve_wit_10_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_11_live : LinklistResumeAll_partial_solve_wit_11_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_12_live : LinklistResumeAll_partial_solve_wit_12_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_13_live : LinklistResumeAll_partial_solve_wit_13_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_14_live : LinklistResumeAll_partial_solve_wit_14_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure : LinklistResumeAll_partial_solve_wit_15_live_pure.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_15_live : LinklistResumeAll_partial_solve_wit_15_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure : LinklistResumeAll_partial_solve_wit_16_live_pure.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_16_live : LinklistResumeAll_partial_solve_wit_16_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_17_live : LinklistResumeAll_partial_solve_wit_17_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_18_live : LinklistResumeAll_partial_solve_wit_18_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_19_live : LinklistResumeAll_partial_solve_wit_19_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_20_live : LinklistResumeAll_partial_solve_wit_20_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_21_live : LinklistResumeAll_partial_solve_wit_21_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_22_live : LinklistResumeAll_partial_solve_wit_22_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_23_live : LinklistResumeAll_partial_solve_wit_23_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_24_live : LinklistResumeAll_partial_solve_wit_24_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_25_live : LinklistResumeAll_partial_solve_wit_25_live.
Axiom proof_of_LinklistResumeAll_partial_solve_wit_26_live : LinklistResumeAll_partial_solve_wit_26_live.
Axiom proof_of_LinklistResumeAll_which_implies_wit_1 : LinklistResumeAll_which_implies_wit_1.
Axiom proof_of_LinklistResumeAll_which_implies_wit_2 : LinklistResumeAll_which_implies_wit_2.
Axiom proof_of_LinklistResumeAll_which_implies_wit_3 : LinklistResumeAll_which_implies_wit_3.
Axiom proof_of_LinklistResumeAll_which_implies_wit_4 : LinklistResumeAll_which_implies_wit_4.
Axiom proof_of_LinklistResumeAll_which_implies_wit_5 : LinklistResumeAll_which_implies_wit_5.
Axiom proof_of_LinklistResumeAll_which_implies_wit_6 : LinklistResumeAll_which_implies_wit_6.
Axiom proof_of_LinklistResumeAll_which_implies_wit_7 : LinklistResumeAll_which_implies_wit_7.
Axiom proof_of_LinklistResumeAll_which_implies_wit_8 : LinklistResumeAll_which_implies_wit_8.
Axiom proof_of_LinklistResumeAll_which_implies_wit_9 : LinklistResumeAll_which_implies_wit_9.
Axiom proof_of_LinklistResumeAll_which_implies_wit_10 : LinklistResumeAll_which_implies_wit_10.
Axiom proof_of_LinklistResumeAll_which_implies_wit_11 : LinklistResumeAll_which_implies_wit_11.
Axiom proof_of_LinklistResumeAll_which_implies_wit_12 : LinklistResumeAll_which_implies_wit_12.
Axiom proof_of_LinklistResumeAll_which_implies_wit_13 : LinklistResumeAll_which_implies_wit_13.
Axiom proof_of_LinklistResumeAll_which_implies_wit_14 : LinklistResumeAll_which_implies_wit_14.
Axiom proof_of_LinklistResumeAll_which_implies_wit_15 : LinklistResumeAll_which_implies_wit_15.
Axiom proof_of_LinklistResumeAll_which_implies_wit_16 : LinklistResumeAll_which_implies_wit_16.
Axiom proof_of_LinklistResumeAll_which_implies_wit_17 : LinklistResumeAll_which_implies_wit_17.
Axiom proof_of_LinklistResumeAll_which_implies_wit_18 : LinklistResumeAll_which_implies_wit_18.
Axiom proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.
Axiom proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.

End VC_Correct.
