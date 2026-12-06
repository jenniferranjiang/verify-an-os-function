(** GetKTaskDescriptor 自己取锁读 Assign.os_running_task，然后归还全局资源。
    这里只描述实际查询，不把返回的缓存指针当成跨解锁的存活凭证。 *)
Require Export CRTOS_Verify.lib.common.CrtosInv.
From SimpleC.SL Require Import Mem.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import MonadErr Monad MonadNotation.
Local Open Scope monad.

Definition get_ktask_descriptor_locked : program VarGlobalState addr :=
  {| nrm := fun before task after =>
       after = before /\ task = before.(os_assign).(assignRunningTask);
     err := fun _ => False |}.

(** 通用 OC getter 允许返回空指针；调用者应在后续实际访问的观察点建立有效域。 *)
Definition abs_get_ktask_descriptor : program (VarGlobalState -> Prop) addr :=
  os_atomic_cmd get_ktask_descriptor_locked.
