From Coq Require Import ZArith List Strings.String.
From SimpleC.SL Require Import Mem SeparationLogic MapLib.
Require Import Logic.LogicGenerator.demo932.Interface.
Require Export CRTOS_Verify.lib.common.CrtosInv.
Import ListNotations DLL IDNode.
Local Open Scope Z_scope.
Local Open Scope string.
Local Open Scope list.
Local Open Scope sac.

(** 来源：crtosverify/task ef082d86 的 common/CrtosHeap.v。
    保留本工程的模块状态、LittleEndian 和临界区协议；只把已有世界良构
    条件与原有空间资源分开。中间状态仍须持有完整对象/队列内存，不能
    用本谓词隐去已摘出但仍由调用者独占的资源。 *)

Definition task_heap (sg : StableGlobalState) (st : VarGlobalState) : Assertion :=
  store_idmanager sg.(os_task_stable).(task_stable_ids)
    st.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes st.(os_tasks).(task_ptr_list)) **
  store_map store_published_task st.(os_tasks).(task_desc_map) **
  store_owned_sched_nodes st.(os_tasks).(task_desc_map)
    st.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs).

Definition assign_heap (sg : StableGlobalState) (st : VarGlobalState) : Assertion :=
  let assign := sg.(os_assign_stable).(assign_ptr) in
  let state := st.(os_assign) in
  store_os_assign_ready_vector
    (&(assign # "Assign" ->ₛ "os_assign_ready_vector"))
    state.(assignReadyVector) **
  &(assign # "Assign" ->ₛ "os_running_task")
    # Ptr |-> state.(assignRunningTask) **
  &(assign # "Assign" ->ₛ "ready_vector_done")
    # Ptr |-> sg.(os_assign_stable).(ready_vector_done_ptr) **
  &(assign # "Assign" ->ₛ "current_priority")
    # UChar |-> state.(assignCurrentPriority) **
  store_priority_ready_vector_done
    sg.(os_assign_stable).(ready_vector_done_ptr)
    sg.(os_assign_stable).(ready_vector_done_abs) **
  store_assign_padding assign.

Definition delay_heap (sg : StableGlobalState) (st : VarGlobalState) : Assertion :=
  store_map store_inactive_delay st.(os_delays).(delay_inactive_map) **
  store_dll store_delay_info sg.(delay_head_ptr) st.(os_delays).(delay_active_nodes).

(** IPC 模块原定义保持不动。此处仅分离其全局 context 条件；payload
    中的地址条件、等待节点关联以及各项线性所有权原样保留。 *)
Definition semaphore_heap (wait : addr -> addr -> Assertion)
    (sg : SemaphoreStable) (st : SemaphoreState) : Assertion :=
  store_idmanager sg.(semaphore_manager_stable) (semaphore_manager st)
    sg.(semaphore_manager_ptr) **
  store_dll (store_semaphore wait) sg.(semaphore_list_head)
    (map semaphore_link_node st).

Definition mutex_heap (wait : addr -> addr -> Assertion)
    (sg : MutexStable) (st : MutexState) : Assertion :=
  store_mutex_done sg **
  store_idmanager sg.(mutex_manager_stable) (mutex_manager st)
    sg.(mutex_manager_ptr) **
  store_dll (store_mutex wait) sg.(mutex_list_head)
    (map mutex_link_node st).

Definition event_heap (wait : addr -> addr -> Assertion)
    (sg : EventStable) (st : EventState) : Assertion :=
  store_idmanager sg.(event_manager_stable) (event_manager st)
    sg.(event_manager_ptr) **
  store_dll (store_event wait) sg.(event_list_head) (map event_link_node st).

(** 本地 dataqueue 的 semaphore ID 关联仍是原跨模块条件，不采用
    上游已更换表示的 dataqueue_world_wf。 *)
Definition dataqueue_world_wf (ss : SemaphoreState) (qs : DataqueueState) : Prop :=
  forall p q, qs.(dataqueue_map) p = Some q ->
    dataqueue_ready q /\ dataqueue_semaphores ss q.

Definition dataqueue_heap (qs : DataqueueState) : Assertion :=
  store_map store_dataqueue qs.(dataqueue_map).

Definition os_heap (sg : StableGlobalState) (st : VarGlobalState) : Assertion :=
  let T := st.(os_tasks).(task_desc_map) in
  let wait := pure_suspend_sched_link T in
  task_heap sg st **
  tick_inv sg st **
  delay_heap sg st **
  assign_heap sg st **
  store_prio_lookup_table **
  store_zombie_queue T sg.(os_zombie_head) st.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> st.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id st.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) st.(os_isr) **
  exstatus_inv sg st **
  semaphore_heap wait sg.(os_semaphore_stable) st.(os_semaphores) **
  mutex_heap wait sg.(os_mutex_stable) st.(os_mutexes) **
  event_heap wait sg.(os_event_stable) st.(os_events) **
  dataqueue_heap st.(os_dataqueues).

(** 汇集从本地 os_inv 分离出来的全部跨对象条件。IPC context 已由
    os_world_wf.os_wf_context 提供；本地 ISR 谓词没有额外世界良构条件。
    不引入上游 MsgQueue、启动完成或调试故障计数的额外假设。 *)
Record objects_world_wf (sg : StableGlobalState) (st : VarGlobalState) : Prop := {
  wf_object_os_world : os_world_wf sg st;
  wf_object_os_tasks : task_world_wf st;
  wf_object_os_assign : assign_world_wf st.(os_tasks).(task_desc_map) st.(os_assign);
  wf_object_os_delays : delay_world_wf st.(os_tasks).(task_desc_map)
    st.(os_delays).(delay_inactive_map) st.(os_delays).(delay_active_nodes) st.(os_tick);
  wf_object_os_dataqueues : dataqueue_world_wf st.(os_semaphores) st.(os_dataqueues)
}.

Local Ltac expose_heap :=
  unfold os_inv, os_heap, task_inv, task_heap, assign_inv, assign_heap,
    delay_inv, delay_heap, semaphore_inv, semaphore_heap, mutex_inv, mutex_heap,
    event_inv, event_heap, dataqueue_inv, dataqueue_heap, dataqueue_world_wf.

Lemma os_inv_open_heap sg st :
  os_inv sg st |-- “ objects_world_wf sg st ” && os_heap sg st.
Proof.
  expose_heap. Intros. entailer!. constructor; tauto.
Qed.

Lemma os_inv_to_heap sg st : os_inv sg st |-- os_heap sg st.
Proof. sep_apply (os_inv_open_heap sg st). entailer!. Qed.

Lemma os_heap_close_inv sg st :
  objects_world_wf sg st -> os_heap sg st |-- os_inv sg st.
Proof.
  intros [Hworld Htask Hassign Hdelay Hdata].
  pose proof (os_wf_context _ _ Hworld) as Hcontext.
  unfold os_global_context in Hcontext.
  expose_heap. entailer!; tauto.
Qed.
