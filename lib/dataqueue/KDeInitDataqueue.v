From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
From SimpleC.SL Require Import Mem.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
Require Export CRTOS_Verify.lib.semaphore.KSemaphoreDelete.
Require Export CRTOS_Verify.lib.dataqueue.DataqueueInv.
Import ListNotations MonadErr.
Import Monad MonadNotation.
Local Open Scope monad.
Local Open Scope Z_scope.
Local Open Scope sac.

(** 仅函数调用期间保存的 semaphore 地址/ID 对应；不复制其字段或内存。
    负 sentinel 无对象；非负 ID 对应首次取得的地址，跨解锁不重选。
    相同地址/ID可能经历ABA复用；该见证不提供分配世代或永久生命周期身份。 *)
Definition DataqueueSemRefs := (option addr * option addr)%type.
Definition dataqueue_sem_ref (id : Z) (ref : option addr)
    (ss : SemaphoreState) : Prop :=
  match ref with
  | None => id < 0
  | Some p => 0 <= id < 128 /\ exists s,
      In s ss /\ s.(semaphore_addr) = p /\ s.(semaphore_id) = id
  end.

(** 当前 cleanup 接收 caller-owned、尚未发布的对象；删除关联 semaphore 前
    检查保存的地址/ID 对应，及没有已发布 queue 借用命中的对象。
    pending 可为空或非空，等待者处理由 semaphore 的 general effect 描述。
    caller-owned queue 本体/数组始终在 os_inv 之外，直到 free 后返还结构。 *)
Definition dataqueue_cleanup_guard (p : addr) (q : DataQueueAbs) (refs : DataqueueSemRefs)
    (st : VarGlobalState) : Prop :=
  st.(os_dataqueues).(dataqueue_map) p = None /\
  dataqueue_sem_ref q.(dq_sem_blank) (fst refs) st.(os_semaphores) /\
  dataqueue_sem_ref q.(dq_sem_data) (snd refs) st.(os_semaphores) /\
  semaphore_delete_unreferenced q.(dq_sem_blank) st /\
  semaphore_delete_unreferenced q.(dq_sem_data) st.

(** 锁内删除复用 semaphore 的 IC 效果；调用者的 IRQ 临界区仍保持打开。 *)
Definition dataqueue_delete_semaphore (id : Z) : program VarGlobalState unit :=
  update (semaphore_delete_general_ic_effect id).

(** 两次条件删除在同一个 IRQ 临界区内顺序发生，不插入环境转换。
    base free 消费 caller-owned buffer，具体字段由 dataqueue_retired 描述。 *)
Definition abs_deinit_dataqueue_locked (q : DataQueueAbs)
    : program VarGlobalState unit :=
  IF (0 <= q.(dq_sem_blank))
    (dataqueue_delete_semaphore q.(dq_sem_blank)) (ret tt) ;;
  IF (0 <= q.(dq_sem_data))
    (dataqueue_delete_semaphore q.(dq_sem_data)) (ret tt).

Definition dataqueue_cleanup_effect (q : DataQueueAbs)
    (before after : VarGlobalState) : Prop :=
  (abs_deinit_dataqueue_locked q).(nrm) before tt after.

(** 默认审阅白名单001适用：assertS由safeExec承担随后IRQ观察条件，
    不加强trusted IRQ接口，也不将宽松Rely下条件可满足性声称为已证。 *)
Definition dataqueue_cleanup_entry (sg : StableGlobalState) (p : addr) (q : DataQueueAbs)
    (refs : DataqueueSemRefs) (states : VarGlobalState -> Prop) : Prop :=
  forall observed, states observed ->
    os_inv sg observed |-- “ dataqueue_cleanup_guard p q refs observed ”.
Definition abs_deinit_dataqueue (sg : StableGlobalState) (p : addr) (q : DataQueueAbs)
    (refs : DataqueueSemRefs) : program (VarGlobalState -> Prop) unit :=
  assertS (dataqueue_cleanup_entry sg p q refs) ;;
  os_atomic_cmd (abs_deinit_dataqueue_locked q).
