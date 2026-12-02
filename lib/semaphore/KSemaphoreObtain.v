Require Import Coq.ZArith.ZArith Coq.Lists.List.
From MonadLib.MonadErr Require Import MonadErrHoare monadesafe_lib.
Require Export CRTOS_Verify.lib.semaphore.KSemaphoreAbandon.
Require Export CRTOS_Verify.lib.pendlist.LinklistSuspend.
Require Export CRTOS_Verify.lib.delay.KTaskSetDelayState.
Require Export CRTOS_Verify.lib.common.TickConversion.
Import ListNotations MonadErr Monad MonadNotation.
Local Open Scope Z_scope.
Local Open Scope monad.
Local Open Scope sac.

(** 0和-1不经毫秒转换；有限等待使用当前源码64位乘法转换。 *)
Definition semaphore_wait_ticks (msec : Z) : Z :=
  if Z.eq_dec msec 0 then 0 else if Z.eq_dec msec KWAIT_FOREVER then KWAIT_FOREVER
  else tick_from_time_ms msec.

(** 挂起前仅将当前任务exstatus清零。 *)
Definition semaphore_clear_status (task : Z) (d : TaskDescriptorAbs)
    (st : VarGlobalState) : VarGlobalState :=
  replace_task_desc_map (update_task_desc_map task (set_task_desc_exstatus d KOK)
    st.(os_tasks).(task_desc_map)) st.

(** 一次主临界区结束后的动作；Wait 保存 C 缓存的任务地址。
    错误码是正常返回结果，不属于 monad err。 *)
Inductive SemaphoreObtainAction : Type :=
  | ObtainMissing
  | ObtainAcquired
  | ObtainTimeout
  | ObtainNoMemory
  | ObtainWait (task : Z).

(** 等待建立按清 exstatus、挂起、安装 delay、失败回滚的实际顺序执行。
    中间状态之间没有环境转换；回滚读取 delayed 中的描述符，保留实际后态。 *)
Definition semaphore_obtain_wait_setup (sem task ticks : Z)
    (before : VarGlobalState) (action : SemaphoreObtainAction)
    (after : VarGlobalState) : Prop :=
  task = before.(os_assign).(assignRunningTask) /\ task <> NULL_PTR /\
  exists desc suspended,
    before.(os_tasks).(task_desc_map) task = Some desc /\
    linklist_suspend_prio sem task (semaphore_clear_status task desc before) suspended /\
    ((ticks < 0 /\ action = ObtainWait task /\ after = suspended) \/
     (0 < ticks /\ exists sd delay_ptr rc delayed,
       suspended.(os_tasks).(task_desc_map) task = Some sd /\
       ktask_set_delay_step task sd ticks delay_ptr suspended rc delayed /\
       ((rc = KOK /\ action = ObtainWait task /\ after = delayed) \/
        (rc <> KOK /\ action = ObtainNoMemory /\ exists dd,
          delayed.(os_tasks).(task_desc_map) task = Some dd /\
          ktask_wakeup_step task dd delayed after)))).

(** 主临界区的整体效果，按 action 区分各出口的前后态。
    查询复用 semaphore_lookup；它保持状态。扣减、等待建立和回滚均在此
    单次观察内完成，调度及最后的 exstatus 读取由顶层 monad 组合。 *)
Definition abs_semaphore_obtain_locked (id ticks : Z)
    : program VarGlobalState SemaphoreObtainAction :=
  {| nrm := fun before action after =>
       match action with
       | ObtainMissing =>
           (semaphore_lookup id).(nrm) before None after
       | ObtainAcquired => exists sem,
           (semaphore_lookup id).(nrm) before (Some sem) before /\
           0 < sem.(semaphore_value) /\
           after = replace_semaphores
             (semaphore_set_value sem.(semaphore_addr) (sem.(semaphore_value)-1)
               before.(os_semaphores)) before
       | ObtainTimeout => exists sem,
           (semaphore_lookup id).(nrm) before (Some sem) before /\
           sem.(semaphore_value) = 0 /\ ticks = 0 /\ after = before
       | ObtainNoMemory => exists sem task,
           (semaphore_lookup id).(nrm) before (Some sem) before /\
           sem.(semaphore_value) = 0 /\ ticks <> 0 /\
           semaphore_obtain_wait_setup sem.(semaphore_addr) task ticks before action after
       | ObtainWait task => exists sem,
           (semaphore_lookup id).(nrm) before (Some sem) before /\
           sem.(semaphore_value) = 0 /\ ticks <> 0 /\
           semaphore_obtain_wait_setup sem.(semaphore_addr) task ticks before action after
       end;
     err := fun _ => False |}.

(** PC-002 已提供当前任务非空、published、RUNNING；entry 不重复承担这些事实。
    仅检查任务 Lock 允许的观察，且只约束实际阻塞路径：
    服务任务不能移交 IPC 等待链。有限等待沿用 set-delay 所需的当前时间窗口。
    挂起后的 NULL/inactive delay 由 LinklistSuspend 的效果建立，不作为入口假设。 *)
Definition semaphore_obtain_entry (sg : StableGlobalState) (id ticks : Z)
    (states : VarGlobalState -> Prop) : Prop :=
  forall st, states st -> current_task_running st -> os_inv sg st |--
    “ forall sem, In sem st.(os_semaphores) -> sem.(semaphore_id) = id ->
      sem.(semaphore_value) = 0 -> ticks <> 0 ->
      let task := st.(os_assign).(assignRunningTask) in
      ktask_not_os_service task st /\
      (0 < ticks ->
        delay_list_window st.(os_tick) st.(os_delays).(delay_active_nodes)) ”.
(** 调度后只读缓存任务的exstatus，不把调度前后状态强行相等。
    调度可能不终止；缓存 task 与新当前任务的身份尚无恢复协议关联，
    因而仍由 assertS 检查该缓存任务在允许的锁观察中存在。 *)
Definition semaphore_status_entry (sg : StableGlobalState) (task : Z)
    (states : VarGlobalState -> Prop) : Prop :=
  forall st, states st -> current_task_running st -> os_inv sg st |--
    “ exists d, st.(os_tasks).(task_desc_map) task = Some d ”.
Definition semaphore_read_status (task : Z) : program VarGlobalState Z :=
  {| nrm := fun before r after => after = before /\ exists d,
       before.(os_tasks).(task_desc_map) task = Some d /\ r = d.(tdExstatus);
     err := fun _ => False |}.

Definition abs_semaphore_obtain (sg : StableGlobalState) (id msec : Z)
    : program (VarGlobalState -> Prop) Z :=
  IF (semaphore_id_invalid id \/
      (msec < 0 /\ msec <> KWAIT_FOREVER))
    (ret (-KERROR))
    (let ticks := semaphore_wait_ticks msec in
     assertS (semaphore_obtain_entry sg id ticks) ;;
     action <- task_atomic_cmd (abs_semaphore_obtain_locked id ticks) ;;
     match action with
     | ObtainMissing => ret (-KERROR)
     | ObtainAcquired => ret KOK
     | ObtainTimeout => ret (-KTIMEOUT)
     | ObtainNoMemory => ret (-NOMEMORY)
     | ObtainWait task =>
         abs_ktask_assign ;;
         assertS (semaphore_status_entry sg task) ;;
         task_atomic_cmd (semaphore_read_status task)
     end).

(** 注解直接展开调度后的 assertS 与原子读取；checked 条件约束新的
    rely 观察集合，不要求调度前后状态相等，也不承诺调度终止。 *)
Lemma semaphore_obtain_status_continuation sg task st X :
  safeExec (LastSeen st)
    (assertS (semaphore_status_entry sg task) ;;
     task_atomic_cmd (semaphore_read_status task)) X <->
  semaphore_status_entry sg task (Crtos_RTrans st) /\
  safeExec (LastSeen st) (task_atomic_cmd (semaphore_read_status task)) X.
Proof.
  assert (Hentry : forall states, LastSeen st states ->
      (semaphore_status_entry sg task states <->
       semaphore_status_entry sg task (Crtos_RTrans st))).
  { intros states Heq. unfold LastSeen in Heq.
    unfold semaphore_status_entry. split; intros H observed Hobs Hrun;
      apply H; [apply (Heq observed); exact Hobs | exact Hrun |
                apply (Heq observed); exact Hobs | exact Hrun]. }
  unfold safeExec, safe. split.
  - intros [states [Hseen Hsafe]].
    apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
    apply (proj1 (wp_assertS _ _ states)) in Hsafe.
    destruct Hsafe as [Hchecked Hread]. split.
    + apply (proj1 (Hentry states Hseen)); exact Hchecked.
    + exists states; auto.
  - intros [Hchecked [states [Hseen Hread]]].
    exists states. split; [exact Hseen|].
    apply (proj2 (wp_bind _ _ _ states)).
    apply (proj2 (wp_assertS _ _ states)). split; [|exact Hread].
    apply (proj2 (Hentry states Hseen)); exact Hchecked.
Qed.

(** 锁内各 C 出口使用的效果引理；不引入新的原子边界。 *)
Lemma semaphore_obtain_missing id ticks before :
  (semaphore_lookup id).(nrm) before None before ->
  (abs_semaphore_obtain_locked id ticks).(nrm) before ObtainMissing before.
Proof. exact (fun H => H). Qed.

Lemma semaphore_obtain_acquired id ticks before sem :
  (semaphore_lookup id).(nrm) before (Some sem) before ->
  0 < sem.(semaphore_value) ->
  (abs_semaphore_obtain_locked id ticks).(nrm) before ObtainAcquired
    (replace_semaphores
      (semaphore_set_value sem.(semaphore_addr) (sem.(semaphore_value)-1)
        before.(os_semaphores)) before).
Proof. intros Hlookup Hvalue. exists sem; auto. Qed.

Lemma semaphore_obtain_timeout id before sem :
  (semaphore_lookup id).(nrm) before (Some sem) before ->
  sem.(semaphore_value) = 0 ->
  (abs_semaphore_obtain_locked id 0).(nrm) before ObtainTimeout before.
Proof. intros Hlookup Hvalue. exists sem; auto. Qed.

Lemma semaphore_obtain_wait id ticks before after sem task :
  (semaphore_lookup id).(nrm) before (Some sem) before ->
  sem.(semaphore_value) = 0 -> ticks <> 0 ->
  semaphore_obtain_wait_setup sem.(semaphore_addr) task ticks
    before (ObtainWait task) after ->
  (abs_semaphore_obtain_locked id ticks).(nrm) before (ObtainWait task) after.
Proof. intros. exists sem; auto. Qed.

Lemma semaphore_obtain_no_memory id ticks before after sem task :
  (semaphore_lookup id).(nrm) before (Some sem) before ->
  sem.(semaphore_value) = 0 -> ticks <> 0 ->
  semaphore_obtain_wait_setup sem.(semaphore_addr) task ticks
    before ObtainNoMemory after ->
  (abs_semaphore_obtain_locked id ticks).(nrm) before ObtainNoMemory after.
Proof. intros. exists sem, task; auto. Qed.
