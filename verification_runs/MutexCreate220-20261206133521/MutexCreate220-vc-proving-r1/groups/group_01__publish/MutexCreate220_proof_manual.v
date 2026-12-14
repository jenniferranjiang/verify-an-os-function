From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexCreate220_goal.
From CRTOS_Verify.VC.mutex Require Import MutexCreate220_proof_auto.
Require Import CRTOS_Verify.lib.common.AllocationAddress.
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

Lemma proof_of__MutexCreate_entail_wit_1_1_split_goal_1 : _MutexCreate_entail_wit_1_1_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_entail_wit_1_1 : _MutexCreate_entail_wit_1_1.
Proof. Admitted.

Lemma proof_of__MutexCreate_entail_wit_1_2_split_goal_1 : _MutexCreate_entail_wit_1_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia).
  unfold idmanager_min_free_id in PreH5.
  unfold mutex_context in PreH8.
  lia.
Qed.

Lemma proof_of__MutexCreate_entail_wit_1_2 : _MutexCreate_entail_wit_1_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_entail_wit_1_2_split_goal_1.
Qed.

Lemma proof_of__MutexCreate_return_wit_2 : _MutexCreate_return_wit_2.
Proof. Admitted.

Lemma proof_of__MutexCreate_return_wit_3 : _MutexCreate_return_wit_3.
Proof. Admitted.

Lemma proof_of__MutexCreate_return_wit_4 : _MutexCreate_return_wit_4.
Proof. Admitted.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1 : _MutexCreate_partial_solve_wit_3_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2 : _MutexCreate_partial_solve_wit_3_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3 : _MutexCreate_partial_solve_wit_3_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure : _MutexCreate_partial_solve_wit_3_pure.
Proof. Admitted.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1 : _MutexCreate_partial_solve_wit_13_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(assumption).
  dump_pre_spatial.
  unfold dll_insert_anchor.
  right. reflexivity.
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure : _MutexCreate_partial_solve_wit_13_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_1 : _MutexCreate_which_implies_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_2 : _MutexCreate_which_implies_wit_1_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial : _MutexCreate_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_1 : _MutexCreate_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_1 : _MutexCreate_which_implies_wit_2_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_2 : _MutexCreate_which_implies_wit_2_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_3 : _MutexCreate_which_implies_wit_2_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_4 : _MutexCreate_which_implies_wit_2_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial : _MutexCreate_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2 : _MutexCreate_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_1 : _MutexCreate_which_implies_wit_3_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_2 : _MutexCreate_which_implies_wit_3_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial : _MutexCreate_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3 : _MutexCreate_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_4 : _MutexCreate_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial : _MutexCreate_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_5 : _MutexCreate_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_1 : _MutexCreate_which_implies_wit_6_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia).
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_2 : _MutexCreate_which_implies_wit_6_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia).
  dump_pre_spatial.
  unfold abs_mutex_create in PreH6 at 1. prog_nf in PreH6.
  safe_choice_r PreH6.
  eapply (highstependret_derive _ _ id
    (fun _ => LastSeen (replace_mutexes (mutex_publish mutex id (os_mutexes st_lock)) st_lock)));
    [|exact PreH6].
  intros states Hstates.
  exists (Crtos_RTrans (replace_mutexes (mutex_publish mutex id (os_mutexes st_lock)) st_lock)).
  split.
  - exists st_lock, (replace_mutexes (mutex_publish mutex id (os_mutexes st_lock)) st_lock).
    split; [apply Hstates; exact PreH7|].
    split; [exact PreH8|]. split.
    + right. exists mutex.
      split; [exact PreH1|]. split; [exact PreH2|].
      split; [exact PreH5|]. split; [exact PreH4|reflexivity].
    + reflexivity.
  - unfold LastSeen. reflexivity.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_3 : _MutexCreate_which_implies_wit_6_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia).
  dump_pre_spatial. unfold idmanager_min_free_id in PreH4.
  unfold mutex_context in PreH3. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_4 : _MutexCreate_which_implies_wit_6_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia).
  dump_pre_spatial. unfold idmanager_min_free_id in PreH4. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial : _MutexCreate_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia).
  rewrite dll_insert_after_dispatch_at_head.
  assert (Hhoff : hoffset (mutex_manager_stable (os_mutex_stable sg)) = 16)
    by (unfold mutex_context in PreH3; tauto).
  rewrite <- (mutex_manager_publish__publish_invariant _ _ mutex id Hhoff).
  unfold mutex_create_frame. Intros_p Hworld.
  unfold os_inv, mutex_inv.
  unfold task_inv. Intros_p Htask.
  split_pure_spatial.
  - destruct PreH3 as [Hptr [_ [_ [_ [_ [Hhead _]]]]]].
    rewrite Hptr, Hhead.
    unfold tick_inv, delay_inv, assign_inv, exstatus_inv.
    cbn [replace_mutexes os_tasks os_tick os_delays os_assign zombie_queue
      os_recycle os_idle os_dataqueues os_events os_isr os_exstatus
      os_semaphores os_mutexes mutex_publish map mutex_link_node
      mutex_created mutex_addr].
    unfold mutex_publish, mutex_link_node. cbn [mutex_created mutex_addr].
    sepcon_assoc_change.
    cancel.
  - split_pures.
    + dump_pre_spatial. apply mutex_publish_world_wf__publish_invariant. exact Hworld.
    + dump_pre_spatial. destruct Htask. constructor; assumption.
    + dump_pre_spatial. exact PreH3.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6 : _MutexCreate_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_2.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_3.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_6_split_goal_4.
Qed.

