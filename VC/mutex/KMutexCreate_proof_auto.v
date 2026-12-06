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

Lemma proof_of_KMutexCreate_return_wit_1 : KMutexCreate_return_wit_1.
Proof. Admitted.

Lemma proof_of_KMutexCreate_return_wit_2 : KMutexCreate_return_wit_2.
Proof. Admitted.

Lemma proof_of_KMutexCreate_partial_solve_wit_1 : KMutexCreate_partial_solve_wit_1.
Proof. Admitted.

