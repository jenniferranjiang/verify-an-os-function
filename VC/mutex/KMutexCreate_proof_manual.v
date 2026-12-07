From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import KMutexCreate_goal.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.mutex.KMutexCreate.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec.
Require Import CRTOS_Verify.lib.task.KTaskWakeup.
Import DLL IDNode.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Local Open Scope sac.

(* Supply the generated interface independently of its automatic placeholders. *)
Module KMutexCreateVerified <: VC_Correct.

Lemma proof_of_KMutexCreate_return_wit_1 : KMutexCreate_return_wit_1.
Proof.
  unfold KMutexCreate_return_wit_1.
  intros sg before X retval after Hfailure Hsafe _.
  Left.
  Exists after.
  split_pure_spatial.
  - cancel (OutsideCritical sg after).
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_KMutexCreate_return_wit_2 : KMutexCreate_return_wit_2.
Proof.
  unfold KMutexCreate_return_wit_2.
  intros sg before X retval after Hlower Hupper Hsafe _.
  Right.
  Exists after.
  split_pure_spatial.
  - cancel (OutsideCritical sg after).
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_KMutexCreate_partial_solve_wit_1 : KMutexCreate_partial_solve_wit_1.
Proof.
  unfold KMutexCreate_partial_solve_wit_1.
  intros sg before X Hsafe.
  split_pure_spatial.
  - cancel (OutsideCritical sg before).
  - split_pures; dump_pre_spatial; assumption.
Qed.

End KMutexCreateVerified.

