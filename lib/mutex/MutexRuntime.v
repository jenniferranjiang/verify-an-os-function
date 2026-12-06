(** Mutex Obtain/Abandon 共用的状态更新和观察边界。
    对象仍由 MutexInv 拥有，任务字段由 TaskInv 拥有，不复制任何空间资源。 *)
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem IntLib.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Require Export CRTOS_Verify.lib.mutex.KMutexDelete.
Require Export CRTOS_Verify.lib.task.GetKTaskDescriptor.
Require Export CRTOS_Verify.lib.assign.KTaskOsAssign.
Require Export CRTOS_Verify.lib.pendlist.LinklistResume.
Require Export CRTOS_Verify.lib.pendlist.LinklistSuspend.
Require Export CRTOS_Verify.lib.common.TickConversion.
Import ListNotations MonadErr Monad MonadNotation.
Local Open Scope Z_scope.
Local Open Scope monad.
Local Open Scope sac.

(** 只替换按管理链顺序遇到的第一个地址匹配项，保持其余对象及顺序。 *)
Fixpoint mutex_runtime_update (p : addr) (f : MutexAbs -> MutexAbs)
    (objects : MutexState) : MutexState :=
  match objects with
  | nil => nil
  | m :: rest => if Z.eq_dec m.(mutex_addr) p then f m :: rest
                 else m :: mutex_runtime_update p f rest
  end.

Definition mutex_runtime_fields (m : MutexAbs)
    (value count holder priority : Z) : MutexAbs :=
  {| mutex_addr := m.(mutex_addr); mutex_id := m.(mutex_id);
     mutex_value := value; mutex_recursive_count := count;
     mutex_original_priority := priority; mutex_holder := holder;
     mutex_pending_addrs := m.(mutex_pending_addrs) |}.

Definition mutex_runtime_write (p : addr) (f : MutexAbs -> MutexAbs)
    (st : VarGlobalState) : VarGlobalState :=
  replace_mutexes (mutex_runtime_update p f st.(os_mutexes)) st.

Definition mutex_task_status (task : addr) (value : Z)
    (st : VarGlobalState) : VarGlobalState :=
  match st.(os_tasks).(task_desc_map) task with
  | None => st
  | Some d => replace_task_desc_map
      (update_task_desc_map task (set_task_desc_exstatus d value)
        st.(os_tasks).(task_desc_map)) st
  end.

(** 缓存task和mutex的有效域在首次访问前检查。getter不授予跨解锁的存活凭证。
    此处只要求实际读写所需的登记关系；阻塞时的running身份由Obtain专属entry检查。 *)
Definition mutex_runtime_entry (sg : StableGlobalState) (p task : addr)
    (states : VarGlobalState -> Prop) : Prop :=
  forall st, states st -> current_task_running st -> os_inv sg st |--
    “ mutex_present p st /\ exists d, st.(os_tasks).(task_desc_map) task = Some d ”.

(** 读取缓存任务状态只要求该任务存在，不额外要求mutex存活或task仍是当前任务。 *)
Definition mutex_status_entry (sg : StableGlobalState) (task : addr)
    (states : VarGlobalState -> Prop) : Prop :=
  forall st, states st -> current_task_running st -> os_inv sg st |--
    “ exists d, st.(os_tasks).(task_desc_map) task = Some d ”.

Definition mutex_read_status_locked (task : addr) : program VarGlobalState Z :=
  {| nrm := fun before result after => after = before /\ exists d,
       before.(os_tasks).(task_desc_map) task = Some d /\ result = d.(tdExstatus);
     err := fun _ => False |}.
Definition abs_mutex_read_status (sg : StableGlobalState) (task : addr)
    : program (VarGlobalState -> Prop) Z :=
  assertS (mutex_status_entry sg task) ;;
  task_atomic_cmd (mutex_read_status_locked task).
