From Coq Require Import ZArith.
Local Open Scope Z_scope.

(** 对应 xs_base.h 的 EOK、ERROR、ETIMEOUT、EFULL、ENOMEMORY、EINVALED。
    错误码保持正值，由接口按源码约定返回其负值；名称避开 C 宏。 *)
Definition KOK : Z := 0.
Definition KERROR : Z := 1.
Definition KTIMEOUT : Z := 2.
Definition KFULL : Z := 3.
Definition NOMEMORY : Z := 5.
Definition INVALID : Z := 10.

(** 对应 WAITING_FOREVER；与数值相同的负错误码区分。 *)
Definition KWAIT_FOREVER : Z := -1.

(** 空地址与成功返回码区分；对应 C 的 NONE/NULL。 *)
Definition NULL_PTR : Z := 0.

(** Dataqueue 验证副本初始化/退役后的未登记信号量 ID，不能用无限等待常量表示。 *)
Definition UNREGISTERED_ID : Z := -1.
