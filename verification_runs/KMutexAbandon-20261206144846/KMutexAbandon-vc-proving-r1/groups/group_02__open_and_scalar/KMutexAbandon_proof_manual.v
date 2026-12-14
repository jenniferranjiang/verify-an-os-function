From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import KMutexAbandon_goal.
From CRTOS_Verify.VC.mutex Require Import KMutexAbandon_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
Local Open Scope sac.

Lemma proof_of_KMutexAbandon_entail_wit_1_split_goal_1 : KMutexAbandon_entail_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_1 : KMutexAbandon_entail_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_KMutexAbandon_entail_wit_1_split_goal_1.
Qed.

Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_1 : KMutexAbandon_entail_wit_2_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_2 : KMutexAbandon_entail_wit_2_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial : KMutexAbandon_entail_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexAbandon_entail_wit_2 : KMutexAbandon_entail_wit_2.
Proof. Admitted.

Lemma proof_of_KMutexAbandon_entail_wit_3 : KMutexAbandon_entail_wit_3.
Proof. Admitted.

Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_1 : KMutexAbandon_entail_wit_4_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_2 : KMutexAbandon_entail_wit_4_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_3 : KMutexAbandon_entail_wit_4_split_goal_3.
Proof. Abort.

Lemma proof_of_KMutexAbandon_entail_wit_4 : KMutexAbandon_entail_wit_4.
Proof. Admitted.

Lemma proof_of_KMutexAbandon_return_wit_3 : KMutexAbandon_return_wit_3.
Proof. Admitted.

Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1 : KMutexAbandon_partial_solve_wit_3_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  exact (proj1 (IntLib.unsigned_Lastnbits_range id 16 ltac:(lia))).
Qed.

Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2 : KMutexAbandon_partial_solve_wit_3_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  change (unsigned_last_nbits id 16 < 2 ^ 16).
  exact (proj2 (IntLib.unsigned_Lastnbits_range id 16 ltac:(lia))).
Qed.

Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure : KMutexAbandon_partial_solve_wit_3_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1.
  - Goal_apply proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2.
Qed.

Lemma proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1 : KMutexAbandon_which_implies_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply addr_of_LE_var_not_zero.
Qed.

Lemma proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial : KMutexAbandon_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv.
  Intros_p Hwf.
  unfold mutex_inv.
  Intros_p Hcontext.
  pose proof (proj1 Hcontext) as Hmanager.
  rewrite Hmanager.
  cancel (store_idmanager (mutex_manager_stable (os_mutex_stable sg))
    (mutex_manager (os_mutexes current)) (&("k_mutex_id_manager"))).
  apply_sepcon_adjoint.
  split_pure_spatial.
  - cancel. intros heap Hheap. exact Hheap.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_KMutexAbandon_which_implies_wit_1 : KMutexAbandon_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial.
  - Goal_apply proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1.
Qed.

