From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.semaphore Require Import LinklistResume_goal.
From CRTOS_Verify.VC.semaphore Require Import LinklistResume_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.pendlist.LinklistResume.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreAbandon.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreObtain.
Require Import CRTOS_Verify.lib.mutex.MutexDeleteState.
Require Import CRTOS_Verify.VC.semaphore.LinklistResume_lib.
Local Open Scope sac.

Lemma proof_of_LinklistResume_entail_wit_1_general_ic_split_goal_1 : LinklistResume_entail_wit_1_general_ic_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of_LinklistResume_entail_wit_1_general_ic : LinklistResume_entail_wit_1_general_ic.
Proof.
  aggressive_pre_process.
  all: Goal_apply proof_of_LinklistResume_entail_wit_1_general_ic_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_entail_wit_2_null_ic_split_goal_1 : LinklistResume_entail_wit_2_null_ic_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of_LinklistResume_entail_wit_2_null_ic : LinklistResume_entail_wit_2_null_ic.
Proof.
  aggressive_pre_process.
  all: Goal_apply proof_of_LinklistResume_entail_wit_2_null_ic_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1 : LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of_LinklistResume_entail_wit_3_mutex_head_ic : LinklistResume_entail_wit_3_mutex_head_ic.
Proof.
  aggressive_pre_process.
  all: Goal_apply proof_of_LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1 : LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of_LinklistResume_entail_wit_4_semaphore_head_ic : LinklistResume_entail_wit_4_semaphore_head_ic.
Proof.
  aggressive_pre_process.
  all: Goal_apply proof_of_LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_return_wit_1_general_ic : LinklistResume_return_wit_1_general_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity.
  eapply (generic_effect__wake_return sg _ before after target rest desc); [exact PreH10|now rewrite PreH8 in PreH17|exact PreH11|exact PreH12|exact PreH2].
Qed.

Lemma proof_of_LinklistResume_return_wit_2_mutex_head_ic : LinklistResume_return_wit_2_mutex_head_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity.
  eapply (generic_effect__wake_return sg _ before after target rest desc); [exact PreH10|now rewrite PreH8 in PreH18|exact PreH11|exact PreH12|exact PreH2].
Qed.

Lemma proof_of_LinklistResume_return_wit_3_semaphore_head_ic : LinklistResume_return_wit_3_semaphore_head_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (semaphore_addresses__wake_return sg after).
  Intros_p Hnodup.
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity.
    rewrite PreH8 in PreH19.
    pose proof PreH19 as [s [Hin [Haddr Hmap]]].
    exists s, target, rest, desc.
    split; [exact Hin|]. split; [exact Haddr|]. split; [|split; [exact PreH11|]].
    + eapply sched_link_map_inj__wake_return; exact Hmap.
    + eapply step_semaphore_head__wake_return; eauto.
Qed.

Lemma proof_of_LinklistResume_return_wit_4_null_ic_split_goal_1 : LinklistResume_return_wit_4_null_ic_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of_LinklistResume_return_wit_4_null_ic : LinklistResume_return_wit_4_null_ic.
Proof.
  aggressive_pre_process.
  all: Goal_apply proof_of_LinklistResume_return_wit_4_null_ic_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_1_split_goal_1 : LinklistResume_which_implies_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : semaphore_pending_nodes ?p ?st (map sched_link_node ?w),
    E : ?head = semaphore_pending_head ?p
    |- linklist_pending_nodes ?head ?st ?w =>
      destruct H as [obj [Hin [Haddr Hnodes]]];
      pose proof (f_equal (List.map getData) Hnodes) as Hpending;
      rewrite !map_map in Hpending;
      change (map (fun t : Z => t) (semaphore_pending_addrs obj) =
              map (fun t : Z => t) w) in Hpending;
      rewrite !map_id in Hpending;
      left; exists obj; cbn;
      split; [exact Hin | split; [rewrite Haddr; exact E | symmetry; exact Hpending]]
  end.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_1 : LinklistResume_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  all: Goal_apply proof_of_LinklistResume_which_implies_wit_1_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_2 : LinklistResume_which_implies_wit_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct waiting as [| first tail]; [contradiction|].
  sep_apply_l_atomic (borrow_selected_head__head_borrow sg before list_2 first tail PreH2).
  Intros desc.
  Exists first tail desc.
  split_pure_spatial; [cancel|split_pures; dump_pre_spatial; auto].
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_3 : LinklistResume_which_implies_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct waiting as [| first tail]; [contradiction|].
  sep_apply_l_atomic (borrow_selected_head__head_borrow sg before list_2 first tail PreH2).
  Intros desc.
  Exists first tail desc.
  split_pure_spatial; [cancel|split_pures; dump_pre_spatial; auto].
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_4 : LinklistResume_which_implies_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct waiting as [| first tail]; [contradiction|].
  sep_apply_l_atomic (borrow_selected_head__head_borrow sg before list_2 first tail PreH2).
  Intros desc.
  Exists first tail desc.
  split_pure_spatial; [cancel|split_pures; dump_pre_spatial; auto].
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial : LinklistResume_which_implies_wit_8_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_8 : LinklistResume_which_implies_wit_8.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial : LinklistResume_which_implies_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_9 : LinklistResume_which_implies_wit_9.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial : LinklistResume_which_implies_wit_10_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_10 : LinklistResume_which_implies_wit_10.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_11 : LinklistResume_which_implies_wit_11.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply borrow_registered_task_id__registered_id; eassumption.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_12 : LinklistResume_which_implies_wit_12.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply borrow_registered_task_id__registered_id; eassumption.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_13 : LinklistResume_which_implies_wit_13.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply borrow_registered_task_id__registered_id; eassumption.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial : LinklistResume_which_implies_wit_17_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_17 : LinklistResume_which_implies_wit_17.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial : LinklistResume_which_implies_wit_18_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_18 : LinklistResume_which_implies_wit_18.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial : LinklistResume_which_implies_wit_19_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResume_which_implies_wit_19 : LinklistResume_which_implies_wit_19.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResume_general_ic_entail_semaphore_head_ic : LinklistResume_general_ic_entail_semaphore_head_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : semaphore_pending_nodes _ _ _ |- _ =>
    destruct H as [s [Hmem [Haddr Hwaiting]]]
  end.
  apply same_pending_values__head_specs in Hwaiting.
  subst sem list_2.
  prop_apply_p (sem_head_owner__head_specs sg before s Hmem).
  Intros_p Howner.
  prop_apply_p (sem_heads_nodup__head_specs sg before).
  Intros_p Hkeys.
  prop_apply_p (os_world_extract__head_specs sg before).
  Intros_p Hworld.
  Exists sg before waiting.
  split_pure_spatial.
  - cancel (os_inv sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    elim_emp.
    Intros after.
    Exists after.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; eauto using generic_semaphore_effect__head_specs.
  - split_pures; dump_pre_spatial; try assumption.
    left. exists s. repeat split; auto.
Qed.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before waiting.
  split_pure_spatial.
  - cancel (os_inv sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    elim_emp. cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : get_task_with_idnode_success sg before id task |- _ =>
    prop_apply_p (task_id_lookup_unique__wakeup_spec sg before id task H)
  end.
  Intros_p Hunique.
  Exists sg before.
  split_pure_spatial.
  - cancel (os_inv sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    elim_emp.
    Split.
    + Intros actual actual_desc after.
      match goal with
      | H : get_task_with_idnode_success sg before id actual |- _ =>
        specialize (Hunique _ H); subst actual
      end.
      assert (actual_desc = desc) by congruence.
      subst actual_desc. contradiction.
    + Intros actual actual_desc after.
      match goal with
      | H : get_task_with_idnode_success sg before id actual |- _ =>
        specialize (Hunique _ H); subst actual
      end.
      assert (actual_desc = desc) by congruence.
      subst actual_desc.
      Exists after.
      split_pure_spatial; [cancel | split_pures; dump_pre_spatial; assumption].
  - dump_pre_spatial. assumption.
Qed.

