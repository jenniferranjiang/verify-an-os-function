Require Export CRTOS_Verify.lib.common.CrtosConstants.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
From SimpleC.SL Require Import Mem.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
Require Export CRTOS_Verify.lib.semaphore.KSemaphoreCreate.
Require Export CRTOS_Verify.lib.dataqueue.KDeInitDataqueue.
Import ListNotations MonadErr.
Import Monad MonadNotation.
Local Open Scope monad.
Local Open Scope Z_scope.

(** 初始有效序列为空；malloc 数组的全部空闲内存由 buffer 谓词拥有。
    malloc 后尚不初始化数组元素；memset 只覆盖20字节queue结构。
    base=0时无数组；n=1允许成功。零长度分配不由公共 allocator 保证失败。 *)
Definition dataqueue_constructed (n base blank data : Z) : DataQueueAbs :=
  {| dq_base := base; dq_max_len := n;
     dq_front := 0; dq_rear := 0; dq_sem_blank := blank; dq_sem_data := data;
     dq_slots := nil |}.

(** 第一段临界区的局部结果；semaphore地址witness随结果跨失败解锁传递，
    不进入模块状态、也不作为用户C参数。 *)
Record DataqueueInitAttempt := {
  dq_attempt_object : DataQueueAbs;
  dq_attempt_refs : DataqueueSemRefs
}.
(** 成功条件直接比较两个实际返回 ID，不把命题包装成布尔表达式。 *)
Definition dataqueue_attempt_succeeded (a : DataqueueInitAttempt) : Prop :=
  0 <= a.(dq_attempt_object).(dq_sem_blank) /\
  0 <= a.(dq_attempt_object).(dq_sem_data).

(** 锁内创建信号量并在同一状态取得其地址见证；失败不产生对象。
    使用公共 IC effect，不增加一次环境观察或额外锁。 *)
Definition dataqueue_create_semaphore (sg : StableGlobalState) (value : Z)
    : program VarGlobalState (Z * option addr) :=
  {| nrm := fun before result after =>
       semaphore_create_ic_effect sg value before (fst result) after /\
       dataqueue_sem_ref (fst result) (snd result) after.(os_semaphores);
     err := fun _ => False |}.

(** 成功路径发布队列；发布前结构和数组属于 caller，发布后由 os_inv 接管。
    这里只描述逻辑登记，内存转移仍由 C contract 的资源完成。 *)
Definition dataqueue_publish_initialized (p : addr) (q : DataQueueAbs)
    : program VarGlobalState unit :=
  update (fun before after =>
    before.(os_dataqueues).(dataqueue_map) p = None /\
    after = replace_dataqueues
      (dataqueue_publish p q before.(os_dataqueues)) before).

(** 在同一临界区内按 malloc、blank create、data create、publish 的次序组合。
    分配失败与两个 create 失败分别保留其局部对象，交给解锁后的 cleanup。
    非零分配候选沿用既有模型的正容量域；不把它说成 allocator 的零长度保证。 *)
Definition abs_init_dataqueue_phase (sg : StableGlobalState) (p n : Z)
    : program VarGlobalState DataqueueInitAttempt :=
  base <- get (fun _ base => base = NULL_PTR \/
    (0 < n /\ base <> NULL_PTR /\ addr_aligned base 4)) ;;
  IF (base = NULL_PTR)
    (ret {| dq_attempt_object := dataqueue_constructed n NULL_PTR UNREGISTERED_ID UNREGISTERED_ID;
            dq_attempt_refs := (None, None) |})
    (blank <- dataqueue_create_semaphore sg (n-1) ;;
     IF (fst blank < 0)
       (ret {| dq_attempt_object := dataqueue_constructed n base (fst blank) UNREGISTERED_ID;
               dq_attempt_refs := (snd blank, None) |})
       (data <- dataqueue_create_semaphore sg 0 ;;
        let a := {| dq_attempt_object := dataqueue_constructed n base (fst blank) (fst data);
                    dq_attempt_refs := (snd blank, snd data) |} in
        IF (fst data < 0) (ret a)
          (dataqueue_publish_initialized p a.(dq_attempt_object) ;; ret a))).

(** 供局部资源推理引用的整体关系，唯一语义来源是上述顺序程序。 *)
Definition dataqueue_init_phase_effect (sg : StableGlobalState) (p n : Z)
    (before : VarGlobalState) (a : DataqueueInitAttempt) (after : VarGlobalState) : Prop :=
  (abs_init_dataqueue_phase sg p n).(nrm) before a after.

(** 成功只经历一段临界区；三类失败均先Unlock，再通过DeInit的IRQ临界区
    清理，最后返回-1。顺序记法保留该可抢占窗口，不把两段合为原子操作。 *)
Definition abs_init_dataqueue (sg : StableGlobalState) (p n : Z)
    : program (VarGlobalState -> Prop) Z :=
  a <- task_atomic_cmd (abs_init_dataqueue_phase sg p n) ;;
  IF (dataqueue_attempt_succeeded a)
    (ret KOK)
    (abs_deinit_dataqueue sg p a.(dq_attempt_object) a.(dq_attempt_refs) ;;
     ret (-KERROR)).
