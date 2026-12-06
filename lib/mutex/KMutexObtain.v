(** Mutex 的取得/递归/等待/回滚及等待后的所有权重查，按真实锁边界组合。 *)
Require Export CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem IntLib.
Import ListNotations MonadErr Monad MonadNotation.
Local Open Scope Z_scope.
Local Open Scope monad.
Local Open Scope sac.

(** 除0/-1外均先转uint32，包括小于-1的输入；不套用Semaphore的拒绝分支。 *)
Definition mutex_wait_ticks (msec : Z) : Z :=
  if Z.eq_dec msec 0 then 0 else
  if Z.eq_dec msec KWAIT_FOREVER then KWAIT_FOREVER else
  tick_from_time_ms (unsigned_last_nbits msec 32).

Inductive MutexObtainAction : Type :=
| MutexObtainReturn (result : Z)
| MutexObtainWait.

(** 执行Suspend成功后才得到NULL/inactive delay；这些内部效果不放进入口assertS。 *)
Definition mutex_obtain_wait_setup (p task ticks : Z)
    (before : VarGlobalState) (action : MutexObtainAction)
    (after : VarGlobalState) : Prop :=
  exists suspended,
    linklist_mutex_suspend_prio p task before suspended /\
    ((ticks < 0 /\ action = MutexObtainWait /\ after = suspended) \/
     (0 < ticks /\ exists sd dp rc delayed,
       suspended.(os_tasks).(task_desc_map) task = Some sd /\
       ktask_set_delay_step task sd ticks dp suspended rc delayed /\
       ((rc = KOK /\ action = MutexObtainWait /\ after = delayed) \/
        (rc <> KOK /\ action = MutexObtainReturn rc /\ exists dd woken,
          delayed.(os_tasks).(task_desc_map) task = Some dd /\
          ktask_wakeup_step task dd delayed woken /\
          after = mutex_task_status task rc woken)))).

(** 清exstatus发生在所有分支之前；只有同holder递归分支在255拒绝。
    新取得分支的递归数仍按uint8回绕，不能凭空增加holder/count不变量。 *)
Definition mutex_obtain_locked (p task ticks : Z)
    : program VarGlobalState MutexObtainAction :=
  {| nrm := fun before action after => exists m,
       mutex_delete_find_addr p before.(os_mutexes) = Some m /\
       let cleared := mutex_task_status task KOK before in
       ((m.(mutex_holder) = task /\
         ((m.(mutex_recursive_count) = 255 /\ action = MutexObtainReturn (-KERROR) /\
           after = mutex_task_status task (-KERROR) cleared) \/
          (m.(mutex_recursive_count) <> 255 /\ action = MutexObtainReturn KOK /\
           after = mutex_runtime_write p (fun old => mutex_runtime_fields old
             old.(mutex_value) (unsigned_last_nbits (old.(mutex_recursive_count)+1) 8)
             old.(mutex_holder) old.(mutex_original_priority)) cleared))) \/
        (m.(mutex_holder) <> task /\
         ((0 < m.(mutex_value) /\ action = MutexObtainReturn KOK /\ exists d,
           before.(os_tasks).(task_desc_map) task = Some d /\
           after = mutex_runtime_write p (fun old => mutex_runtime_fields old
             (old.(mutex_value)-1) (unsigned_last_nbits (old.(mutex_recursive_count)+1) 8)
             task d.(tdSchedMember).(tsmCurPrio)) cleared) \/
          (m.(mutex_value) = 0 /\
           ((ticks = 0 /\ action = MutexObtainReturn (-KTIMEOUT) /\
             after = mutex_task_status task (-KTIMEOUT) cleared) \/
            (ticks <> 0 /\ mutex_obtain_wait_setup p task ticks cleared action after))))));
     err := fun _ => False |}.

(** 首次字段访问需缓存对象仍登记。只有真正阻塞时，SuspendKTask才要求
    缓存task为当前running且不是服务任务；窗口已经属于os_inv。 *)
Definition mutex_obtain_entry (sg : StableGlobalState) (p task ticks : Z)
    (states : VarGlobalState -> Prop) : Prop :=
  forall st, states st -> current_task_running st -> os_inv sg st |--
    “ mutex_present p st /\
      (exists d, st.(os_tasks).(task_desc_map) task = Some d) /\
      (forall m, mutex_delete_find_addr p st.(os_mutexes) = Some m ->
        m.(mutex_holder) <> task -> m.(mutex_value) = 0 -> ticks <> 0 ->
        task = st.(os_assign).(assignRunningTask) /\ ktask_not_os_service task st) ”.

(** 等待后再取锁核对holder。外部Wakeup不转移mutex，因此成功唤醒不自动等于获得锁。 *)
Definition mutex_obtain_recheck_locked (p task : addr) : program VarGlobalState Z :=
  {| nrm := fun before result after => exists m,
       mutex_delete_find_addr p before.(os_mutexes) = Some m /\
       ((m.(mutex_holder) = task /\ result = KOK /\ after = before) \/
        (m.(mutex_holder) <> task /\ result = -KERROR /\
         after = mutex_task_status task (-KERROR) before));
     err := fun _ => False |}.

(** 非空C入口；两个锁外exstatus读取分别以最小临界区适配，保留两次观察。
    第一读非零时第二读的结果可能已经变化，不能强行让两读共享快照。 *)
Definition abs_mutex_obtain (sg : StableGlobalState) (p : addr) (msec : Z)
    : program (VarGlobalState -> Prop) Z :=
  task <- abs_get_ktask_descriptor ;;
  let ticks := mutex_wait_ticks msec in
  assertS (mutex_obtain_entry sg p task ticks) ;;
  action <- task_atomic_cmd (mutex_obtain_locked p task ticks) ;;
  match action with
  | MutexObtainReturn result => ret result
  | MutexObtainWait =>
      abs_ktask_assign ;;
      observed <- abs_mutex_read_status sg task ;;
      IF (observed <> KOK)
        (abs_mutex_read_status sg task)
        (assertS (mutex_runtime_entry sg p task) ;;
         task_atomic_cmd (mutex_obtain_recheck_locked p task))
  end.

Definition abs_kmutex_obtain (sg : StableGlobalState) (id msec : Z)
    : program (VarGlobalState -> Prop) Z :=
  IF (id < 0) (ret (-KERROR))
    (found <- task_atomic_cmd (abs_mutex_lookup_locked id) ;;
     match found with
     | None => ret (-KERROR)
     | Some p => abs_mutex_obtain sg p msec
     end).

(** 返回/取消/挂起的空间恢复仍须实现证明；此声明仅记录必要的调用推导，不是公理。 *)
Definition mutex_suspend_call_obligation : Prop :=
  forall sg p task ticks st,
    current_task_running st ->
    mutex_obtain_entry sg p task ticks (fun observed => observed = st) ->
    forall m, mutex_delete_find_addr p st.(os_mutexes) = Some m ->
    m.(mutex_holder) <> task -> m.(mutex_value) = 0 -> ticks <> 0 ->
    os_inv sg st |-- “ linklist_suspend_admissible task 1 st ” && os_inv sg st.
