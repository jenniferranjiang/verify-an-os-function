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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hpending : semaphore_pending_addrs original <> nil).
  { intro Hnil. rewrite Hnil in PreH8. contradiction. }
  pose proof (semaphore_resume_all_preserves_unreferenced
    (semaphore_addr original) (semaphore_pending_addrs original)
    id st_lock after PreH2 PreH21) as Hchecked.
  Exists after.
  split_pure_spatial.
  - sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity; lia.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_4_2 : _SemaphoreDelete_entail_wit_4_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof PreH3 as Hnil.
  apply map_eq_nil in Hnil.
  Exists st_lock.
  split_pure_spatial.
  - unfold delete_pending_restore, semaphore_pending_head.
    sep_apply_l_atomic (derivable1_wand_elim1
      (store_dll (pure_suspend_sched_link st_lock.(os_tasks).(task_desc_map))
        (&(((original.(semaphore_addr))) # "Semaphore" ->ₛ "pend_list"))
        (map sched_link_node original.(semaphore_pending_addrs)))
      (os_inv sg st_lock)).
    sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity; try lia.
    + unfold semaphore_resume_all_effect. rewrite Hnil. reflexivity.
    + unfold semaphore_pending_nodes. exists original.
      repeat split; try assumption; reflexivity.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_5_1 : _SemaphoreDelete_entail_wit_5_1.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_2 : _SemaphoreDelete_entail_wit_5_2.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_3 : _SemaphoreDelete_entail_wit_5_3.
Proof. Admitted.

Lemma proof_of__SemaphoreDelete_entail_wit_5_4 : _SemaphoreDelete_entail_wit_5_4.
Proof. Admitted.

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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hrange : 0 <= id <= 65535) by lia.
  prop_apply_p (delete_unreferenced_at_lock sg id before st_lock X
    Hrange PreH3 PreH4 PreH5).
  Intros_p Hchecked.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial. exact Hchecked.
Qed.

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

