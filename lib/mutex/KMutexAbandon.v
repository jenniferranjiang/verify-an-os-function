(** _MutexAbandon 的一次锁内释放与其公开 ID 包装。保留 uint8/uint16 截断；
    不假定 holder 非空时 recursive_count 必为正，不恢复已注释掉的优先级。 *)
Require Export CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem IntLib.
Import MonadErr Monad MonadNotation ListNotations.
Local Open Scope Z_scope.
Local Open Scope monad.

Definition mutex_abandon_step (p task : addr) (before : VarGlobalState)
    (result : Z) (resched : bool) (after : VarGlobalState) : Prop :=
  exists m,
    mutex_delete_find_addr p before.(os_mutexes) = Some m /\
    ((task <> m.(mutex_holder) /\ result = -KERROR /\ resched = false /\
      after = mutex_task_status task (-KERROR) before) \/
     (task = m.(mutex_holder) /\ result = KOK /\
      let count := unsigned_last_nbits (m.(mutex_recursive_count) - 1) 8 in
      ((count <> 0 /\ resched = false /\
        after = mutex_runtime_write p
          (fun current => mutex_runtime_fields current current.(mutex_value)
            count current.(mutex_holder) current.(mutex_original_priority)) before) \/
       (count = 0 /\
        ((m.(mutex_pending_addrs) = nil /\ resched = false /\
          after = mutex_runtime_write p
            (fun current => mutex_runtime_fields current
              (unsigned_last_nbits (current.(mutex_value) + 1) 16)
              0 NULL_PTR 255) before) \/
         (exists waiter rest desc,
          m.(mutex_pending_addrs) = waiter :: rest /\
          before.(os_tasks).(task_desc_map) waiter = Some desc /\
          resched = true /\
          linklist_resume_head_effect (mutex_pending_head p)
            (mutex_runtime_write p
              (fun current => mutex_runtime_fields current current.(mutex_value)
                1 waiter desc.(tdSchedMember).(tsmCurPrio)) before) after)))))).

(** 返回值携带源码 resched 标记；仅等待者移交分支在解锁后调度。 *)
Definition mutex_abandon_locked (p task : addr) : program VarGlobalState (Z * bool) :=
  {| nrm := fun before outcome after =>
       mutex_abandon_step p task before (fst outcome) (snd outcome) after;
     err := fun _ => False |}.

(** NULL 输入由独立 C spec 处理。getter 与后续 Lock 之间的缓存有效性/目标存活
    由既有 checked entry 表述，不额外增强可信 Lock 或引入环境保活假设。 *)
Definition abs_mutex_abandon (sg : StableGlobalState) (p : addr)
    : program (VarGlobalState -> Prop) Z :=
  task <- abs_get_ktask_descriptor ;;
  assertS (mutex_runtime_entry sg p task) ;;
  outcome <- task_atomic_cmd (mutex_abandon_locked p task) ;;
  IF (snd outcome = true)
    (abs_ktask_assign ;; ret (fst outcome))
    (ret (fst outcome)).

(** 非负 int32 ID 在真实 IdGetObj 调用处转换为 uint16，沿用现有查询语义。 *)
Definition abs_kmutex_abandon (sg : StableGlobalState) (id : Z)
    : program (VarGlobalState -> Prop) Z :=
  IF (id < 0) (ret (-KERROR))
    (found <- task_atomic_cmd (abs_mutex_lookup_locked id) ;;
     match found with
     | None => ret (-KERROR)
     | Some p => abs_mutex_abandon sg p
     end).
