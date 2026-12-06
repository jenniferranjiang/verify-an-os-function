Require Export CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List Coq.Strings.String.
From SimpleC.SL Require Import Mem CNotation.
From SimpleC.StrategyLib Require Import Mapping.
Require Export CRTOS_Verify.lib.task.KTaskSuspend.
Require Export CRTOS_Verify.lib.delay.KTaskSetDelayState.
Require Export CRTOS_Verify.lib.mutex.MutexDeleteState.
Import ListNotations KTaskCNotation.
Local Open Scope Z_scope.
Local Open Scope string_scope.
Local Open Scope list_scope.

(** 排除已登记服务任务；其非READY节点必须自持，不能移交IPC等待链。 *)
Definition ktask_not_os_service (task : addr) (st : VarGlobalState) : Prop :=
 st.(os_recycle).(service_phase) <> ServiceRegistered task /\
 Forall (fun slot => slot.(service_phase) <> ServiceRegistered task) st.(os_idle).

(** 沿用VRTOS合法flag的挂起及优先级插入语义；未知flag在当前源码提前失败。 *)
Definition linklist_suspend_admissible
    (task flag : Z) (before : VarGlobalState) : Prop :=
  exists desc,
    before.(os_tasks).(task_desc_map) task = Some desc /\
    ((flag = 0 \/ flag = 1) ->
      ktask_not_os_service task before /\
      ((task = before.(os_assign).(assignRunningTask) /\
        (desc.(tdSchedMember).(tsmStat) = TSK_READY \/
         desc.(tdSchedMember).(tsmStat) = TSK_RUNNING))
       \/
       (desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
        In task before.(os_tasks).(sched_owned_tasks)))).

(** 首个严格较低优先级的位置。已扫描前缀中的相等优先级留在新节点
    前面；停止后不读取 suffix 的其余元素。不要求原等待链整体有序。
    task 固定规范 sched_link，并由 descs 查询待插入任务的当前优先级。
    RRR 的既有插入关系比较剩余时间片，不能替代这里的优先级比较。 *)

(* cc: 数字越大，优先级越高，优先级从高到低。 *)
Definition linklist_priority_insert
    (descs : addr -> option TaskDescriptorAbs)
    (task : addr) (nodes_bef nodes_aft : list (DL_Node addr)) : Prop :=
  exists desc prefix suffix,
    descs task = Some desc /\
    nodes_bef = prefix ++ suffix /\
    nodes_aft = prefix ++ sched_link_node task :: suffix /\
    Forall (fun node => exists other,
      descs (getData node) = Some other /\
      desc.(tdSchedMember).(tsmCurPrio) <= other.(tdSchedMember).(tsmCurPrio)) prefix /\
    match suffix with
    | [] => True
    | first :: _ => exists other,
        descs (getData first) = Some other /\
        other.(tdSchedMember).(tsmCurPrio) < desc.(tdSchedMember).(tsmCurPrio)
    end.



(** 信号量只替换等待地址序列，地址、ID、value和管理顺序均保持。 *)
Definition semaphore_enqueue_state (sem : addr) (waiting : list addr)
 (before : VarGlobalState) : VarGlobalState :=
 replace_semaphores
  (map (fun s => if Z.eq_dec s.(semaphore_addr) sem then
    {| semaphore_addr := s.(semaphore_addr); semaphore_id := s.(semaphore_id);
       semaphore_value := s.(semaphore_value); semaphore_pending_addrs := waiting |}
    else s) before.(os_semaphores)) before.

(** 已挂起任务的自环sched_link转交给一个信号量；其他资源精确frame。
    顺序序列保存任务地址，空间仍使用SemaphoreInv中的规范sched_link。 *)
Definition linklist_semaphore_enqueue (sem task : addr) (flag : Z)
 (before after : VarGlobalState) : Prop :=
 exists s desc nodes,
  In s before.(os_semaphores) /\ s.(semaphore_addr) = sem /\
  before.(os_tasks).(task_desc_map) task = Some desc /\
  desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
  In task before.(os_tasks).(sched_owned_tasks) /\
  ((flag = 0 /\ nodes = map sched_link_node (s.(semaphore_pending_addrs) ++ [task])) \/
   (flag = 1 /\ linklist_priority_insert before.(os_tasks).(task_desc_map) task
     (map sched_link_node s.(semaphore_pending_addrs)) nodes)) /\
  after = replace_sched_owned_tasks
    (remove Z.eq_dec task before.(os_tasks).(sched_owned_tasks))
    (semaphore_enqueue_state sem (map (@getData addr) nodes)
      (replace_task_desc_map
        (update_task_desc_map task
          (set_task_desc_pending desc (&(sem # "Semaphore" ->ₛ "pend_list")) flag)
          before.(os_tasks).(task_desc_map)) before)).

(** 新版先检查挂起返回码；失败不插链，成功才写等待链身份和策略。 *)
Definition linklist_suspend_step (sem task flag : Z)
 (before : VarGlobalState) (result : Z) (after : VarGlobalState) : Prop :=
 ((flag <> 0 /\ flag <> 1) /\ result = -INVALID /\ after = before) \/
 ((flag = 0 \/ flag = 1) /\ exists staged rc,
  ktask_suspend_step task before rc staged /\
  ((rc <> KOK /\ result = rc /\ after = staged) \/
   (rc = KOK /\ result = KOK /\
    linklist_semaphore_enqueue sem task flag staged after))).

(** Obtain固定PRIO=1；本接口来自新写信号量场景规格，不冒充旧Msg/Event契约特化。 *)
Definition linklist_suspend_prio (sem task : Z) (before after : VarGlobalState) : Prop :=
 linklist_suspend_step sem task 1 before 0 after.

(** Mutex 的等待节点仍来自本地对象序列；不引入上游独立对象 map。
    nodes 与既有 Semaphore 接口一样是规范 sched_link 节点投影。 *)
Definition mutex_pending_nodes (mutex : addr) (st : VarGlobalState)
    (nodes : list (DL_Node addr)) : Prop :=
  exists obj, In obj st.(os_mutexes) /\ obj.(mutex_addr) = mutex /\
    map sched_link_node obj.(mutex_pending_addrs) = nodes.

(** 只更新命中 Mutex 的等待序列，保留对象地址、ID、计数、holder、
    原优先级、管理顺序及其余全局分量。复用已有的首个命中更新接口。 *)
Definition mutex_enqueue_state (mutex : addr) (waiting : list addr)
    (before : VarGlobalState) : VarGlobalState :=
  replace_mutexes (mutex_delete_set_pending mutex waiting before.(os_mutexes)) before.

(** 挂起成功后将自环 sched_link 交给指定 Mutex；同一任务描述符只写
    pend_list/pend_flag。FIFO 尾插及 PRIO 首个较低优先级插入沿用通用关系。 *)
Definition linklist_mutex_enqueue (mutex task : addr) (flag : Z)
    (before after : VarGlobalState) : Prop :=
  exists obj desc nodes,
    In obj before.(os_mutexes) /\ obj.(mutex_addr) = mutex /\
    before.(os_tasks).(task_desc_map) task = Some desc /\
    desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
    In task before.(os_tasks).(sched_owned_tasks) /\
    ((flag = 0 /\ nodes = map sched_link_node (obj.(mutex_pending_addrs) ++ [task])) \/
     (flag = 1 /\ linklist_priority_insert before.(os_tasks).(task_desc_map) task
       (map sched_link_node obj.(mutex_pending_addrs)) nodes)) /\
    after = replace_sched_owned_tasks
      (remove Z.eq_dec task before.(os_tasks).(sched_owned_tasks))
      (mutex_enqueue_state mutex (map (@getData addr) nodes)
        (replace_task_desc_map
          (update_task_desc_map task
            (set_task_desc_pending desc (mutex_pending_head mutex) flag)
            before.(os_tasks).(task_desc_map)) before)).

(** 非空、已发布对象上的一般 Mutex 场景：非法 flag 原样返回；
    SuspendKTask 失败原样传播结果和后态，成功才入队。NULL 分支由独立
    C 契约表达，不因内存资源接口把它误判为成功挂起。 *)
Definition linklist_mutex_suspend_step (mutex task flag : Z)
    (before : VarGlobalState) (result : Z) (after : VarGlobalState) : Prop :=
  ((flag <> 0 /\ flag <> 1) /\ result = -INVALID /\ after = before) \/
  ((flag = 0 \/ flag = 1) /\ exists staged rc,
    ktask_suspend_step task before rc staged /\
    ((rc <> KOK /\ result = rc /\ after = staged) \/
     (rc = KOK /\ result = KOK /\ linklist_mutex_enqueue mutex task flag staged after))).

Definition linklist_mutex_suspend_prio (mutex task : Z)
    (before after : VarGlobalState) : Prop :=
  linklist_mutex_suspend_step mutex task 1 before KOK after.

(** RUNNING 当前任务满足合法 flag 的挂起状态要求；角色限制单独由调用上下文提供。 *)
Lemma linklist_suspend_running_admissible : forall task desc before,
  before.(os_tasks).(task_desc_map) task = Some desc ->
  task = before.(os_assign).(assignRunningTask) ->
  desc.(tdSchedMember).(tsmStat) = TSK_RUNNING ->
  ktask_not_os_service task before ->
  linklist_suspend_admissible task 1 before.
Proof.
  intros task desc before Hdesc Htask Hstatus Hrole.
  exists desc. split; [exact Hdesc|]. intros _. split; [exact Hrole|].
  left. auto.
Qed.

(** PC-002 加锁观察直接满足当前任务的挂起状态前提；服务任务限制仍单独检查。
    只证明 admissibility，不把 LinklistSuspend 的函数体当成已证。 *)
Lemma linklist_suspend_lock_admissible task before :
  current_task_running before ->
  task = before.(os_assign).(assignRunningTask) ->
  ktask_not_os_service task before ->
  linklist_suspend_admissible task 1 before.
Proof.
  intros [_ [desc [Hlookup Hrun]]] -> Hrole.
  eapply linklist_suspend_running_admissible; eauto.
Qed.

(** 取消 delay 后其指针为 NULL 或在 inactive map 中；tick 不变，摘链保持时间窗口。 *)
Lemma linklist_unset_delay_post : forall delay before after,
  ktask_unset_delay_step delay before after ->
  after.(os_tasks) = before.(os_tasks) /\
  (delay = 0 \/ after.(os_delays).(delay_inactive_map) delay <> None) /\
  (delay_list_window before.(os_tick) before.(os_delays).(delay_active_nodes) ->
   delay_list_window after.(os_tick) after.(os_delays).(delay_active_nodes)).
Proof.
  intros delay before after Hstep.
  destruct Hstep as [[Hz ->]|[[Hnz [info [Hinfo ->]]]|[Hnz [info [Hin Hu]]]]].
  - auto.
  - split; [reflexivity|]. split; [right; congruence|auto].
  - destruct Hu as [Hnodes Hmap Hqueues Htasks Htick Hass Hz Hr Hi He Hm Hs His Hx].
    split; [exact Htasks|]. split.
    + right. rewrite Hmap, partial_mapping_update_eq. discriminate.
    + unfold delay_list_window, tick_window. rewrite Htick.
      rewrite !Forall_map. eapply remove_found_Forall. exact Hnodes.
Qed.

(** LinklistSuspend 的 RUNNING 场景后置：实际调用先挂起并取消 delay，再入等待链。
    NULL/inactive 是调用的结果；窗口只需在调用前成立，摘链和入队保持它。 *)
Lemma linklist_suspend_prio_running_post : forall sem task before after desc,
  before.(os_tasks).(task_desc_map) task = Some desc ->
  desc.(tdSchedMember).(tsmStat) = TSK_RUNNING ->
  linklist_suspend_prio sem task before after ->
  exists sd,
    after.(os_tasks).(task_desc_map) task = Some sd /\
    sd.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
    (sd.(tdDelay) = 0 \/ after.(os_delays).(delay_inactive_map) sd.(tdDelay) <> None) /\
    (delay_list_window before.(os_tick) before.(os_delays).(delay_active_nodes) ->
     delay_list_window after.(os_tick) after.(os_delays).(delay_active_nodes)).
Proof.
  intros sem task before after desc Hlookup Hrunning Hstep.
  destruct Hstep as [[Hbad _]|[_ [suspended [ignored [Hs Hresult]]]]];
    [exfalso; tauto|].
  destruct Hresult as [[Hneq [Hresult _]]|[_ [_ He]]];
    [unfold KOK in Hneq; exfalso; congruence|].
  destruct Hs as [Hnz [[Hother [Hrc Hsame]]|[Hcurrent [d [Hd Hs]]]]].
  - subst suspended.
    destruct He as [s [d [nodes [_ [_ [Hd [Hstatus _]]]]]]].
    rewrite Hlookup in Hd. inversion Hd; subst d.
    rewrite Hrunning in Hstatus. discriminate.
  - rewrite Hlookup in Hd. inversion Hd; subst d.
    destruct Hs as [[_ [Hbad _]]|[Hrc [staged [Hstage Hunset]]]];
      [contradiction|].
    pose proof (linklist_unset_delay_post _ _ _ Hunset) as [Htasks [Hdelay Hwindow]].
    destruct Hstage as [Hlookup' Hstatus Hremove Hmap Howned Hids Hptrs
      Hrun Hprio Hdelays Htick Hz Hr Hi Hsem Hmutex Hdq Hevent His Hx].
    destruct He as [s [d [nodes [Hin [Haddr [Hdesc_after [Hstatus' [Howned' [Hinsert ->]]]]]]]]].
    cbn [os_tasks task_desc_map os_tick os_delays replace_sched_owned_tasks
      semaphore_enqueue_state replace_semaphores replace_task_desc_map].
    exists (set_task_desc_pending d (&(sem # "Semaphore" ->ₛ "pend_list")) 1).
    split.
    + unfold update_task_desc_map.
      destruct (Z.eq_dec task task); [reflexivity|contradiction].
    + rewrite Htasks, Hmap in Hdesc_after.
      unfold update_task_desc_map in Hdesc_after.
      destruct (Z.eq_dec task task); [|contradiction].
      inversion Hdesc_after; subst d.
      split; [reflexivity|]. cbn [set_task_desc_pending update_sched_member].
      split; [exact Hdelay|].
      intro Hw. apply Hwindow. rewrite Htick, Hdelays. exact Hw.
Qed.

(** Mutex 挂起具有同样的 delay 取消及时间窗口保持后置；这是复用
    ktask_suspend_step 的纯关系推导，不是 LinklistSuspend 函数体证明。 *)
Lemma linklist_mutex_suspend_prio_running_post : forall mutex task before after desc,
  before.(os_tasks).(task_desc_map) task = Some desc ->
  desc.(tdSchedMember).(tsmStat) = TSK_RUNNING ->
  linklist_mutex_suspend_prio mutex task before after ->
  exists sd,
    after.(os_tasks).(task_desc_map) task = Some sd /\
    sd.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
    (sd.(tdDelay) = 0 \/ after.(os_delays).(delay_inactive_map) sd.(tdDelay) <> None) /\
    (delay_list_window before.(os_tick) before.(os_delays).(delay_active_nodes) ->
     delay_list_window after.(os_tick) after.(os_delays).(delay_active_nodes)).
Proof.
  intros mutex task before after desc Hlookup Hrunning Hstep.
  destruct Hstep as [[Hbad _]|[_ [suspended [ignored [Hs Hresult]]]]];
    [exfalso; tauto|].
  destruct Hresult as [[Hneq [Hresult _]]|[_ [_ He]]];
    [unfold KOK in Hneq, Hresult; exfalso; congruence|].
  destruct Hs as [Hnz [[Hother [Hrc Hsame]]|[Hcurrent [d [Hd Hs]]]]].
  - subst suspended.
    destruct He as [s [d [nodes [_ [_ [Hd [Hstatus _]]]]]]].
    rewrite Hlookup in Hd. inversion Hd; subst d.
    rewrite Hrunning in Hstatus. discriminate.
  - rewrite Hlookup in Hd. inversion Hd; subst d.
    destruct Hs as [[_ [Hbad _]]|[Hrc [staged [Hstage Hunset]]]];
      [contradiction|].
    pose proof (linklist_unset_delay_post _ _ _ Hunset) as [Htasks [Hdelay Hwindow]].
    destruct Hstage as [Hlookup' Hstatus Hremove Hmap Howned Hids Hptrs
      Hrun Hprio Hdelays Htick Hz Hr Hi Hsem Hmutex Hdq Hevent His Hx].
    destruct He as [s [d [nodes [Hin [Haddr [Hdesc_after [Hstatus' [Howned' [Hinsert ->]]]]]]]]].
    cbn [os_tasks task_desc_map os_tick os_delays replace_sched_owned_tasks
      mutex_enqueue_state replace_mutexes replace_task_desc_map].
    exists (set_task_desc_pending d (mutex_pending_head mutex) 1).
    split.
    + unfold update_task_desc_map.
      destruct (Z.eq_dec task task); [reflexivity|contradiction].
    + rewrite Htasks, Hmap in Hdesc_after.
      unfold update_task_desc_map in Hdesc_after.
      destruct (Z.eq_dec task task); [|contradiction].
      inversion Hdesc_after; subst d.
      split; [reflexivity|]. cbn [set_task_desc_pending update_sched_member].
      split; [exact Hdelay|].
      intro Hw. apply Hwindow. rewrite Htick, Hdelays. exact Hw.
Qed.
