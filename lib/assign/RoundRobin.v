From Coq Require Import ZArith List.
From SimpleC.SL Require Import Mem IntLib.
From AUXLib Require Import ListLib.
Require Export CRTOS_Verify.lib.task.KTaskWakeup.
Require Export CRTOS_Verify.lib.common.CrtosHeap.
From SimpleC.SL Require Import IntLib.
Import ListNotations DLL.
Local Open Scope Z_scope.

(** uint32 余额先递减再判零；允许入口余额为零，忠实保留回绕。 *)
Definition rr_rest_after (origin rest : Z) : Z :=
  let decremented := unsigned_last_nbits (rest - 1) 32 in
  if Z.eq_dec decremented 0 then origin else decremented.

(** RRR 仅在本次耗尽且计数小于上限时加一；普通 RR 保留计数。 *)
Definition rr_sched_after (remain : bool) (s : TaskSchedMemberAbs)
    : TaskSchedMemberAbs :=
  mkTaskSchedMemberAbs s.(tsmStat)
    (if remain then
       if Z.eq_dec (unsigned_last_nbits (s.(tsmRestTimeslice) - 1) 32) 0 then
         if Z_lt_dec s.(tsmAdvanceCnt) KTASK_MAX_ADVANCE
         then s.(tsmAdvanceCnt) + 1 else s.(tsmAdvanceCnt)
       else s.(tsmAdvanceCnt)
     else s.(tsmAdvanceCnt))
    s.(tsmCurPrio) s.(tsmOriginTimeslice)
    (rr_rest_after s.(tsmOriginTimeslice) s.(tsmRestTimeslice))
    s.(tsmBitmapColumn) s.(tsmPendList) s.(tsmPendFlag).

(** ISR/IC 模型只更新目标 descriptor；嵌套空临界区调度不产生 rely 步。
    不要求稳定 delay 窗口，因 heartbeat 已递增但扫描尚未进行。 *)
Definition rr_timeslice_after (remain : bool) (task : addr)
    (d : TaskDescriptorAbs) (st : VarGlobalState) : VarGlobalState :=
  replace_task_desc_map
    (update_task_desc_map task (update_sched_member d (rr_sched_after remain d.(tdSchedMember)))
      st.(os_tasks).(task_desc_map)) st.

(** 两种插入均只转移目标 sched_link；不更新 bitmap、highest 或 task 字段。 *)
Definition rr_insert_effect (remain : bool) (task : addr) (d : TaskDescriptorAbs)
    (st after : VarGlobalState) : Prop :=
  exists bucket,
    (if remain then rrr_bucket_insert st.(os_tasks).(task_desc_map)
       d.(tdSchedMember) (sched_link_node task)
       (Znth d.(tdSchedMember).(tsmCurPrio) st.(os_assign).(assignReadyVector).(orvBuckets) nil) bucket
     else bucket = Znth d.(tdSchedMember).(tsmCurPrio)
       st.(os_assign).(assignReadyVector).(orvBuckets) nil ++ [sched_link_node task]) /\
    after = replace_global_ready_vector
      (os_assign_ready_vector_replace_bucket st.(os_assign).(assignReadyVector)
         d.(tdSchedMember).(tsmCurPrio) bucket) st.

Example rr_zero_wrap : rr_rest_after 10 0 = 4294967295.
Proof. reflexivity. Qed.
Example rr_expiry_reload : rr_rest_after 10 1 = 10.
Proof. reflexivity. Qed.
