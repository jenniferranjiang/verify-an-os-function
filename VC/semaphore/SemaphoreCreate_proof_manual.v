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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, semaphore_inv, SemaphoreZero. Intros_p Hwf. Intros_p Hctx. Intros_p Hz.
  unfold store_dll. Intros h pt.
  sepcon_right_assoc.
  sep_apply_l_atomic (dllseg_fresh_value__open_id (pure_suspend_sched_link (task_desc_map (os_tasks st_lock))) sem (os_semaphores st_lock) h (semaphore_list_head (os_semaphore_stable sg)) (semaphore_list_head (os_semaphore_stable sg)) pt).
  Intros_p Hfresh. dump_pre_spatial. exact Hfresh.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_2 : _SemaphoreCreate_entail_wit_3_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, semaphore_inv. Intros_p Hwf. Intros_p Hctx.
  dump_pre_spatial. exact Hctx.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_3 : _SemaphoreCreate_entail_wit_3_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv. Intros_p Hwf. dump_pre_spatial. exact Hwf.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial : _SemaphoreCreate_entail_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, semaphore_inv. Intros_p Hwf. Intros_p Hctx.
  sepcon_right_assoc.
  sep_apply_l_atomic (CRTOS_Verify.lib.semaphore.SemaphoreInv.semaphore_zero_insert_ready sem). Intros_p Hz.
  destruct Hctx as [Hm [_ [_ [_ [_ Hl]]]]]. rewrite Hm, Hl.
  repeat progress cancel.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_3 : _SemaphoreCreate_entail_wit_3.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_3_split_goal_1.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_3_split_goal_2.
  - Goal_apply proof_of__SemaphoreCreate_entail_wit_3_split_goal_3.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1 : _SemaphoreCreate_entail_wit_4_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply (proj1 (CRTOS_Verify.VC.semaphore.SemaphoreSpecBridge.idmanager_first_free_id_none_iff_full _ _)).
  assumption.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial : _SemaphoreCreate_entail_wit_4_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (CRTOS_Verify.lib.semaphore.SemaphoreInv.semaphore_insert_failure_raw sem ltac:(assumption) ltac:(assumption) ltac:(assumption) ltac:(assumption)).
  unfold os_inv, semaphore_inv.
  assert (Hcontext := PreH17).
  unfold semaphore_context in Hcontext.
  destruct Hcontext as [Hmanager [_ [_ [_ [_ Hlist]]]]].
  rewrite Hmanager, Hlist.
  split_pure_spatial; [repeat progress cancel | split_pures; dump_pre_spatial; assumption].
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_4_1 : _SemaphoreCreate_entail_wit_4_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial.
  Goal_apply proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1 : _SemaphoreCreate_entail_wit_4_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold idmanager_min_free_id in *.
  exfalso; lia.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2 : _SemaphoreCreate_entail_wit_4_2_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold idmanager_min_free_id in *.
  exfalso; lia.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial : _SemaphoreCreate_entail_wit_4_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold idmanager_min_free_id in *.
  exfalso; lia.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_4_2 : _SemaphoreCreate_entail_wit_4_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial.
  Goal_apply proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1.
  Goal_apply proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_5_1 : _SemaphoreCreate_entail_wit_5_1.
Proof.
  LLM_pre_process ltac:(unfold KERROR in *; lia || int_auto).
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_5_2 : _SemaphoreCreate_entail_wit_5_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hrange : retval < 128).
  { unfold idmanager_min_free_id in PreH2.
    unfold semaphore_context in PreH14. destruct PreH14 as [_ [Hmax _]].
    rewrite Hmax in PreH2. tauto. }
  sep_apply_l_atomic (pend_zero_ready__list_prepare sem).
  split_pure_spatial; [sepcon_right_assoc; cancel | split_pures; dump_pre_spatial; auto; lia].
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial : _SemaphoreCreate_entail_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (new_object_payload__list_prepare
    (pure_suspend_sched_link (task_desc_map (os_tasks st_lock))) sem id val PreH4 PreH5 PreH1).
  sepcon_right_assoc; cancel.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_6 : _SemaphoreCreate_entail_wit_6.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_7_split_goal_1 : _SemaphoreCreate_entail_wit_7_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto);
  dump_pre_spatial; exact I.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial : _SemaphoreCreate_entail_wit_7_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (published_world_wf__publish sg st_lock sem id val PreH15) as Hworld.
  pose proof PreH16 as Hcontext.
  destruct Hcontext as [Hmanager [Hmax [Hoffset [Hmap [Htable Hhead]]]]].
  unfold dll_insert_after_dispatch.
  destruct (Z.eq_dec &("k_sem_list") &("k_sem_list")); [|contradiction].
  sep_apply_l_atomic (task_inv_replace__publish sg st_lock
    (semaphore_publish sem id val (os_semaphores st_lock))).
  sep_apply_l_atomic (dataqueue_inv_publish__publish sem id val
    (os_semaphores st_lock) (os_dataqueues st_lock)).
  unfold os_inv, semaphore_inv.
  cbn [replace_semaphores os_tasks os_tick os_delays os_assign zombie_queue os_recycle os_idle os_mutexes os_dataqueues os_events os_isr os_exstatus os_semaphores].
  rewrite (published_manager__publish
    (semaphore_manager_stable (os_semaphore_stable sg))
    (os_semaphores st_lock) sem id val Hoffset).
  rewrite Hmanager, Hhead.
  cbn [semaphore_publish semaphore_link_node semaphore_created semaphore_addr map].
  split_pure_spatial.
  - change (tick_inv sg (replace_semaphores (semaphore_publish sem id val (os_semaphores st_lock)) st_lock)) with (tick_inv sg st_lock).
    change (delay_inv sg (replace_semaphores (semaphore_publish sem id val (os_semaphores st_lock)) st_lock)) with (delay_inv sg st_lock).
    change (assign_inv sg (replace_semaphores (semaphore_publish sem id val (os_semaphores st_lock)) st_lock)) with (assign_inv sg st_lock).
    change (exstatus_inv sg (replace_semaphores (semaphore_publish sem id val (os_semaphores st_lock)) st_lock)) with (exstatus_inv sg st_lock).
    change (semaphore_link_node (semaphore_created sem id val)) with
      (Build_DL_Node (semaphore_created sem id val) (&(sem # "Semaphore" ->ₛ "link"))).
    cancel (task_inv sg (replace_semaphores
      (semaphore_publish sem id val (os_semaphores st_lock)) st_lock)).
    cancel (store_dll (store_semaphore (pure_suspend_sched_link (task_desc_map (os_tasks st_lock))))
      (&("k_sem_list"))
      (Build_DL_Node (semaphore_created sem id val) (&(sem # "Semaphore" ->ₛ "link"))
       :: map semaphore_link_node (os_semaphores st_lock))).
    cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__SemaphoreCreate_entail_wit_7 : _SemaphoreCreate_entail_wit_7.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial.
  all: Goal_apply proof_of__SemaphoreCreate_entail_wit_7_split_goal_1.
Qed.

Lemma proof_of__SemaphoreCreate_return_wit_1 : _SemaphoreCreate_return_wit_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Right.
  Exists (replace_semaphores (semaphore_publish sem id val (os_semaphores st_lock)) st_lock).
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption.
    unfold abs_semaphore_create in PreH9 at 1.
    prog_nf in PreH9.
    safe_choice_r PreH9.
    eapply atomic_normal_return__returns; [exact PreH7 | exact PreH8 | | exact PreH9].
    cbn. right. exists sem.
    exact (conj PreH3 (conj PreH4 (conj PreH13 (conj PreH12 eq_refl)))).
Qed.

Lemma proof_of__SemaphoreCreate_return_wit_2 : _SemaphoreCreate_return_wit_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_lock.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity.
    unfold abs_semaphore_create in PreH9 at 1.
    prog_nf in PreH9.
    safe_choice_r PreH9.
    eapply atomic_normal_return__returns; [exact PreH7 | exact PreH8 | | exact PreH9].
    cbn. left. exact (conj eq_refl (conj PreH11 eq_refl)).
Qed.

Lemma proof_of__SemaphoreCreate_return_wit_3 : _SemaphoreCreate_return_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (malloc_addr_positive _ _ PreH3).
  exfalso; lia.
Qed.

Lemma proof_of__SemaphoreCreate_return_wit_4 : _SemaphoreCreate_return_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity.
    unfold abs_semaphore_create in PreH6 at 1.
    prog_nf in PreH6.
    safe_choice_l PreH6.
    exact PreH6.
Qed.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1 : _SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_6_pure : _SemaphoreCreate_partial_solve_wit_6_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1.
Qed.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1 : _SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. unfold dll_insert_anchor. right. reflexivity.
Qed.

Lemma proof_of__SemaphoreCreate_partial_solve_wit_8_pure : _SemaphoreCreate_partial_solve_wit_8_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1.
Qed.

