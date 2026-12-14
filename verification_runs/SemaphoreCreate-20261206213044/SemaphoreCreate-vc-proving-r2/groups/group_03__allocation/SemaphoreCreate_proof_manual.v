From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreCreate_goal.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreCreate_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.common.AllocationAddress.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreCreate.
Require Import CRTOS_Verify.lib.common.CrtosInv CRTOS_Verify.lib.semaphore.SemaphoreInv.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec.
Import IDNode DLL.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.semaphore.SemaphoreCreate_lib.
Local Open Scope sac.

Lemma proof_of__SemaphoreCreate_entail_wit_1_split_goal_1 : _SemaphoreCreate_entail_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_1_split_goal_2 : _SemaphoreCreate_entail_wit_1_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_1 : _SemaphoreCreate_entail_wit_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [?addr # UShort |-> ?value] =>
      prop_apply_p (store_ushort_range addr value)
  end.
  Intros_p Hrange.
  split_pure_spatial.
  - repeat progress cancel.
  - split_pures; dump_pre_spatial; tauto.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_1 : _SemaphoreCreate_entail_wit_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH3 as [Hpositive Hbounded Haligned].
  cbn [ALIGN_SIZE] in Haligned.
  subst allocated.
  dump_pre_spatial.
  assert (Halign : addr_aligned retval 4) by assumption.
  pose proof (semaphore_field_offsets_trusted retval Halign) as Hlayout.
  destruct Hlayout as [Hid [Hidval [Hidlink [Hval [Hpend [Hlink Hnodes]]]]]].
  rewrite Hlink. lia.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_2 : _SemaphoreCreate_entail_wit_2_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH3 as [Hpositive Hbounded Haligned].
  cbn [ALIGN_SIZE] in Haligned.
  subst allocated.
  dump_pre_spatial.
  assert (Halign : addr_aligned retval 4) by assumption.
  pose proof (semaphore_field_offsets_trusted retval Halign) as Hlayout.
  destruct Hlayout as [Hid [Hidval [Hidlink [Hval [Hpend [Hlink Hnodes]]]]]].
  rewrite Hpend. lia.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_3 : _SemaphoreCreate_entail_wit_2_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst allocated.
  dump_pre_spatial.
  exact (malloc_addr_aligned _ _ PreH3).
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial : _SemaphoreCreate_entail_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst allocated.
  pose proof (malloc_addr_aligned _ _ PreH3) as Halign.
  pose proof (malloc_addr_positive _ _ PreH3) as Hpos.
  pose proof (malloc_addr_bound _ _ PreH3) as Hbound.
  pose proof (semaphore_field_offsets_trusted retval Halign) as Hlayout.
  sep_apply_l_atomic (CRTOS_Verify.lib.semaphore.SemaphoreInv.semaphore_zero_bytes_object retval Hlayout Hpos Hbound Halign).
  Intros_p Hnodes.
  cancel (OutsideCritical sg before).
  cancel (SemaphoreZero retval).
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_2 : _SemaphoreCreate_entail_wit_2.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_2_split_goal_1.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_2_split_goal_2.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_2_split_goal_3.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_1 : _SemaphoreCreate_entail_wit_3_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_2 : _SemaphoreCreate_entail_wit_3_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_3 : _SemaphoreCreate_entail_wit_3_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial : _SemaphoreCreate_entail_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_3 : _SemaphoreCreate_entail_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1 : _SemaphoreCreate_entail_wit_4_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial : _SemaphoreCreate_entail_wit_4_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_4_1 : _SemaphoreCreate_entail_wit_4_1.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1 : _SemaphoreCreate_entail_wit_4_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2 : _SemaphoreCreate_entail_wit_4_2_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial : _SemaphoreCreate_entail_wit_4_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2 : _SemaphoreCreate_entail_wit_4_2.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_entail_wit_5_1 : _SemaphoreCreate_entail_wit_5_1.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_entail_wit_5_2 : _SemaphoreCreate_entail_wit_5_2.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial : _SemaphoreCreate_entail_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_6 : _SemaphoreCreate_entail_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_entail_wit_7_split_goal_1 : _SemaphoreCreate_entail_wit_7_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial : _SemaphoreCreate_entail_wit_7_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_entail_wit_7 : _SemaphoreCreate_entail_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_return_wit_1 : _SemaphoreCreate_return_wit_1.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_return_wit_2 : _SemaphoreCreate_return_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_return_wit_3 : _SemaphoreCreate_return_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_return_wit_4 : _SemaphoreCreate_return_wit_4.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1 : _SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_6_pure : _SemaphoreCreate_partial_solve_wit_6_pure.
Proof. Admitted.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1 : _SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_8_pure : _SemaphoreCreate_partial_solve_wit_8_pure.
Proof. Admitted.

