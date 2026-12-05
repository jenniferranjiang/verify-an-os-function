(** 批量唤醒的公共接口：按等待链所属对象实例化，复用各模块已有批量效果。
    selector 是逻辑参数，不增加 C 参数，也不提供内存权限。
    当前实例覆盖已发布 semaphore/mutex/event；不宣称覆盖未建模消息队列
    或已从全局对象集合注销的私有对象。 *)
Require Import Coq.ZArith.ZArith Coq.Lists.List.
Require Export CRTOS_Verify.lib.mutex.MutexDeleteState.
Require Export CRTOS_Verify.lib.semaphore.KSemaphoreDelete.
Require Export CRTOS_Verify.lib.event.KEventDelete.
Require Export CRTOS_Verify.lib.common.CrtosRules.
From SimpleC.SL Require Import Mem SeparationLogic.
Require Import Logic.LogicGenerator.demo932.Interface.
Import MonadErr Monad MonadNotation.
Local Open Scope Z_scope.
Local Open Scope sac.
Local Open Scope monad.

Inductive ResumeAllQueue : Type :=
| ResumeMutex (p : addr)
| ResumeSemaphore (p : addr)
| ResumeEvent (p : addr).

(** 各实例都指向原对象内的 pend_list 哨兵，不创建替代对象。 *)
Definition resume_all_queue_head (queue : ResumeAllQueue) : addr :=
  match queue with
  | ResumeMutex p => mutex_pending_head p
  | ResumeSemaphore p => semaphore_pending_head p
  | ResumeEvent p => event_pending_head p
  end.

(** 观察边界要求目标对象仍已发布；实际存储由 os_inv 提供。
    Mutex 分支直接复用原入口条件，实例化不加强其调用要求。 *)
Definition resume_all_queue_present (queue : ResumeAllQueue)
    (st : VarGlobalState) : Prop :=
  match queue with
  | ResumeMutex p => mutex_present p st
  | ResumeSemaphore p => exists sem,
      In sem st.(os_semaphores) /\ sem.(semaphore_addr) = p
  | ResumeEvent p => exists event,
      In event st.(os_events) /\ event.(event_addr) = p
  end.

(** 公开效果复用整批前后态关系，不把循环轨迹作为接口。
    各分支保留非目标对象、ID、holder/value 等字段，只清空所选 pending，
    更新被唤醒任务的 exstatus/状态、delay 与 ready。 *)
Definition resume_all_queue_effect (queue : ResumeAllQueue)
    (before after : VarGlobalState) : Prop :=
  match queue with
  | ResumeMutex p => mutex_delete_resume_all_step p before after
  | ResumeSemaphore p => exists sem,
      In sem before.(os_semaphores) /\ sem.(semaphore_addr) = p /\
      semaphore_resume_all_effect p sem.(semaphore_pending_addrs) before after
  | ResumeEvent p => exists event,
      In event before.(os_events) /\ event.(event_addr) = p /\
      event_resume_all_effect p event.(event_pending_addrs) before after
  end.

(** 只检查 PC-002 允许的入口观察；沿用 PC-001，不增加环境假设。 *)
Definition resume_all_queue_entry (sg : StableGlobalState)
    (queue : ResumeAllQueue) (states : VarGlobalState -> Prop) : Prop :=
  forall observed, states observed -> current_task_running observed ->
    os_inv sg observed |-- “ resume_all_queue_present queue observed ”.

Definition abs_resume_all_queue_locked (queue : ResumeAllQueue)
    : program VarGlobalState Z :=
  {| nrm := fun before result after =>
       result = KOK /\ resume_all_queue_effect queue before after;
     err := fun _ => False |}.

(** OC 非空指针路径：取得一次任务临界区观察并批量唤醒。
    NULL 早返回由 C 规格单独列出，不要求一个存在的 queue 实例。 *)
Definition abs_resume_all_queue (sg : StableGlobalState) (queue : ResumeAllQueue)
    : program (VarGlobalState -> Prop) Z :=
  assertS (resume_all_queue_entry sg queue) ;;
  task_atomic_cmd (abs_resume_all_queue_locked queue).
