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
Proof.
  LLM_pre_process ltac:(reflexivity).
  all: unfold NULL_PTR; reflexivity.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_2 : _SemaphoreDelete_entail_wit_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_entail_wit_2_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_1 : _SemaphoreDelete_entail_wit_3_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: dump_pre_spatial; reflexivity.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_2 : _SemaphoreDelete_entail_wit_3_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  eapply (delete_miss_continuation__lookup_miss sg id before st_lock X).
  - lia.
  - exact PreH7.
  - exact PreH8.
  - rewrite unsigned_last_nbits_eq; [exact PreH4|].
    change (0 <= id < 65536). lia.
  - exact PreH16.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial : _SemaphoreDelete_entail_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sepcon_assoc_change.
  sep_apply_l_atomic (semaphore_manager_close__lookup_views sg st_lock).
  cancel.
Qed.

Lemma proof_of__SemaphoreDelete_entail_wit_3 : _SemaphoreDelete_entail_wit_3.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial.
  - Goal_apply proof_of__SemaphoreDelete_entail_wit_3_split_goal_2.
Qed.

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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold abs_semaphore_delete in PreH7.
  rewrite if_pure_cond_true in PreH7 by (unfold semaphore_id_invalid; lia).
  Exists before.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial. exact PreH7.
Qed.

Lemma proof_of__SemaphoreDelete_return_wit_3 : _SemaphoreDelete_return_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold abs_semaphore_delete in PreH8.
  rewrite if_pure_cond_true in PreH8 by (unfold semaphore_id_invalid; lia).
  Exists before.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial. exact PreH8.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold semaphore_pending_head; dump_pre_spatial; reflexivity.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure : _SemaphoreDelete_partial_solve_wit_11_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply CNotation.addr_of_LE_var_not_zero.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure : _SemaphoreDelete_partial_solve_wit_18_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply CNotation.addr_of_LE_var_not_zero.
Qed.

Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure : _SemaphoreDelete_partial_solve_wit_19_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1.
Qed.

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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply CNotation.addr_of_LE_var_not_zero.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial : _SemaphoreDelete_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (os_inv_manager_view__manager_selection sg st_lock).
  Intros_p Hnodup.
  cancel.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_2 : _SemaphoreDelete_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_3 : _SemaphoreDelete_which_implies_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply semaphore_found_close__lookup_views.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial : _SemaphoreDelete_which_implies_wit_4_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply pending_dll_focus__pending_views; assumption.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_4 : _SemaphoreDelete_which_implies_wit_4.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1 : _SemaphoreDelete_which_implies_wit_5_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. unfold semaphore_pending_nodes.
  exists original. split; [exact PreH1 |].
  split; [symmetry; exact PreH2 | reflexivity].
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial : _SemaphoreDelete_which_implies_wit_5_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold delete_pending_restore, semaphore_pending_head.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_5 : _SemaphoreDelete_which_implies_wit_5.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial : _SemaphoreDelete_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply resume_id_cell_focus__id_read_views; eassumption.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_6 : _SemaphoreDelete_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial : _SemaphoreDelete_which_implies_wit_7_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold delete_id_restore.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_7 : _SemaphoreDelete_which_implies_wit_7.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_8 : _SemaphoreDelete_which_implies_wit_8.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct (resume_keeps_semaphore_fields__manager_selection
    sem original st_lock drained PreH1 PreH2 PreH3)
    as [current [Hcurrent [Haddr [Hid [Hvalue Hpending]]]]].
  destruct (in_split current (os_semaphores drained) Hcurrent)
    as [prefix [suffix Hsplit]].
  assert (Hquery : idmanager_query (semaphore_manager (os_semaphores drained))
    (semaphore_id original) = true).
  { unfold idmanager_query. cbn [semaphore_manager].
    apply id_in_ids_true_iff. rewrite <- Hid.
    apply in_map. exact Hcurrent. }
  Exists current prefix suffix.
  sep_apply_l_atomic (os_inv_manager_view__manager_selection sg drained).
  Intros_p Hnodup.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1 : _SemaphoreDelete_which_implies_wit_9_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold delete_manager_frame. Intros_p Hcontext.
  dump_pre_spatial. exact Hcontext.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial : _SemaphoreDelete_which_implies_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold delete_manager_frame. Intros_p Hcontext.
  unfold semaphore_context in Hcontext.
  destruct Hcontext as [_ [_ [_ [_ [_ Hhead]]]]].
  rewrite PreH1, map_app. cbn [map].
  unfold semaphore_link_node at 2.
  rewrite PreH2, Hhead.
  cancel.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_9 : _SemaphoreDelete_which_implies_wit_9.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial.
  - Goal_apply proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial : _SemaphoreDelete_which_implies_wit_10_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply retired_to_raw__retired_raw.
Qed.

Lemma proof_of__SemaphoreDelete_which_implies_wit_10 : _SemaphoreDelete_which_implies_wit_10.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial.
Qed.

