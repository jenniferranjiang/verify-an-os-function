From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreDelete_goal.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreDelete_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.semaphore.SemaphoreDelete_lib.
Local Open Scope sac.

Lemma proof_of__SemaphoreDelete_entail_wit_2_split_goal_1 : _SemaphoreDelete_entail_wit_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_2 : _SemaphoreDelete_entail_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_1 : _SemaphoreDelete_entail_wit_3_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_2 : _SemaphoreDelete_entail_wit_3_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial : _SemaphoreDelete_entail_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_entail_wit_3 : _SemaphoreDelete_entail_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_4_1 : _SemaphoreDelete_entail_wit_4_1.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_4_2 : _SemaphoreDelete_entail_wit_4_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_1 : _SemaphoreDelete_entail_wit_5_1.
Proof.
  LLM_pre_process ltac:(congruence).
  all: congruence.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_5_2 : _SemaphoreDelete_entail_wit_5_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hrange : 0 <= id <= 65535) by lia.
  assert (Hquery : semaphore_query_id id = id).
  { unfold semaphore_query_id. apply Z.mod_small. lia. }
  assert (Hcurrent : semaphore_id current = semaphore_query_id id) by congruence.
  assert (Hcontains : idmanager_contains
    (semaphore_manager_stable (os_semaphore_stable sg))
    (semaphore_manager (os_semaphores drained)) (semaphore_id current) idnode_2).
  { rewrite PreH13. exact PreH5. }
  rewrite <- PreH12, <- PreH13.
  sepcon_assoc_change.
  sep_apply_l_atomic (retire_empty_semaphore_memory__retirement_commit
    sg drained prefix suffix current idnode_2
    PreH1 PreH3 PreH16 Hcontains PreH6 PreH7 PreH15 id Hrange Hcurrent PreH31).
  rewrite PreH12, PreH14.
  prop_apply_p (retired_nonzero__retirement_commit
    (semaphore_addr original) (semaphore_value original)).
  Intros_p Hp.
  set (after := replace_semaphores
    (semaphore_unpublish (semaphore_addr original) (os_semaphores drained)) drained).
  assert (Hstep : MonadErr.nrm (abs_semaphore_delete_locked id) st_lock true after).
  {
    exists (semaphore_addr original). right. exists original, drained.
    split; [exact PreH8|].
    split; [congruence|].
    split; [reflexivity|]. split; [exact Hp|].
    split.
    - destruct (semaphore_pending_addrs original); [contradiction|reflexivity].
    - split; [exact PreH9|reflexivity].
  }
  Exists after.
  split_pure_spatial.
  - sepcon_assoc_change. cancel.
  - split_pures; dump_pre_spatial; try reflexivity; try assumption; try congruence.
    exact (delete_atomic_continuation__retirement_commit
      sg id before st_lock after true X Hrange PreH28 PreH29 Hstep PreH30).
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_5_3 : _SemaphoreDelete_entail_wit_5_3.
Proof.
  LLM_pre_process ltac:(congruence).
  all: congruence.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_5_4 : _SemaphoreDelete_entail_wit_5_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hrange : 0 <= id <= 65535) by lia.
  assert (Hquery : semaphore_query_id id = id).
  { unfold semaphore_query_id. apply Z.mod_small. lia. }
  assert (Hcurrent : semaphore_id current = semaphore_query_id id) by congruence.
  assert (Hcontains : idmanager_contains
    (semaphore_manager_stable (os_semaphore_stable sg))
    (semaphore_manager (os_semaphores drained)) (semaphore_id current) idnode_2).
  { rewrite PreH13. exact PreH5. }
  rewrite <- PreH12, <- PreH13.
  sepcon_assoc_change.
  sep_apply_l_atomic (retire_empty_semaphore_memory__retirement_commit
    sg drained prefix suffix current idnode_2
    PreH1 PreH3 PreH16 Hcontains PreH6 PreH7 PreH15 id Hrange Hcurrent PreH31).
  rewrite PreH12, PreH14.
  prop_apply_p (retired_nonzero__retirement_commit
    (semaphore_addr original) (semaphore_value original)).
  Intros_p Hp.
  set (after := replace_semaphores
    (semaphore_unpublish (semaphore_addr original) (os_semaphores drained)) drained).
  assert (Hstep : MonadErr.nrm (abs_semaphore_delete_locked id) st_lock false after).
  {
    exists (semaphore_addr original). right. exists original, drained.
    split; [exact PreH8|].
    split; [congruence|].
    split; [reflexivity|]. split; [exact Hp|].
    split.
    - rewrite PreH27. reflexivity.
    - split; [exact PreH9|reflexivity].
  }
  Exists after.
  split_pure_spatial.
  - sepcon_assoc_change. cancel.
  - split_pures; dump_pre_spatial; try reflexivity; try assumption; try congruence.
    exact (delete_atomic_continuation__retirement_commit
      sg id before st_lock after false X Hrange PreH28 PreH29 Hstep PreH30).
Qed.

Lemma proof_of__SemaphoreDelete_return_wit_2 : _SemaphoreDelete_return_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_return_wit_3 : _SemaphoreDelete_return_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure : _SemaphoreDelete_partial_solve_wit_11_pure.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure : _SemaphoreDelete_partial_solve_wit_18_pure.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure : _SemaphoreDelete_partial_solve_wit_19_pure.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_1_split_goal_1 : _SemaphoreDelete_which_implies_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_1 : _SemaphoreDelete_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1 : _SemaphoreDelete_which_implies_wit_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial : _SemaphoreDelete_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2 : _SemaphoreDelete_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_3 : _SemaphoreDelete_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial : _SemaphoreDelete_which_implies_wit_4_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_4 : _SemaphoreDelete_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1 : _SemaphoreDelete_which_implies_wit_5_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial : _SemaphoreDelete_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5 : _SemaphoreDelete_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial : _SemaphoreDelete_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_6 : _SemaphoreDelete_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial : _SemaphoreDelete_which_implies_wit_7_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_7 : _SemaphoreDelete_which_implies_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_8 : _SemaphoreDelete_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1 : _SemaphoreDelete_which_implies_wit_9_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial : _SemaphoreDelete_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9 : _SemaphoreDelete_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial : _SemaphoreDelete_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreDelete_which_implies_wit_10 : _SemaphoreDelete_which_implies_wit_10.
Proof. Admitted.

