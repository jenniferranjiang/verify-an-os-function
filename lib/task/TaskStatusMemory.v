From Coq Require Import ZArith Lia.
From SimpleC.SL Require Import Mem SeparationLogic.
Require Import Logic.LogicGenerator.demo932.Interface.
Require Export CRTOS_Verify.lib.common.CrtosRules.
Require Export CRTOS_Verify.lib.task.TaskStatus.

Local Open Scope Z_scope.
Local Open Scope sac.

(** 2.2 的 valid_object 字节界与旧 isvalidptr_char 完全等价；
    保留原先允许地址 0 的表示语义，不额外加入非空前提。 *)
Lemma task_status_valid_address_legacy_equiv p :
  valid_object p (sizeof(CHAR)) 1 <-> p >= 0 /\ p <= addr_max_unsigned.
Proof.
  unfold valid_object, Arch.valid_object, Arch.valid_addr_range,
    aligned, Arch.aligned.
  rewrite sizeof_char, Z.mod_1_r. lia.
Qed.

(** 将新版单字节向量存储与 2.1 的原始字节公式作双向比较。
    只在既有 CriticalSTS 模型内换表示，不采用新版默认 FunAssertion。 *)
Lemma task_status_uchar_storage_legacy_equiv p raw :
  (p # UChar |-> raw) --||--
  “ (p >= 0 /\ p <= addr_max_unsigned) /\
     raw >= 0 /\ raw <= Byte.max_unsigned ” && store_byte p raw.
Proof.
  unfold store_uchar, store_uinteger.
  rewrite <- store_byte_equiv_store_bytes_Z.
  split; Intros; entailer!;
    unfold valid_object, Arch.valid_object, Arch.valid_addr_range,
      aligned, Arch.aligned, valid_unsigned_value in *;
    change (2 ^ (8 * Z.of_nat 1)) with 256 in *;
    change Byte.max_unsigned with 255 in *;
    rewrite ?Z.mod_1_r in *; lia.
Qed.

(** 状态属于语义层，原始字节只在此存在量中保存。非法编码同样可读。 *)
Definition store_task_status (p : addr) (status : TaskStatus) : Assertion :=
  EX raw : Z, “ decode_task_status raw = status ” && p # UChar |-> raw.

Lemma store_task_status_fold : forall p raw,
  p # UChar |-> raw |-- store_task_status p (decode_task_status raw).
Proof. intros; unfold store_task_status; Exists raw; entailer!. Qed.

Lemma store_task_status_valid : forall p status,
  store_task_status p status |-- “ valid_object p (sizeof(CHAR)) 1 ”.
Proof.
  intros; unfold store_task_status; Intros raw.
  prop_apply (valid_store_uchar p raw); Intros. entailer!.
Qed.

Lemma store_task_status_permission : forall p status,
  store_task_status p status |-- p # UChar |->_ .
Proof.
  intros; unfold store_task_status; Intros raw.
  sep_apply store_uchar_undef_store_uchar; entailer!.
Qed.
