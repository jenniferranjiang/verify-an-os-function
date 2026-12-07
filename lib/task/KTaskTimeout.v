From Coq Require Import ZArith List.
From SimpleC.SL Require Import Mem.
From SimpleC.StrategyLib Require Import Mapping.
Require Export CRTOS_Verify.lib.task.KTaskWakeup CRTOS_Verify.lib.common.CrtosHeap.
Import ListNotations DLL.
Local Open Scope Z_scope.

(** 外部 crtosverify 的 IC timeout 契约在本地 list IPC 表示上的迁移。
    只更新超时任务 exstatus=-ETIMEOUT、READY 和 pending metadata，
    移除原 sched_link 后按 RRR 插入；Delay、心跳、对象值和登记不变。
    当前 os_inv 未包含 msgqueue，本关系不声称覆盖 msgqueue 等待者。 *)
Record ktask_timeout_transition (task : addr) (desc : TaskDescriptorAbs)
    (before after : VarGlobalState) : Prop := {
  timeout_dataqueues : after.(os_dataqueues) = before.(os_dataqueues);
  timeout_ready : assign_insert_step_ic
    before.(os_tasks).(task_desc_map) task desc
    before.(os_assign).(assignReadyVector) after.(os_assign).(assignReadyVector);
  timeout_task_map : after.(os_tasks).(task_desc_map) =
    update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus desc (-KTIMEOUT)))
      before.(os_tasks).(task_desc_map);
  timeout_owned : remove_found_prop task
    before.(os_tasks).(sched_owned_tasks) after.(os_tasks).(sched_owned_tasks);
  timeout_task_ids : after.(os_tasks).(task_idmanager_abs) =
    before.(os_tasks).(task_idmanager_abs);
  timeout_task_ptrs : after.(os_tasks).(task_ptr_list) = before.(os_tasks).(task_ptr_list);
  timeout_running : after.(os_assign).(assignRunningTask) = before.(os_assign).(assignRunningTask);
  timeout_priority : after.(os_assign).(assignCurrentPriority) = before.(os_assign).(assignCurrentPriority);
  timeout_delays : after.(os_delays) = before.(os_delays);
  timeout_events : event_remove_waiter_step task before.(os_events) after.(os_events);
  timeout_mutexes : mutex_remove_waiter_step task before.(os_mutexes) after.(os_mutexes);
  timeout_semaphores : semaphore_remove_waiter_step task before.(os_semaphores) after.(os_semaphores);
  timeout_tick : after.(os_tick) = before.(os_tick);
  timeout_zombie : after.(zombie_queue) = before.(zombie_queue);
  timeout_recycle : after.(os_recycle) = before.(os_recycle);
  timeout_idle : after.(os_idle) = before.(os_idle);
  timeout_isr : after.(os_isr) = before.(os_isr);
  timeout_exstatus : after.(os_exstatus) = before.(os_exstatus)
}.

(** 超时操作不访问 Delay；保留其余稳定条件。资源由统一 os_heap 提供。 *)
Record task_timeout_wf_adapted (sg : StableGlobalState) (st : VarGlobalState) : Prop := {
  timeout_wf_world : os_world_wf sg st;
  timeout_wf_tasks : task_world_wf st;
  timeout_wf_assign : assign_world_wf st.(os_tasks).(task_desc_map) st.(os_assign);
  timeout_wf_dataqueues : dataqueue_world_wf st.(os_semaphores) st.(os_dataqueues)
}.

(** 非 SUSPEND 原样返回；SUSPEND 写超时结果并迁移节点，不要求 Delay inactive。 *)
Definition clock_timeout_step (task : addr) (before after : VarGlobalState) : Prop :=
  exists desc, before.(os_tasks).(task_desc_map) task = Some desc /\
    ((desc.(tdSchedMember).(tsmStat) <> TSK_SUSPEND /\ after = before) \/
     (desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
      ktask_timeout_transition task desc before after)).
