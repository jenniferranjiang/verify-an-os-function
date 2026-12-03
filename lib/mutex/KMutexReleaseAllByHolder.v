(** 任务退出时批量释放其仍持有的互斥量；调用者已持锁，函数不调度、不释放对象。
    共享内存直接复用 os_inv/MutexInv/TaskInv，不另建模块或任务状态。 *)
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem SeparationLogic IntLib.
Require Import Logic.LogicGenerator.demo932.Interface.
Require Export CRTOS_Verify.lib.mutex.MutexDeleteState.
Require Export CRTOS_Verify.lib.pendlist.LinklistResume.
Import ListNotations.
Local Open Scope Z_scope.
Local Open Scope sac.

(** 按 k_mutex_list 的原顺序收集属于 holder 的非空等待链队首。
    NULL 参数走提前返回，不把空闲互斥量当作需要释放的对象。 *)
Definition mutex_release_waiters (holder : addr) (objects : MutexState)
    : list addr :=
  if Z.eq_dec holder NULL_PTR then nil else
  flat_map (fun m => if Z.eq_dec m.(mutex_holder) holder then
    match m.(mutex_pending_addrs) with nil => nil | first :: _ => [first] end
    else nil) objects.

(** 单对象的最终字段：忽略原递归深度，空等待链按 uint16 加一并清 holder；
    非空时移交队首，记录其原优先级，计数变为1，val保持。对象地址/ID不变。
    缺失任务描述符分支只是纯函数的总定义；os_inv 的等待关联排除它。 *)
Definition mutex_release_object (holder : addr)
    (tasks : addr -> option TaskDescriptorAbs) (m : MutexAbs) : MutexAbs :=
  if Z.eq_dec holder NULL_PTR then m else
  if Z.eq_dec m.(mutex_holder) holder then
    match m.(mutex_pending_addrs) with
    | nil =>
        {| mutex_addr := m.(mutex_addr); mutex_id := m.(mutex_id);
           mutex_value := unsigned_last_nbits (m.(mutex_value) + 1) 16;
           mutex_recursive_count := 0; mutex_original_priority := 255;
           mutex_holder := NULL_PTR; mutex_pending_addrs := nil |}
    | first :: rest =>
        match tasks first with
        | None => m
        | Some d =>
          {| mutex_addr := m.(mutex_addr); mutex_id := m.(mutex_id);
             mutex_value := m.(mutex_value); mutex_recursive_count := 1;
             mutex_original_priority := d.(tdSchedMember).(tsmCurPrio);
             mutex_holder := first; mutex_pending_addrs := rest |}
        end
    end
  else m.

(** 与删除唤醒不同：ReleaseAll 不写 exstatus=-ERROR。只将选中任务置 READY
    并清除 pend_list/pend_flag，其他任务与全部未写字段原样保留。 *)
Definition mutex_release_task_map
    (tasks : addr -> option TaskDescriptorAbs) (waiting : list addr)
    : addr -> option TaskDescriptorAbs :=
  fun task => match tasks task with
  | None => None
  | Some d => if in_dec Z.eq_dec task waiting
              then Some (set_task_desc_woken d) else Some d
  end.

(** 公开批量效果直接描述前后态：管理顺序/ID集合不变，仅更新目标对象与队首任务，
    取消这些任务的delay，并按遍历顺序插入ready。嵌套replace精确保留running、
    tick、其他IPC对象及所有未涉及的系统分量；不包含环境转换或调度。
    不额外假定 holder 非空时 val=0，也不假定 holder 不会出现在某等待链中。 *)
Definition mutex_release_all_by_holder_effect (holder : addr)
    (before after : VarGlobalState) : Prop :=
  (holder = NULL_PTR /\ after = before) \/
  (holder <> NULL_PTR /\
   let tasks := before.(os_tasks).(task_desc_map) in
   let waiting := mutex_release_waiters holder before.(os_mutexes) in
   exists ready,
     resume_all_ready tasks waiting before.(os_assign).(assignReadyVector) ready /\
     after = replace_mutexes
       (map (mutex_release_object holder tasks) before.(os_mutexes))
       (replace_global_ready_vector ready
         (replace_global_delays (resume_all_delays tasks waiting before.(os_delays))
           (replace_task_desc_map (mutex_release_task_map tasks waiting) before)))).

(** 类型化待证义务，非公理：合法共享状态上批量效果有后继。
    它及空间重建由后续实现证明完成，本阶段不宣称已证。 *)
Definition mutex_release_all_total_obligation : Prop :=
  forall sg holder before,
    os_inv sg before |--
      “ exists after, mutex_release_all_by_holder_effect holder before after ” &&
      os_inv sg before.
