From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import LinklistResumeAll_goal.
From CRTOS_Verify.VC.mutex Require Import LinklistResumeAll_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.LinklistResumeAll_lib.
Local Open Scope sac.

Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold NULL_PTR; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc : LinklistResumeAll_entail_wit_1_published_waiters_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1 : LinklistResumeAll_entail_wit_2_null_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold NULL_PTR; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc : LinklistResumeAll_entail_wit_2_null_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold NULL_PTR; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc : LinklistResumeAll_entail_wit_3_mutex_waiters_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc : LinklistResumeAll_entail_wit_4_published_waiters_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (entry_queue__batch_entry sg before queue X current PreH9 PreH1 PreH2).
  Intros_p Hwait. destruct Hwait as [waiting Hw].
  prop_apply_p (complete_batch_effect__batch_entry sg queue current waiting Hw).
  Intros_p Hprogress. Exists current waiting queue.
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) 0).
    sep_apply_l_atomic (store_ptr_undef_store_ptr (&("task")) 0).
    cancel.
  - split_pures; dump_pre_spatial; auto; try assumption.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc : LinklistResumeAll_entail_wit_5_mutex_waiters_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (entry_queue__batch_entry sg before (ResumeMutex p) X current PreH9 PreH1 PreH2).
  Intros_p Hwait. destruct Hwait as [waiting Hw].
  prop_apply_p (complete_batch_effect__batch_entry sg (ResumeMutex p) current waiting Hw).
  Intros_p Hprogress. Exists current waiting (ResumeMutex p).
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) 0).
    sep_apply_l_atomic (store_ptr_undef_store_ptr (&("task")) 0).
    cancel.
  - split_pures; dump_pre_spatial; auto; try assumption.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_6_live : LinklistResumeAll_entail_wit_6_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists held waiting.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_7_live : LinklistResumeAll_entail_wit_7_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists held waiting.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_8_live : LinklistResumeAll_entail_wit_8_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst remaining list_2.
  destruct (wakeup_refines_selected_queue__wakeup_step
    sg selected held current desc target rest after
    PreH20 PreH21 PreH19 PreH28 PreH3 PreH16 PreH2) as [Hpending Hprogress].
  Exists after rest.
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) next).
    sep_apply_l_atomic (store_ptr_undef_store_ptr (&("task")) target).
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity; exact I.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_9_live : LinklistResumeAll_entail_wit_9_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst remaining list_2.
  destruct (wakeup_refines_selected_queue__wakeup_step
    sg selected held current desc target rest after
    PreH20 PreH21 PreH19 PreH28 PreH3 PreH16 PreH2) as [Hpending Hprogress].
  Exists after rest.
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) next).
    sep_apply_l_atomic (store_ptr_undef_store_ptr (&("task")) target).
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity; exact I.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_10_live : LinklistResumeAll_entail_wit_10_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists current.
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) next).
    cancel.
  - split_pures.
    + dump_pre_spatial.
      eapply resume_empty_exec__batch_exit; [exact PreH9|exact PreH10| |exact PreH13].
      eapply resume_empty_effect__batch_exit; [exact PreH3|exact PreH12|].
      replace (resume_all_queue_head selected) with next at 2 by congruence.
      exact PreH6.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_11_live : LinklistResumeAll_entail_wit_11_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists current.
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) next).
    cancel.
  - split_pures.
    + dump_pre_spatial.
      eapply resume_empty_exec__batch_exit; [exact PreH9|exact PreH10| |exact PreH13].
      eapply resume_empty_effect__batch_exit; [exact PreH3|exact PreH12|].
      replace (resume_all_queue_head selected) with next at 2 by congruence.
      exact PreH6.
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_1_live : LinklistResumeAll_return_wit_1_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity; exact PreH2.
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_2_live : LinklistResumeAll_return_wit_2_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity; exact PreH2.
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1 : LinklistResumeAll_return_wit_3_null_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (unfold INVALID; reflexivity).
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc : LinklistResumeAll_return_wit_3_null_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure : LinklistResumeAll_partial_solve_wit_15_live_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure : LinklistResumeAll_partial_solve_wit_16_live_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_1 : LinklistResumeAll_which_implies_wit_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (borrow_selected_next__next_read sg current selected remaining PreH3).
  Intros next.
  Exists next.
  split_pure_spatial.
  - try rewrite PreH2. cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_2 : LinklistResumeAll_which_implies_wit_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (borrow_selected_next__next_read sg current selected remaining PreH3).
  Intros next.
  Exists next.
  split_pure_spatial.
  - try rewrite PreH2. cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial : LinklistResumeAll_which_implies_wit_5_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst list_2.
  unfold mutex_resume_next_restore.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_5 : LinklistResumeAll_which_implies_wit_5.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial : LinklistResumeAll_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst list_2.
  unfold mutex_resume_next_restore.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_6 : LinklistResumeAll_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_7 : LinklistResumeAll_which_implies_wit_7.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH3 as [[He Hn] | [target [rest [desc [Hrest [Hnext [Hneq [Halign [Hlookup Hstat]]]]]]]]].
  - exfalso. congruence.
  - Exists target rest desc.
    split_pure_spatial; [cancel|split_pures; dump_pre_spatial; assumption].
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_8 : LinklistResumeAll_which_implies_wit_8.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH3 as [[He Hn] | [target [rest [desc [Hrest [Hnext [Hneq [Halign [Hlookup Hstat]]]]]]]]].
  - exfalso. congruence.
  - Exists target rest desc.
    split_pure_spatial; [cancel|split_pures; dump_pre_spatial; assumption].
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial : LinklistResumeAll_which_implies_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply borrow_exstatus_for_error__exstatus; eassumption.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_9 : LinklistResumeAll_which_implies_wit_9.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial : LinklistResumeAll_which_implies_wit_10_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply borrow_exstatus_for_error__exstatus; eassumption.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_10 : LinklistResumeAll_which_implies_wit_10.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial : LinklistResumeAll_which_implies_wit_11_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_resume_exstatus_restore.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_11 : LinklistResumeAll_which_implies_wit_11.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial : LinklistResumeAll_which_implies_wit_12_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_resume_exstatus_restore.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_12 : LinklistResumeAll_which_implies_wit_12.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_13 : LinklistResumeAll_which_implies_wit_13.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hlookup : task_desc_map (os_tasks (mutex_delete_set_exstatus target desc current)) target =
      Some (set_task_desc_exstatus desc (-KERROR))).
  { unfold mutex_delete_set_exstatus, replace_task_desc_map; simpl; unfold update_task_desc_map.
    destruct (Z.eq_dec target target); congruence. }
  sep_apply_l_atomic (borrow_registered_task_id__registered_id sg
    (mutex_delete_set_exstatus target desc current) target
    (set_task_desc_exstatus desc (-KERROR)) Hlookup).
  Intros id.
  Exists id. split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; exact PreH2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_14 : LinklistResumeAll_which_implies_wit_14.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hlookup : task_desc_map (os_tasks (mutex_delete_set_exstatus target desc current)) target =
      Some (set_task_desc_exstatus desc (-KERROR))).
  { unfold mutex_delete_set_exstatus, replace_task_desc_map; simpl; unfold update_task_desc_map.
    destruct (Z.eq_dec target target); congruence. }
  sep_apply_l_atomic (borrow_registered_task_id__registered_id sg
    (mutex_delete_set_exstatus target desc current) target
    (set_task_desc_exstatus desc (-KERROR)) Hlookup).
  Intros id.
  Exists id. split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; exact PreH2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial : LinklistResumeAll_which_implies_wit_17_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_resume_id_restore. apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_17 : LinklistResumeAll_which_implies_wit_17.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial : LinklistResumeAll_which_implies_wit_18_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_resume_id_restore. apply derivable1_wand_elim2.
Qed.

Lemma proof_of_LinklistResumeAll_which_implies_wit_18 : LinklistResumeAll_which_implies_wit_18.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before (ResumeMutex p) X.
  split_pure_spatial.
  - cancel (OutsideCritical sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    elim_emp. cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : get_task_with_idnode_success sg before id task |- _ =>
    prop_apply_p (task_id_lookup_unique__specs_and_constants sg before id task H)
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

