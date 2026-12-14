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
Require Import CRTOS_Verify.VC.semaphore.LinklistResume_lib.
Local Open Scope sac.

(*----- Function LinklistResume -----*)

Definition LinklistResume_safety_wit_1_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (waiting <> (@nil Z))) (PreH3 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_2_null_ic :=
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_3_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (mutex)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_4_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (semaphore_pending_head (sem)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_5_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (list_2 <> NULL_PTR)) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_6_null_ic :=
forall (list_2: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (list_2 = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_7_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (list_2 <> NULL_PTR)) (PreH3 : (list_2 = (mutex_pending_head (mutex)))) (PreH4 : (waiting <> (@nil Z))) (PreH5 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_8_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (list_2 <> NULL_PTR)) (PreH3 : (list_2 = (semaphore_pending_head (sem)))) (PreH4 : (waiting <> (@nil Z))) (PreH5 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_9_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (waiting <> (@nil Z))) (PreH5 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ False ”
.

Definition LinklistResume_safety_wit_10_null_ic :=
forall (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ False ”
.

Definition LinklistResume_safety_wit_11_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (mutex_pending_head (mutex)))) (PreH5 : (waiting <> (@nil Z))) (PreH6 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ False ”
.

Definition LinklistResume_safety_wit_12_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (semaphore_pending_head (sem)))) (PreH5 : (waiting <> (@nil Z))) (PreH6 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ False ”
.

Definition LinklistResume_safety_wit_13_null_ic :=
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (10 <> (INT_MIN)) ”
.

Definition LinklistResume_safety_wit_14_null_ic :=
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (10 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 10) ”
.

Definition LinklistResume_safety_wit_15_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (list_2 <> 0)) (PreH14 : (NULL_PTR = 0)) (PreH15 : (list_2 <> NULL_PTR)) (PreH16 : (waiting <> (@nil Z))) (PreH17 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg after )
  **  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((( &( "resume_task_id" ) )) # Int  |-> task_id)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_16_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (list_2 <> 0)) (PreH14 : (NULL_PTR = 0)) (PreH15 : (list_2 <> NULL_PTR)) (PreH16 : (list_2 = (mutex_pending_head (mutex)))) (PreH17 : (waiting <> (@nil Z))) (PreH18 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg after )
  **  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((( &( "resume_task_id" ) )) # Int  |-> task_id)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_safety_wit_17_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH14 : (list_2 <> 0)) (PreH15 : (NULL_PTR = 0)) (PreH16 : (list_2 <> NULL_PTR)) (PreH17 : (list_2 = (semaphore_pending_head (sem)))) (PreH18 : (waiting <> (@nil Z))) (PreH19 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  (os_inv sg after )
  **  ((( &( "task" ) )) # Ptr  |-> target)
  **  ((( &( "resume_task_id" ) )) # Int  |-> task_id)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition LinklistResume_entail_wit_1_general_ic :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (waiting <> (@nil Z))) (PreH3 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (waiting <> (@nil Z))) (PreH3 : (linklist_pending_nodes list_2 before waiting )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition LinklistResume_entail_wit_1_general_ic_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (waiting <> (@nil Z))) (PreH3 : (linklist_pending_nodes list_2 before waiting )),
  (NULL_PTR = 0)
.

Definition LinklistResume_entail_wit_2_null_ic :=
(
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
|--
  “ (NULL_PTR = 0) ”
  &&  “ (list_2 = NULL_PTR) ”
  &&  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
) \/
(
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition LinklistResume_entail_wit_2_null_ic_split_goal_1 :=
forall (list_2: Z)  (PreH1 : (list_2 = NULL_PTR)),
  (NULL_PTR = 0)
.

Definition LinklistResume_entail_wit_3_mutex_head_ic :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (mutex)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (linklist_pending_nodes list_2 before waiting )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (mutex)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (linklist_pending_nodes list_2 before waiting )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (mutex_pending_head (mutex)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (linklist_pending_nodes list_2 before waiting )),
  (NULL_PTR = 0)
.

Definition LinklistResume_entail_wit_4_semaphore_head_ic :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (semaphore_pending_head (sem)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((( &( "task" ) )) # Ptr  |-> 0)
  **  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (semaphore_pending_head (sem)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> NULL_PTR)) (PreH2 : (list_2 = (semaphore_pending_head (sem)))) (PreH3 : (waiting <> (@nil Z))) (PreH4 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  (NULL_PTR = 0)
.

Definition LinklistResume_return_wit_1_general_ic :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (list_2 <> 0)) (PreH14 : (NULL_PTR = 0)) (PreH15 : (list_2 <> NULL_PTR)) (PreH16 : (waiting <> (@nil Z))) (PreH17 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after_2 ) ”
  &&  (os_inv sg after_2 )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (list_2 <> 0)) (PreH14 : (NULL_PTR = 0)) (PreH15 : (list_2 <> NULL_PTR)) (PreH16 : (waiting <> (@nil Z))) (PreH17 : (linklist_pending_nodes list_2 before waiting )),
  TT && emp 
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after ) ”
  &&  emp
).

Definition LinklistResume_return_wit_2_mutex_head_ic :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (list_2 <> 0)) (PreH14 : (NULL_PTR = 0)) (PreH15 : (list_2 <> NULL_PTR)) (PreH16 : (list_2 = (mutex_pending_head (mutex)))) (PreH17 : (waiting <> (@nil Z))) (PreH18 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after_2 ) ”
  &&  (os_inv sg after_2 )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (list_2 <> 0)) (PreH14 : (NULL_PTR = 0)) (PreH15 : (list_2 <> NULL_PTR)) (PreH16 : (list_2 = (mutex_pending_head (mutex)))) (PreH17 : (waiting <> (@nil Z))) (PreH18 : (linklist_pending_nodes list_2 before waiting )),
  TT && emp 
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ (linklist_resume_head_effect (mutex_pending_head (mutex)) before after ) ”
  &&  emp
).

Definition LinklistResume_return_wit_3_semaphore_head_ic :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH14 : (list_2 <> 0)) (PreH15 : (NULL_PTR = 0)) (PreH16 : (list_2 <> NULL_PTR)) (PreH17 : (list_2 = (semaphore_pending_head (sem)))) (PreH18 : (waiting <> (@nil Z))) (PreH19 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  (os_inv sg after )
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ (semaphore_resume_head_effect sem before after_2 ) ”
  &&  (os_inv sg after_2 )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z) (retval: Z) (after: VarGlobalState)  (PreH1 : (retval = KOK)) (PreH2 : (ktask_wakeup_step target desc before after )) (PreH3 : (0 <= task_id)) (PreH4 : (task_id < 65536)) (PreH5 : (get_task_with_idnode_success sg before task_id target )) (PreH6 : (addr_aligned target 4 )) (PreH7 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH8 : (waiting = ((@cons Z) (target) (rest)))) (PreH9 : (addr_aligned target 4 )) (PreH10 : (os_world_wf sg before )) (PreH11 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH12 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH13 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH14 : (list_2 <> 0)) (PreH15 : (NULL_PTR = 0)) (PreH16 : (list_2 <> NULL_PTR)) (PreH17 : (list_2 = (semaphore_pending_head (sem)))) (PreH18 : (waiting <> (@nil Z))) (PreH19 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  TT && emp 
|--
  EX (after_2: VarGlobalState) ,
  “ (0 = KOK) ”
  &&  “ (semaphore_resume_head_effect sem before after ) ”
  &&  emp
).

Definition LinklistResume_return_wit_4_null_ic :=
(
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
) \/
(
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 = NULL_PTR)),
  TT && emp 
|--
  “ ((-10) = (-INVALID)) ”
  &&  emp
).

Definition LinklistResume_return_wit_4_null_ic_split_goal_1 :=
forall (list_2: Z)  (PreH1 : (list_2 = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 = NULL_PTR)),
  ((-10) = (-INVALID))
.

Definition LinklistResume_partial_solve_wit_1_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (semaphore_pending_head (sem)))) (PreH5 : (waiting <> (@nil Z))) (PreH6 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
|--
  “ ((semaphore_pending_head (sem)) = (semaphore_pending_head (sem))) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> (semaphore_pending_head (sem)))
  **  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_2_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH2 : (list_2 <> 0)) (PreH3 : (NULL_PTR = 0)) (PreH4 : (list_2 <> NULL_PTR)) (PreH5 : (list_2 = (semaphore_pending_head (sem)))) (PreH6 : (waiting <> (@nil Z))) (PreH7 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((( &( "list" ) )) # Ptr  |-> (semaphore_pending_head (sem)))
  **  (os_inv sg before )
|--
  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((( &( "list" ) )) # Ptr  |-> list_2)
  **  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_3_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (list_2 = (mutex_pending_head (mutex)))) (PreH5 : (waiting <> (@nil Z))) (PreH6 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_4_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (list_2 <> NULL_PTR)) (PreH4 : (waiting <> (@nil Z))) (PreH5 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_5_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (waiting = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target 4 )) (PreH3 : (os_world_wf sg before )) (PreH4 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH6 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH7 : (list_2 <> 0)) (PreH8 : (NULL_PTR = 0)) (PreH9 : (list_2 <> NULL_PTR)) (PreH10 : (list_2 = (semaphore_pending_head (sem)))) (PreH11 : (waiting <> (@nil Z))) (PreH12 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_6_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (waiting = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target 4 )) (PreH3 : (os_world_wf sg before )) (PreH4 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH6 : (list_2 <> 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (list_2 <> NULL_PTR)) (PreH9 : (list_2 = (mutex_pending_head (mutex)))) (PreH10 : (waiting <> (@nil Z))) (PreH11 : (linklist_pending_nodes list_2 before waiting )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_7_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (waiting = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target 4 )) (PreH3 : (os_world_wf sg before )) (PreH4 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH6 : (list_2 <> 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (list_2 <> NULL_PTR)) (PreH9 : (waiting <> (@nil Z))) (PreH10 : (linklist_pending_nodes list_2 before waiting )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_8_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (waiting = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target 4 )) (PreH3 : (os_world_wf sg before )) (PreH4 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH6 : (list_2 <> 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (list_2 <> NULL_PTR)) (PreH9 : (waiting <> (@nil Z))) (PreH10 : (linklist_pending_nodes list_2 before waiting )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = (sched_link_of (target))) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_9_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (waiting = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target 4 )) (PreH3 : (os_world_wf sg before )) (PreH4 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH6 : (list_2 <> 0)) (PreH7 : (NULL_PTR = 0)) (PreH8 : (list_2 <> NULL_PTR)) (PreH9 : (list_2 = (mutex_pending_head (mutex)))) (PreH10 : (waiting <> (@nil Z))) (PreH11 : (linklist_pending_nodes list_2 before waiting )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = (sched_link_of (target))) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_10_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (waiting = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target 4 )) (PreH3 : (os_world_wf sg before )) (PreH4 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH6 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH7 : (list_2 <> 0)) (PreH8 : (NULL_PTR = 0)) (PreH9 : (list_2 <> NULL_PTR)) (PreH10 : (list_2 = (semaphore_pending_head (sem)))) (PreH11 : (waiting <> (@nil Z))) (PreH12 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = (sched_link_of (target))) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_11_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target 4 )) (PreH2 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (waiting = ((@cons Z) (target) (rest)))) (PreH4 : (addr_aligned target 4 )) (PreH5 : (os_world_wf sg before )) (PreH6 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH9 : (list_2 <> 0)) (PreH10 : (NULL_PTR = 0)) (PreH11 : (list_2 <> NULL_PTR)) (PreH12 : (list_2 = (semaphore_pending_head (sem)))) (PreH13 : (waiting <> (@nil Z))) (PreH14 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_12_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target 4 )) (PreH2 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (waiting = ((@cons Z) (target) (rest)))) (PreH4 : (addr_aligned target 4 )) (PreH5 : (os_world_wf sg before )) (PreH6 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (list_2 <> 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (list_2 <> NULL_PTR)) (PreH11 : (list_2 = (mutex_pending_head (mutex)))) (PreH12 : (waiting <> (@nil Z))) (PreH13 : (linklist_pending_nodes list_2 before waiting )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_13_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target 4 )) (PreH2 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (waiting = ((@cons Z) (target) (rest)))) (PreH4 : (addr_aligned target 4 )) (PreH5 : (os_world_wf sg before )) (PreH6 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (list_2 <> 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (list_2 <> NULL_PTR)) (PreH11 : (waiting <> (@nil Z))) (PreH12 : (linklist_pending_nodes list_2 before waiting )),
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_14_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target 4 )) (PreH2 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (waiting = ((@cons Z) (target) (rest)))) (PreH4 : (addr_aligned target 4 )) (PreH5 : (os_world_wf sg before )) (PreH6 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH9 : (list_2 <> 0)) (PreH10 : (NULL_PTR = 0)) (PreH11 : (list_2 <> NULL_PTR)) (PreH12 : (list_2 = (semaphore_pending_head (sem)))) (PreH13 : (waiting <> (@nil Z))) (PreH14 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  (os_inv sg before )
|--
  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_15_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target 4 )) (PreH2 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (waiting = ((@cons Z) (target) (rest)))) (PreH4 : (addr_aligned target 4 )) (PreH5 : (os_world_wf sg before )) (PreH6 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (list_2 <> 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (list_2 <> NULL_PTR)) (PreH11 : (list_2 = (mutex_pending_head (mutex)))) (PreH12 : (waiting <> (@nil Z))) (PreH13 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_16_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs)  (PreH1 : (addr_aligned target 4 )) (PreH2 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : (waiting = ((@cons Z) (target) (rest)))) (PreH4 : (addr_aligned target 4 )) (PreH5 : (os_world_wf sg before )) (PreH6 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH7 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH8 : (list_2 <> 0)) (PreH9 : (NULL_PTR = 0)) (PreH10 : (list_2 <> NULL_PTR)) (PreH11 : (waiting <> (@nil Z))) (PreH12 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_17_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH12 : (list_2 <> 0)) (PreH13 : (NULL_PTR = 0)) (PreH14 : (list_2 <> NULL_PTR)) (PreH15 : (list_2 = (semaphore_pending_head (sem)))) (PreH16 : (waiting <> (@nil Z))) (PreH17 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_18_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (list_2 <> 0)) (PreH12 : (NULL_PTR = 0)) (PreH13 : (list_2 <> NULL_PTR)) (PreH14 : (list_2 = (mutex_pending_head (mutex)))) (PreH15 : (waiting <> (@nil Z))) (PreH16 : (linklist_pending_nodes list_2 before waiting )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_19_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (list_2 <> 0)) (PreH12 : (NULL_PTR = 0)) (PreH13 : (list_2 <> NULL_PTR)) (PreH14 : (waiting <> (@nil Z))) (PreH15 : (linklist_pending_nodes list_2 before waiting )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_20_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH12 : (list_2 <> 0)) (PreH13 : (NULL_PTR = 0)) (PreH14 : (list_2 <> NULL_PTR)) (PreH15 : (list_2 = (semaphore_pending_head (sem)))) (PreH16 : (waiting <> (@nil Z))) (PreH17 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_21_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (list_2 <> 0)) (PreH12 : (NULL_PTR = 0)) (PreH13 : (list_2 <> NULL_PTR)) (PreH14 : (list_2 = (mutex_pending_head (mutex)))) (PreH15 : (waiting <> (@nil Z))) (PreH16 : (linklist_pending_nodes list_2 before waiting )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_22_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (list_2 <> 0)) (PreH12 : (NULL_PTR = 0)) (PreH13 : (list_2 <> NULL_PTR)) (PreH14 : (waiting <> (@nil Z))) (PreH15 : (linklist_pending_nodes list_2 before waiting )),
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
.

Definition LinklistResume_partial_solve_wit_23_general_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (list_2 <> 0)) (PreH12 : (NULL_PTR = 0)) (PreH13 : (list_2 <> NULL_PTR)) (PreH14 : (waiting <> (@nil Z))) (PreH15 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_24_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (list_2 <> 0)) (PreH12 : (NULL_PTR = 0)) (PreH13 : (list_2 <> NULL_PTR)) (PreH14 : (list_2 = (mutex_pending_head (mutex)))) (PreH15 : (waiting <> (@nil Z))) (PreH16 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_partial_solve_wit_25_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (task_id: Z)  (PreH1 : (0 <= task_id)) (PreH2 : (task_id < 65536)) (PreH3 : (get_task_with_idnode_success sg before task_id target )) (PreH4 : (addr_aligned target 4 )) (PreH5 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH6 : (waiting = ((@cons Z) (target) (rest)))) (PreH7 : (addr_aligned target 4 )) (PreH8 : (os_world_wf sg before )) (PreH9 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH10 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)) (PreH11 : (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting )) (PreH12 : (list_2 <> 0)) (PreH13 : (NULL_PTR = 0)) (PreH14 : (list_2 <> NULL_PTR)) (PreH15 : (list_2 = (semaphore_pending_head (sem)))) (PreH16 : (waiting <> (@nil Z))) (PreH17 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  (os_inv sg before )
|--
  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (linklist_pending_nodes (semaphore_pending_head (sem)) before waiting ) ”
  &&  “ (list_2 <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  (os_inv sg before )
.

Definition LinklistResume_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 = (semaphore_pending_head (sem)))) (PreH2 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  TT && emp 
|--
  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  emp
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 = (semaphore_pending_head (sem)))) (PreH2 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  TT && emp 
|--
  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  emp
).

Definition LinklistResume_which_implies_wit_1_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (list_2 = (semaphore_pending_head (sem)))) (PreH2 : (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) )),
  (linklist_pending_nodes list_2 before waiting )
.

Definition LinklistResume_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (waiting <> (@nil Z))) (PreH2 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (waiting <> (@nil Z))) (PreH2 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
).

Definition LinklistResume_which_implies_wit_3 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (waiting <> (@nil Z))) (PreH2 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (waiting <> (@nil Z))) (PreH2 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
).

Definition LinklistResume_which_implies_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (waiting <> (@nil Z))) (PreH2 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (list_2: Z)  (PreH1 : (waiting <> (@nil Z))) (PreH2 : (linklist_pending_nodes list_2 before waiting )),
  (os_inv sg before )
|--
  EX (target: Z)  (rest: (@list Z))  (desc: TaskDescriptorAbs) ,
  “ (waiting = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target 4 ) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
).

Definition LinklistResume_which_implies_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
|--
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
.

Definition LinklistResume_which_implies_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
|--
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
.

Definition LinklistResume_which_implies_wit_7 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
|--
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
.

Definition LinklistResume_which_implies_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
).

Definition LinklistResume_which_implies_wit_8_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
.

Definition LinklistResume_which_implies_wit_9 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
).

Definition LinklistResume_which_implies_wit_9_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
.

Definition LinklistResume_which_implies_wit_10 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
).

Definition LinklistResume_which_implies_wit_10_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (list_2: Z) (target: Z) (desc: TaskDescriptorAbs) ,
  ((&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((list_2)  # "SysDoubleLinklistNode" ->ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
.

Definition LinklistResume_which_implies_wit_11 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg before )
|--
  EX (task_id: Z) ,
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg before )
|--
  EX (task_id: Z) ,
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
).

Definition LinklistResume_which_implies_wit_12 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg before )
|--
  EX (task_id: Z) ,
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg before )
|--
  EX (task_id: Z) ,
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
).

Definition LinklistResume_which_implies_wit_13 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg before )
|--
  EX (task_id: Z) ,
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs)  (PreH1 : (((before.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND)),
  (os_inv sg before )
|--
  EX (task_id: Z) ,
  “ (0 <= task_id) ”
  &&  “ (task_id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before task_id target ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
).

Definition LinklistResume_which_implies_wit_14 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
.

Definition LinklistResume_which_implies_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
.

Definition LinklistResume_which_implies_wit_16 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
.

Definition LinklistResume_which_implies_wit_17 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
).

Definition LinklistResume_which_implies_wit_17_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
.

Definition LinklistResume_which_implies_wit_18 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
).

Definition LinklistResume_which_implies_wit_18_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
.

Definition LinklistResume_which_implies_wit_19 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
).

Definition LinklistResume_which_implies_wit_19_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (task_id: Z) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) # UShort  |-> task_id)
  **  (wand (store_ushort (&((target)  # "TaskDescriptor" ->ₛ "id" .ₛ "id")) (task_id)) (os_inv (sg) (before)) )
|--
  (os_inv sg before )
.

(* Shallow FunAssertion specs for LinklistResume. *)
Definition LinklistResume_sig : FuncSig := ([ * struct "SysDoubleLinklistNode"], i32)%ctype.

Definition LinklistResume_semaphore_head_ic : Spec LinklistResume_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (sem: Z),
ALL (waiting: (@list Z)),
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
  &&  (os_inv sg before )))
  (fun list_2 retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (semaphore_resume_head_effect sem before after ) ”
  &&  (os_inv sg after )))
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

Definition LinklistResume_general_ic_entail_semaphore_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (sem: Z) (waiting: (@list Z)) (list_2: Z) ,
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (semaphore_pending_head (sem))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (semaphore_pending_nodes sem before ((@map Z (@DL_Node Z)) (sched_link_node) (waiting)) ) ”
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
  &&  “ (semaphore_resume_head_effect sem before after ) ”
  &&  (os_inv sg after )))
.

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

Definition KTaskWakeup_semaphore_pending_head_ic : Spec KTaskWakeup_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (sem: Z),
ALL (task: Z),
ALL (rest: (@list (@DL_Node Z))),
HoareFun ([i32], i32)%ctype
  (fun id =>
  (“ (id < 65536) ”
  &&  “ (get_task_with_idnode_success sg before id task ) ”
  &&  “ (semaphore_pending_nodes sem before ((@cons (@DL_Node Z)) ((sched_link_node (task))) (rest)) ) ”
  &&  (os_inv sg before )))
  (fun id retval =>
  (EX (desc: TaskDescriptorAbs)  (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (task <> 0) ”
  &&  “ (((before.(os_tasks) ).(task_desc_map) (task)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmStat) ) = TSK_SUSPEND) ”
  &&  “ (wakeup_semaphore_head sem task desc before after ) ”
  &&  “ (semaphore_pending_nodes sem after rest ) ”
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


Axiom proof_of_LinklistResume_safety_wit_1_general_ic : LinklistResume_safety_wit_1_general_ic.
Axiom proof_of_LinklistResume_safety_wit_2_null_ic : LinklistResume_safety_wit_2_null_ic.
Axiom proof_of_LinklistResume_safety_wit_3_mutex_head_ic : LinklistResume_safety_wit_3_mutex_head_ic.
Axiom proof_of_LinklistResume_safety_wit_4_semaphore_head_ic : LinklistResume_safety_wit_4_semaphore_head_ic.
Axiom proof_of_LinklistResume_safety_wit_5_general_ic : LinklistResume_safety_wit_5_general_ic.
Axiom proof_of_LinklistResume_safety_wit_6_null_ic : LinklistResume_safety_wit_6_null_ic.
Axiom proof_of_LinklistResume_safety_wit_7_mutex_head_ic : LinklistResume_safety_wit_7_mutex_head_ic.
Axiom proof_of_LinklistResume_safety_wit_8_semaphore_head_ic : LinklistResume_safety_wit_8_semaphore_head_ic.
Axiom proof_of_LinklistResume_safety_wit_9_general_ic : LinklistResume_safety_wit_9_general_ic.
Axiom proof_of_LinklistResume_safety_wit_10_null_ic : LinklistResume_safety_wit_10_null_ic.
Axiom proof_of_LinklistResume_safety_wit_11_mutex_head_ic : LinklistResume_safety_wit_11_mutex_head_ic.
Axiom proof_of_LinklistResume_safety_wit_12_semaphore_head_ic : LinklistResume_safety_wit_12_semaphore_head_ic.
Axiom proof_of_LinklistResume_safety_wit_13_null_ic : LinklistResume_safety_wit_13_null_ic.
Axiom proof_of_LinklistResume_safety_wit_14_null_ic : LinklistResume_safety_wit_14_null_ic.
Axiom proof_of_LinklistResume_safety_wit_15_general_ic : LinklistResume_safety_wit_15_general_ic.
Axiom proof_of_LinklistResume_safety_wit_16_mutex_head_ic : LinklistResume_safety_wit_16_mutex_head_ic.
Axiom proof_of_LinklistResume_safety_wit_17_semaphore_head_ic : LinklistResume_safety_wit_17_semaphore_head_ic.
Axiom proof_of_LinklistResume_entail_wit_1_general_ic : LinklistResume_entail_wit_1_general_ic.
Axiom proof_of_LinklistResume_entail_wit_2_null_ic : LinklistResume_entail_wit_2_null_ic.
Axiom proof_of_LinklistResume_entail_wit_3_mutex_head_ic : LinklistResume_entail_wit_3_mutex_head_ic.
Axiom proof_of_LinklistResume_entail_wit_4_semaphore_head_ic : LinklistResume_entail_wit_4_semaphore_head_ic.
Axiom proof_of_LinklistResume_return_wit_1_general_ic : LinklistResume_return_wit_1_general_ic.
Axiom proof_of_LinklistResume_return_wit_2_mutex_head_ic : LinklistResume_return_wit_2_mutex_head_ic.
Axiom proof_of_LinklistResume_return_wit_3_semaphore_head_ic : LinklistResume_return_wit_3_semaphore_head_ic.
Axiom proof_of_LinklistResume_return_wit_4_null_ic : LinklistResume_return_wit_4_null_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_1_semaphore_head_ic : LinklistResume_partial_solve_wit_1_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_2_semaphore_head_ic : LinklistResume_partial_solve_wit_2_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_3_mutex_head_ic : LinklistResume_partial_solve_wit_3_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_4_general_ic : LinklistResume_partial_solve_wit_4_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_5_semaphore_head_ic : LinklistResume_partial_solve_wit_5_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_6_mutex_head_ic : LinklistResume_partial_solve_wit_6_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_7_general_ic : LinklistResume_partial_solve_wit_7_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_8_general_ic : LinklistResume_partial_solve_wit_8_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_9_mutex_head_ic : LinklistResume_partial_solve_wit_9_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_10_semaphore_head_ic : LinklistResume_partial_solve_wit_10_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_11_semaphore_head_ic : LinklistResume_partial_solve_wit_11_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_12_mutex_head_ic : LinklistResume_partial_solve_wit_12_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_13_general_ic : LinklistResume_partial_solve_wit_13_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_14_semaphore_head_ic : LinklistResume_partial_solve_wit_14_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_15_mutex_head_ic : LinklistResume_partial_solve_wit_15_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_16_general_ic : LinklistResume_partial_solve_wit_16_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_17_semaphore_head_ic : LinklistResume_partial_solve_wit_17_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_18_mutex_head_ic : LinklistResume_partial_solve_wit_18_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_19_general_ic : LinklistResume_partial_solve_wit_19_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_20_semaphore_head_ic : LinklistResume_partial_solve_wit_20_semaphore_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_21_mutex_head_ic : LinklistResume_partial_solve_wit_21_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_22_general_ic : LinklistResume_partial_solve_wit_22_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_23_general_ic : LinklistResume_partial_solve_wit_23_general_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_24_mutex_head_ic : LinklistResume_partial_solve_wit_24_mutex_head_ic.
Axiom proof_of_LinklistResume_partial_solve_wit_25_semaphore_head_ic : LinklistResume_partial_solve_wit_25_semaphore_head_ic.
Axiom proof_of_LinklistResume_which_implies_wit_1 : LinklistResume_which_implies_wit_1.
Axiom proof_of_LinklistResume_which_implies_wit_2 : LinklistResume_which_implies_wit_2.
Axiom proof_of_LinklistResume_which_implies_wit_3 : LinklistResume_which_implies_wit_3.
Axiom proof_of_LinklistResume_which_implies_wit_4 : LinklistResume_which_implies_wit_4.
Axiom proof_of_LinklistResume_which_implies_wit_5 : LinklistResume_which_implies_wit_5.
Axiom proof_of_LinklistResume_which_implies_wit_6 : LinklistResume_which_implies_wit_6.
Axiom proof_of_LinklistResume_which_implies_wit_7 : LinklistResume_which_implies_wit_7.
Axiom proof_of_LinklistResume_which_implies_wit_8 : LinklistResume_which_implies_wit_8.
Axiom proof_of_LinklistResume_which_implies_wit_9 : LinklistResume_which_implies_wit_9.
Axiom proof_of_LinklistResume_which_implies_wit_10 : LinklistResume_which_implies_wit_10.
Axiom proof_of_LinklistResume_which_implies_wit_11 : LinklistResume_which_implies_wit_11.
Axiom proof_of_LinklistResume_which_implies_wit_12 : LinklistResume_which_implies_wit_12.
Axiom proof_of_LinklistResume_which_implies_wit_13 : LinklistResume_which_implies_wit_13.
Axiom proof_of_LinklistResume_which_implies_wit_14 : LinklistResume_which_implies_wit_14.
Axiom proof_of_LinklistResume_which_implies_wit_15 : LinklistResume_which_implies_wit_15.
Axiom proof_of_LinklistResume_which_implies_wit_16 : LinklistResume_which_implies_wit_16.
Axiom proof_of_LinklistResume_which_implies_wit_17 : LinklistResume_which_implies_wit_17.
Axiom proof_of_LinklistResume_which_implies_wit_18 : LinklistResume_which_implies_wit_18.
Axiom proof_of_LinklistResume_which_implies_wit_19 : LinklistResume_which_implies_wit_19.
Axiom proof_of_LinklistResume_general_ic_entail_semaphore_head_ic : LinklistResume_general_ic_entail_semaphore_head_ic.
Axiom proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Axiom proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.

End VC_Correct.
