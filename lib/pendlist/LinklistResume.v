Require Import Coq.ZArith.ZArith Coq.Lists.List Coq.Strings.String.
From SimpleC.SL Require Import Mem CNotation.
Require Export CRTOS_Verify.lib.task.KTaskWakeup.
Import ListNotations KTaskCNotation.
Local Open Scope Z_scope.
Local Open Scope string_scope.
Local Open Scope list_scope.
Local Open Scope sac.

(** 已由 os_inv 拥有的 IPC 等待链：head 是真实哨兵地址，waiting 保存
    任务基址顺序。本纯关联不复制哨兵、sched_link 或任务字段的所有权。
    当前通用 wakeup 模型覆盖 semaphore/mutex/event；不声称覆盖尚未
    接入该模型的任意外部链或 dataqueue 私有等待链。 *)
Definition linklist_pending_nodes (head : addr) (st : VarGlobalState)
    (waiting : list addr) : Prop :=
  (exists sem, let p := sem.(semaphore_addr) in
    In sem st.(os_semaphores) /\
    head = &(p # "Semaphore" ->ₛ "pend_list") /\
    waiting = sem.(semaphore_pending_addrs)) \/
  (exists mutex, let p := mutex.(mutex_addr) in
    In mutex st.(os_mutexes) /\
    head = &(p # "Mutex" ->ₛ "pend_list") /\
    waiting = mutex.(mutex_pending_addrs)) \/
  (exists event, let p := event.(event_addr) in
    In event st.(os_events) /\
    head = &(p # "Event" ->ₛ "pend_list") /\
    waiting = event.(event_pending_addrs)).

(** LinklistResume 只唤醒当前队首：保留其 exstatus，取消 delay、移入 ready，
    并清除任务 pend_list/pend_flag。其余分量由 ktask_wakeup_step 精确约束；
    后态链序列给出原链尾部。函数不调度、不写 holder，也不清空整条链。
    C 不检查空链；非空性是有效读取队首任务所必需的入口条件。 *)
Definition linklist_resume_head_effect (head : addr)
    (before after : VarGlobalState) : Prop :=
  exists task rest desc,
    linklist_pending_nodes head before (task :: rest) /\
    before.(os_tasks).(task_desc_map) task = Some desc /\
    desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
    ktask_wakeup_step task desc before after /\
    linklist_pending_nodes head after rest.

(** 已登记且 SUSPEND 的输入上，从既有 wakeup_by_id_ic 推导
    registered_suspended_ic 所需的 ID 唯一性义务。这里只给待证命题，
    不新增公理，不证明旧接口对未登记 ID 的过宽前提正确。 *)
Definition registered_suspended_wakeup_derivation_obligation : Prop :=
  forall sg before id task desc actual actual_desc result after,
    get_task_with_idnode_success sg before id task ->
    before.(os_tasks).(task_desc_map) task = Some desc ->
    desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
    get_task_with_idnode_success sg before id actual ->
    before.(os_tasks).(task_desc_map) actual = Some actual_desc ->
    ((actual_desc.(tdSchedMember).(tsmStat) <> TSK_SUSPEND /\
      result = -KERROR /\ after = before) \/
     (actual_desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
      result = KOK /\ ktask_wakeup_step actual actual_desc before after)) ->
    os_inv sg before |--
      “ result = KOK /\ ktask_wakeup_step task desc before after ” &&
      os_inv sg before.
