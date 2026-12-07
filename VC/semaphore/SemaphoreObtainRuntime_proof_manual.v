From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreObtainRuntime_goal.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreObtainRuntime_proof_auto.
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
Local Open Scope sac.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_1 : _SemaphoreObtain_entail_wit_1_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KTICK_HALF_RANGE; lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_2 : _SemaphoreObtain_entail_wit_1_1_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KWAIT_FOREVER; lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_3 : _SemaphoreObtain_entail_wit_1_1_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_4 : _SemaphoreObtain_entail_wit_1_1_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KWAIT_FOREVER; lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1 : _SemaphoreObtain_entail_wit_1_1.
Proof.
  aggressive_pre_process.
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_1
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_2
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_3
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_4
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_1 : _SemaphoreObtain_entail_wit_1_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KTICK_HALF_RANGE; lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_2 : _SemaphoreObtain_entail_wit_1_2_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KWAIT_FOREVER; lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_3 : _SemaphoreObtain_entail_wit_1_2_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_4 : _SemaphoreObtain_entail_wit_1_2_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KWAIT_FOREVER; lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2 : _SemaphoreObtain_entail_wit_1_2.
Proof.
  aggressive_pre_process.
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_1
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_2
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_3
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_4
      sg before X id msec PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_1 : _SemaphoreObtain_entail_wit_1_3_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  change (msec <= 2147483647) in PreH8.
  assert (Hq : 0 <= msec * 100 / 1000 <= 214748365).
  { split; [apply Z.div_pos; lia | apply Z.div_le_upper_bound; lia]. }
  assert (Ht : 0 <= tick_from_time_ms msec <= 214748366).
  { unfold tick_from_time_ms.
    destruct (Z.eq_dec (msec * 100 / 1000) 0); [lia|].
    destruct (andb (Z.leb 5 (msec * 100 mod 1000))
                   (Z.leb (msec * 100 mod 1000) 9)); lia. }
  rewrite signed_last_nbits_eq by
    (try (change (-2147483648 <= retval < 2147483648)); lia).
  change (retval < 2147483647). lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_2 : _SemaphoreObtain_entail_wit_1_3_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  change (msec <= 2147483647) in PreH8.
  assert (Hq : 0 <= msec * 100 / 1000 <= 214748365).
  { split; [apply Z.div_pos; lia | apply Z.div_le_upper_bound; lia]. }
  assert (Ht : 0 <= tick_from_time_ms msec <= 214748366).
  { unfold tick_from_time_ms.
    destruct (Z.eq_dec (msec * 100 / 1000) 0); [lia|].
    destruct (andb (Z.leb 5 (msec * 100 mod 1000))
                   (Z.leb (msec * 100 mod 1000) 9)); lia. }
  rewrite signed_last_nbits_eq by
    (try (change (-2147483648 <= retval < 2147483648)); lia).
  unfold KWAIT_FOREVER. lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_3 : _SemaphoreObtain_entail_wit_1_3_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  change (msec <= 2147483647) in PreH8.
  assert (Hq : 0 <= msec * 100 / 1000 <= 214748365).
  { split; [apply Z.div_pos; lia | apply Z.div_le_upper_bound; lia]. }
  assert (Ht : 0 <= tick_from_time_ms msec <= 214748366).
  { unfold tick_from_time_ms.
    destruct (Z.eq_dec (msec * 100 / 1000) 0); [lia|].
    destruct (andb (Z.leb 5 (msec * 100 mod 1000))
                   (Z.leb (msec * 100 mod 1000) 9)); lia. }
  rewrite signed_last_nbits_eq by
    (try (change (-2147483648 <= retval < 2147483648)); lia).
  rewrite PreH1. unfold semaphore_wait_ticks.
  destruct (Z.eq_dec msec 0); [contradiction|].
  destruct (Z.eq_dec msec KWAIT_FOREVER); [unfold KWAIT_FOREVER in *; contradiction|reflexivity].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_4 : _SemaphoreObtain_entail_wit_1_3_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KWAIT_FOREVER; lia.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3 : _SemaphoreObtain_entail_wit_1_3.
Proof.
  aggressive_pre_process.
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_1
      sg before X id msec retval PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_2
      sg before X id msec retval PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_3
      sg before X id msec retval PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_4
      sg before X id msec retval PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_1 : _SemaphoreObtain_entail_wit_3_1_split_goal_1.
Proof.
LLM_pre_process ltac:(lia || int_auto).

Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_2 : _SemaphoreObtain_entail_wit_3_1_split_goal_2.
Proof.
LLM_pre_process ltac:(lia || int_auto).
exfalso. exact (addr_of_LE_var_not_zero "k_sem_id_manager" PreH2).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_spatial : _SemaphoreObtain_entail_wit_3_1_split_goal_spatial.
Proof.
LLM_pre_process ltac:(lia || int_auto).
sepcon_assoc_change. cancel (InsideCritical sg held). apply derivable1_wand_elim2.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1 : _SemaphoreObtain_entail_wit_3_1.
Proof.
aggressive_pre_process.
Goal_apply proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_spatial.
Goal_apply proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_2.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_1 : _SemaphoreObtain_entail_wit_3_2_split_goal_1.
Proof.
LLM_pre_process ltac:(lia || int_auto).

Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_2 : _SemaphoreObtain_entail_wit_3_2_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  assert (Hvalid : ~ (semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER))).
  { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
  unfold abs_semaphore_obtain in PreH16 at 1.
  unfold if_else in PreH16.
  prog_nf in PreH16.
  apply safeExec_choice_r in PreH16.
  apply safeExec_testst_bind in PreH16; [|intros; exact Hvalid].
  destruct PreH16 as [states [Hstates Hsafe]].
  unfold safe in Hsafe.
  apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
  apply (proj1 (wp_assertS _ _ states)) in Hsafe.
  destruct Hsafe as [_ Hsafe].
  apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
  assert (Hmissing : (semaphore_lookup id).(MonadErr.nrm) held None held).
  { cbn [semaphore_lookup get MonadErr.nrm]. split; [|reflexivity].
    intros item Hin Hid.
    unfold idmanager_query, semaphore_manager in PreH4.
    cbn in PreH4. apply id_in_ids_false_iff in PreH4.
    apply PreH4. rewrite <- Hid. apply in_map. exact Hin. }
  pose proof (task_atomic_cmd_intro
    (abs_semaphore_obtain_locked id (semaphore_wait_ticks msec))
    states held ObtainMissing held
    ((proj2 (Hstates held)) PreH14) PreH15
    (semaphore_obtain_missing id (semaphore_wait_ticks msec) held Hmissing)) as Hnormal.
  pose proof (wp_spec _ _ _ _ Hnormal _ Hsafe) as Hstep.
  exists (Crtos_RTrans held). split; [unfold LastSeen; reflexivity|exact Hstep].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_spatial : _SemaphoreObtain_entail_wit_3_2_split_goal_spatial.
Proof.
LLM_pre_process ltac:(lia || int_auto).
sepcon_assoc_change. cancel (InsideCritical sg held). apply derivable1_wand_elim2.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2 : _SemaphoreObtain_entail_wit_3_2.
Proof.
aggressive_pre_process.
Goal_apply proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_spatial.
Goal_apply proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_2.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_4_1 : _SemaphoreObtain_entail_wit_4_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: exfalso; apply PreH1; exact PreH3.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_4_2 : _SemaphoreObtain_entail_wit_4_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: exfalso; apply PreH1; exact PreH3.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_4_3 : _SemaphoreObtain_entail_wit_4_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hfind : forall sm st manager ret key,
    0 < sm.(hoffset) ->
    store_idmanager_found sm (semaphore_manager st) manager ret key |--
    “ exists original, In original st /\ semaphore_id original = key /\
      ret = &(((semaphore_addr original)) # "Semaphore" ->ₛ "id") ”).
  { intros sm st manager ret key Hpos.
    unfold store_idmanager_found. Intros bytes prefix suffix bucket.
    dump_pre_spatial.
    destruct H as [Hrange [Hmap [Hb [Hbucket Hsplit]]]].
    assert (Hbin : In bucket (idbuckets (semaphore_manager st))).
    { rewrite Hbucket. apply Znth_In_Zlength.
      destruct Hb as [_ [Hlen _]]. rewrite Hlen.
      apply Z.mod_pos_bound; assumption. }
    assert (Hnode : In (Build_IdNodeAbs key ret) bucket).
    { rewrite Hsplit. apply in_or_app. right. left. reflexivity. }
    cbn [semaphore_manager idbuckets] in Hbin.
    apply in_map_iff in Hbin. destruct Hbin as [i [Heq Hi]].
    rewrite <- Heq in Hnode. apply in_map_iff in Hnode.
    destruct Hnode as [original [Hnode Hmem]].
    apply filter_In in Hmem. destruct Hmem as [Hmem _].
    exists original. split; [assumption|].
    split.
    - exact (f_equal idnode_id Hnode).
    - symmetry. exact (f_equal idnode_addr Hnode). }

  assert (Hbounds : forall wait st x px y py original,
    In original st ->
    dllseg (store_semaphore wait) x px y py (map semaphore_link_node st) |--
    “ semaphore_addr original <> 0 /\ 0 <= semaphore_value original <= 65535 ”).
  { intros wait st. induction st as [|a st IH]; intros x px y py original Hin.
    - contradiction.
    - cbn [map]. unfold dllseg at 1. fold (@dllseg SemaphoreAbs).
      cbn [semaphore_link_node getPtr getData]. Intros z.
      destruct Hin as [Heq|Hin].
      + subst original. unfold store_semaphore. Intros.
        prop_apply_p (store_ushort_range (&(((semaphore_addr a)) # "Semaphore" ->ₛ "value")) (semaphore_value a)).
        Intros. dump_pre_spatial. tauto.
      + prop_apply_p (IH z x y py original Hin). Intros. dump_pre_spatial. assumption. }
  assert (Hobounds : forall sg0 st original, In original (os_semaphores st) ->
    os_inv sg0 st |-- “ semaphore_addr original <> 0 /\ 0 <= semaphore_value original <= 65535 ”).
  { intros sg0 st original Hin. unfold os_inv, semaphore_inv. Intros.
    unfold store_dll. Intros h pt.
    prop_apply_p (Hbounds (pure_suspend_sched_link (task_desc_map (os_tasks st)))
      (os_semaphores st) h (semaphore_list_head (os_semaphore_stable sg0))
      (semaphore_list_head (os_semaphore_stable sg0)) pt original Hin).
    Intros. dump_pre_spatial. assumption. }
  assert (Hctx : forall sg0 st, InsideCritical sg0 st |--
    “ 0 < hoffset (semaphore_manager_stable (os_semaphore_stable sg0)) ”).
  { intros sg0 st. unfold InsideCritical. Intros. dump_pre_spatial.
    unfold os_global_context, semaphore_context in *. intuition lia. }
  prop_apply_p (Hctx sg held). Intros_p Hpos.
  prop_apply_p (Hfind (semaphore_manager_stable (os_semaphore_stable sg))
    (os_semaphores held) &("k_sem_id_manager") retval id Hpos).
  Intros.
  match goal with Hx : exists _, _ |- _ => destruct Hx as [original [Hin [Hid Haddr]]] end.
  sep_apply_l_atomic (store_idmanager_found_store_idmanager
    (semaphore_manager_stable (os_semaphore_stable sg))
    (semaphore_manager (os_semaphores held)) &("k_sem_id_manager") retval id).
  sep_apply_l_atomic (derivable1_wand_elim2
    (store_idmanager (semaphore_manager_stable (os_semaphore_stable sg))
      (semaphore_manager (os_semaphores held)) &("k_sem_id_manager"))
    (os_inv sg held)).
  prop_apply_p (Hobounds sg held original Hin). Intros.
  Exists original. split_pure_spatial; [cancel | split_pures; dump_pre_spatial; tauto].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_1 : _SemaphoreObtain_entail_wit_5_split_goal_1.
Proof.
LLM_pre_process ltac:(lia || int_auto).

Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_2 : _SemaphoreObtain_entail_wit_5_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite PreH3. dump_pre_spatial.
  assert (Hvalid : ~ (semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER))).
  { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
  unfold abs_semaphore_obtain in PreH23 at 1.
  unfold if_else in PreH23.
  prog_nf in PreH23.
  apply safeExec_choice_r in PreH23.
  apply safeExec_testst_bind in PreH23; [|intros; exact Hvalid].
  destruct PreH23 as [states [Hstates Hsafe]].
  unfold safe in Hsafe.
  apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
  apply (proj1 (wp_assertS _ _ states)) in Hsafe.
  destruct Hsafe as [_ Hsafe].
  apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
  assert (Hlookup : (semaphore_lookup id).(MonadErr.nrm) held (Some original) held).
  { cbn [semaphore_lookup get MonadErr.nrm]. repeat split; assumption || reflexivity. }
  pose proof (semaphore_obtain_acquired id (semaphore_wait_ticks msec)
    held original Hlookup PreH2) as Hlocked.
  pose proof (task_atomic_cmd_intro
    (abs_semaphore_obtain_locked id (semaphore_wait_ticks msec))
    states held ObtainAcquired _
    ((proj2 (Hstates held)) PreH21) PreH22 Hlocked) as Hnormal.
  pose proof (wp_spec _ _ _ _ Hnormal _ Hsafe) as Hstep.
  eexists. split; [unfold LastSeen; reflexivity|exact Hstep].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_spatial : _SemaphoreObtain_entail_wit_5_split_goal_spatial.
Proof.
LLM_pre_process ltac:(lia || int_auto).
sepcon_assoc_change. cancel (InsideCritical sg held). apply derivable1_wand_elim2.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_5 : _SemaphoreObtain_entail_wit_5.
Proof.
aggressive_pre_process.
Goal_apply proof_of__SemaphoreObtain_entail_wit_5_split_goal_spatial.
Goal_apply proof_of__SemaphoreObtain_entail_wit_5_split_goal_2.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_6_split_goal_1 : _SemaphoreObtain_entail_wit_6_split_goal_1.
Proof.
LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_6_split_goal_2 : _SemaphoreObtain_entail_wit_6_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hvalid : ~ (semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER))).
  { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
  unfold abs_semaphore_obtain in PreH24 at 1.
  unfold if_else in PreH24.
  prog_nf in PreH24.
  apply safeExec_choice_r in PreH24.
  apply safeExec_testst_bind in PreH24; [|intros; exact Hvalid].
  destruct PreH24 as [states [Hstates Hsafe]].
  unfold safe in Hsafe.
  apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
  apply (proj1 (wp_assertS _ _ states)) in Hsafe.
  destruct Hsafe as [_ Hsafe].
  apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
  assert (Hlookup : (semaphore_lookup id).(MonadErr.nrm) held (Some original) held).
  { cbn [semaphore_lookup get MonadErr.nrm]. repeat split; assumption || reflexivity. }
  assert (Hlocked : (abs_semaphore_obtain_locked id (semaphore_wait_ticks msec)).(MonadErr.nrm)
    held ObtainTimeout held).
  { assert (Hticks : semaphore_wait_ticks msec = 0) by lia.
    rewrite Hticks. exact (semaphore_obtain_timeout id held original Hlookup PreH3). }
  pose proof (task_atomic_cmd_intro
    (abs_semaphore_obtain_locked id (semaphore_wait_ticks msec))
    states held ObtainTimeout held
    ((proj2 (Hstates held)) PreH22) PreH23 Hlocked) as Hnormal.
  pose proof (wp_spec _ _ _ _ Hnormal _ Hsafe) as Hstep.
  eexists. split; [unfold LastSeen; reflexivity|exact Hstep].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_6 : _SemaphoreObtain_entail_wit_6.
Proof.
aggressive_pre_process.
Goal_apply proof_of__SemaphoreObtain_entail_wit_6_split_goal_2.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_7 : _SemaphoreObtain_entail_wit_7.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hvalid : ~ (semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER))).
  { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
  assert (Hentry : os_inv sg held |--
    “ forall sem0, In sem0 (os_semaphores held) ->
        semaphore_id sem0 = id -> semaphore_value sem0 = 0 ->
        semaphore_wait_ticks msec <> 0 ->
        ktask_not_os_service (assignRunningTask (os_assign held)) held ”).
  { pose proof PreH25 as Hsafe.
    unfold abs_semaphore_obtain in Hsafe at 1.
    unfold if_else in Hsafe.
    prog_nf in Hsafe.
    apply safeExec_choice_r in Hsafe.
    apply safeExec_testst_bind in Hsafe; [|intros; exact Hvalid].
    destruct Hsafe as [states [Hseen Hsafe]].
    unfold safe in Hsafe.
    apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
    apply (proj1 (wp_assertS _ _ states)) in Hsafe.
    exact (proj1 Hsafe held ((proj2 (Hseen held)) PreH23) PreH24). }
  prop_apply_p Hentry. Intros_p Hentry_here.
  assert (Hticks : semaphore_wait_ticks msec <> 0) by lia.
  pose proof (Hentry_here original PreH17 PreH18 PreH4 Hticks) as Hnot_service.
  pose proof PreH24 as Hrunning.
  destruct Hrunning as [Hnonnull [running_desc [Hlookup Hstatus]]].
  Exists running_desc.
  split_pure_spatial; [cancel | split_pures; dump_pre_spatial; auto].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_8 : _SemaphoreObtain_entail_wit_8.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d 0) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d 0); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d 0) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (semaphore_clear_status p d st)).
  { intros st p d   Hlookup Hwf.
    unfold semaphore_clear_status, replace_task_desc_map, KOK; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d  a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d 0) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d 0) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall sg0 st p d,
    st.(os_tasks).(task_desc_map) p = Some d -> os_world_wf sg0 st ->
    os_world_wf sg0 (semaphore_clear_status p d st)).
  { intros sg0 st p d Hlookup Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (semaphore_clear_status p d st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      destruct (Z.eq_dec q p) as [->|Hne].
      - rewrite Hlookup in He. inversion He; subst e.
        exists (set_task_desc_exstatus d 0). constructor; simpl; try assumption.
        unfold semaphore_clear_status, replace_task_desc_map, KOK; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
      - exists e. constructor; try assumption.
        unfold semaphore_clear_status, replace_task_desc_map, KOK; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec q p); congruence. }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (semaphore_clear_status p d st)
        (os_idle_entry sg0)) (os_idle st)).
      rewrite Forall_forall. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (set_task_desc_exstatus d 0)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, dllseg P x px y py nodes |-- dllseg Q x px y py nodes).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [dllseg]. fold (@dllseg A P) (@dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change (dllseg Q z x y py rest |-- dllseg Q z x y py rest). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    store_dll P head nodes |-- store_dll Q head nodes).
  { intros A P Q HP head nodes. unfold store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : forall T p d  status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d 0) T) status l q).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d 0) T) tasks).
  { intros T p d  tasks Hl.
    assert (Hdet : forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d 0) T) q).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems).
  { intros P Q HP sst sems.
    assert (Hpay : forall l v, store_semaphore P l v |-- store_semaphore Q l v).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Semaphore" ->ₛ "pend_list"))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals).
  { intros P Q HP sst vals.
    assert (Hpay : forall l v, store_mutex P l v |-- store_mutex Q l v).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Mutex" ->ₛ "pend_list"))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v)) |-- store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals).
  { intros P Q HP sst vals.
    assert (Hpay : forall l v, store_event P l v |-- store_event Q l v).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Event" ->ₛ "pend_list"))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v)) |-- store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : forall T p d  head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d 0) T) head vals).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : forall sg0 st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg0 st |-- assign_inv sg0 (semaphore_clear_status p d st)).
  { intros sg0 st p d   Hl.
    unfold assign_inv, semaphore_clear_status, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : forall sg0 st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg0 st |-- delay_inv sg0 (semaphore_clear_status p d st)).
  { intros sg0 st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold semaphore_clear_status, replace_task_desc_map, KOK; cbn; cancel|]. split_pures; dump_pre_spatial.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d 0)
      (task_desc_map (os_tasks st))) (delay_inactive_map (os_delays st))
      (delay_active_nodes (os_delays st)) (os_tick st)).
    destruct Hw as [Hz Hi Ha Hsorted Hstatus Hwindow]. constructor; auto.
    - intros q e He. unfold update_task_desc_map in He.
      destruct (Z.eq_dec q p) as [->|Hne].
      + inversion He; subst e. exact (Hz p d Hl).
      + exact (Hz q e He).
    - intros a info Hinfo. destruct (Hi a info Hinfo) as [e [He Hd]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr info) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d 0); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d 0); simpl; tauto.
      + exists e; tauto.
  }
 set (Drest := fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + sizeof("StackRegisterContext") <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member (&(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) d.(tdSchedMember) **
    &(p # "TaskDescriptor" ->ₛ "stack_point") # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    &(p # "TaskDescriptor" ->ₛ "event_id_trigger") # UInt |-> d.(tdEventIdTrigger) **
    &(p # "TaskDescriptor" ->ₛ "event_mode") # UInt |-> d.(tdEventMode) **
    &(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> d.(tdDelay) **
    &(p # "TaskDescriptor" ->ₛ "Done") # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext)).
  assert (Hdescsplit : forall p d, store_published_task p d |--
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> d.(tdExstatus) ** Drest p d).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : forall p d,
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> 0 ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d 0)).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  pose (desc := running_desc).
  assert (Hlookup : task_desc_map (os_tasks held) (assignRunningTask (os_assign held)) = Some desc)
    by exact PreH17.
  set (p := assignRunningTask (os_assign held)) in *.
set (R :=
    “ os_world_wf sg held /\ task_world_wf held ” &&
    store_idmanager sg.(os_task_stable).(task_stable_ids)
      held.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
      (task_link_nodes held.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task held.(os_tasks).(task_desc_map) p **
    Drest p desc **
    store_owned_sched_nodes held.(os_tasks).(task_desc_map) held.(os_tasks).(sched_owned_tasks) **
    store_task_done sg.(os_task_stable).(task_done_ptr)
      sg.(os_task_stable).(task_done_abs) **
    tick_inv sg held **
    delay_inv sg held **
    assign_inv sg held **
    store_prio_lookup_table **
    store_zombie_queue held.(os_tasks).(task_desc_map)
      sg.(os_zombie_head) held.(zombie_queue) **
    sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
    IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
    isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
    exstatus_inv sg held **
    semaphore_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_semaphore_stable) held.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_mutex_stable) held.(os_mutexes) **
    event_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sg.(os_event_stable) held.(os_events) **
    dataqueue_inv held.(os_semaphores) held.(os_dataqueues)).
  assert (Hcut : os_inv sg held |--
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> desc.(tdExstatus) ** R).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p desc
      (task_desc_map (os_tasks held)) Hlookup).
    sep_apply_l_atomic (Hdescsplit p desc).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> 0 ** R
    |-- os_inv sg (semaphore_clear_status p desc held)).
  { unfold R. Intros.
    assert (How : os_world_wf sg (semaphore_clear_status p desc held)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (semaphore_clear_status p desc held)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p (set_task_desc_exstatus desc 0)
        (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc 0)).
      { unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence. }

      assert (Hmiss : store_map_missing_i store_published_task (task_desc_map (os_tasks held)) p |--
        store_map_missing_i store_published_task
          (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held))) p).
      { assert (Heq : forall q, q <> p -> task_desc_map (os_tasks held) q =
          update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held))
          (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held)))
          p Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew p desc ).
      sep_apply_l_atomic (store_map_merge store_published_task p (set_task_desc_exstatus desc 0)
        (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held)) p desc 
        (sched_owned_tasks (os_tasks held)) Hlookup).

      sep_apply_l_atomic (Hassign sg held p desc   Hlookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held)) p desc 
        (os_zombie_head sg) (zombie_queue held) Hlookup).

      assert (Hwait : forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held))) l q).
      { intros; apply Hpub; exact Hlookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores held)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes held)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events held)).

      sep_apply_l_atomic (Hdelay sg held p desc Hlookup).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- ?L |-- _ => change (L |--
store_idmanager sg.(os_task_stable).(task_stable_ids)
    held.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes held.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held))) **
  store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held)))
    held.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg held **
  delay_inv sg (semaphore_clear_status p desc held) **
  assign_inv sg (semaphore_clear_status p desc held) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held)))
    sg.(os_zombie_head) held.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
  exstatus_inv sg held **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held)))) sg.(os_semaphore_stable) held.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held)))) sg.(os_mutex_stable) held.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc 0) (task_desc_map (os_tasks held)))) sg.(os_event_stable) held.(os_events) **
  dataqueue_inv held.(os_semaphores) held.(os_dataqueues)) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  Exists desc.
  split_pure_spatial.
  - sep_apply_l_atomic Hcut.
    cancel (InsideCritical sg held).
    cancel (&(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> tdExstatus desc).
    apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_1 : _SemaphoreObtain_entail_wit_9_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold linklist_suspend_admissible.
  exists (set_task_desc_exstatus desc KOK). split.
  - cbn [semaphore_clear_status replace_task_desc_map os_tasks task_desc_map].
    unfold update_task_desc_map. destruct (Z.eq_dec task task); congruence.
  - intros _. split.
    + exact PreH19.
    + left. split; [exact PreH10|right; exact PreH18].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_2 : _SemaphoreObtain_entail_wit_9_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. unfold semaphore_pending_nodes.
  exists original. unfold semaphore_clear_status, replace_task_desc_map; simpl.
  repeat split; auto; congruence.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_spatial : _SemaphoreObtain_entail_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  cancel (InsideCritical sg held).
  sep_apply_l_atomic (derivable1_wand_elim1
    (store_int (&(task # "TaskDescriptor" ->ₛ "exstatus")) 0)
    (os_inv sg (semaphore_clear_status task desc held))).
  cancel.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_9 : _SemaphoreObtain_entail_wit_9.
Proof.
  aggressive_pre_process.
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_9_split_goal_spatial
      sg before X id msec held original desc wait_time task sem idnode
      PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10 PreH11
      PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19 PreH20 PreH21 PreH22).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_9_split_goal_1
      sg before X id msec held original desc wait_time task sem idnode
      PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10 PreH11
      PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19 PreH20 PreH21 PreH22).
  - Goal_apply (proof_of__SemaphoreObtain_entail_wit_9_split_goal_2
      sg before X id msec held original desc wait_time task sem idnode
      PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10 PreH11
      PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19 PreH20 PreH21 PreH22).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_10 : _SemaphoreObtain_entail_wit_10.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hcleared : task_desc_map (os_tasks (semaphore_clear_status task desc held))
      task = Some (set_task_desc_exstatus desc KOK)).
  { cbn [semaphore_clear_status replace_task_desc_map os_tasks task_desc_map].
    unfold update_task_desc_map. destruct (Z.eq_dec task task); congruence. }
  pose proof (linklist_suspend_prio_running_post sem task
    (semaphore_clear_status task desc held) after (set_task_desc_exstatus desc KOK)
    Hcleared PreH18 PreH2) as [sd [Hlookup [Hstat [Hdelay _]]]].
  destruct Hdelay as [Hnull|Hinactive].
  - Right. Exists after sd. split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; assumption.
  - Left. Exists after sd. split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_11_1 : _SemaphoreObtain_entail_wit_11_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (replace_descriptor_delay dp d); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d ->
    update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (ktask_set_delay_updated_state p ticks d dp st)).
  { intros st p d dp ticks Hlookup Hwf.
    unfold ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d dp a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (replace_descriptor_delay dp d) T) a).
  { intros T p d dp a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (replace_descriptor_delay dp d) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall global st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    d.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
    ~ In p st.(os_tasks).(sched_owned_tasks) ->
    os_world_wf global st ->
    os_world_wf global (ktask_set_delay_updated_state p ticks d dp st)).
  { intros global st p d dp ticks Hlookup Hstat Hnot Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (ktask_set_delay_updated_state p ticks d dp st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      assert (Hneq : q <> p).
      { intro E; subst q. rewrite Hlookup in He. inversion He; subst e.
        apply Hnot; apply Hown. rewrite Hstat; discriminate. }
      exists e. constructor;
        cbn [ktask_set_delay_updated_state replace_delay_active_nodes
          replace_delay_inactive_map replace_task_desc_map].
      - change (update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q = Some e).
        unfold update_task_desc_map. destruct (Z.eq_dec q p); [contradiction|exact He].
      - exact Hentry.
      - exact Hdelay.
      - exact Hown.
      - exact Hid.
    }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (ktask_set_delay_updated_state p ticks d dp st)
        (os_idle_entry global)) (os_idle st)).
      rewrite Forall_forall in *. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, dllseg P x px y py nodes |-- dllseg Q x px y py nodes).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [dllseg]. fold (@dllseg A P) (@dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change (dllseg Q z x y py rest |-- dllseg Q z x y py rest). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    store_dll P head nodes |-- store_dll Q head nodes).
  { intros A P Q HP head nodes. unfold store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : forall T p d dp status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (replace_descriptor_delay dp d) T) status l q).
  { intros T p d dp status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : forall T p d dp tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (replace_descriptor_delay dp d) T) tasks).
  { intros T p d dp tasks Hl.
    assert (Hdet : forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (replace_descriptor_delay dp d) T) q).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems).
  { intros P Q HP sst sems.
    assert (Hpay : forall l v, store_semaphore P l v |-- store_semaphore Q l v).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Semaphore" ->ₛ "pend_list"))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals).
  { intros P Q HP sst vals.
    assert (Hpay : forall l v, store_mutex P l v |-- store_mutex Q l v).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Mutex" ->ₛ "pend_list"))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v)) |-- store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals).
  { intros P Q HP sst vals.
    assert (Hpay : forall l v, store_event P l v |-- store_event Q l v).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Event" ->ₛ "pend_list"))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v)) |-- store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : forall T p d dp head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (replace_descriptor_delay dp d) T) head vals).
  { intros T p d dp head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : forall global st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv global st |-- assign_inv global (ktask_set_delay_updated_state p ticks d dp st)).
  { intros global st p d dp ticks Hl.
    unfold assign_inv, ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }
  assert (Hnotowned : ~ In task (sched_owned_tasks (os_tasks suspended))).
  { unfold linklist_suspend_prio, linklist_suspend_step in PreH18.
    destruct PreH18 as [[Hbad _] |
      [_ [stage [rc [_ [[Herr [Hret _]] | [_ [_ Hq]]]]]]]].
    - tauto.
    - exfalso. apply Herr. now rewrite <- Hret.
    - unfold linklist_semaphore_enqueue in Hq.
      destruct Hq as [s [d [nodes [_ [_ [_ [_ [_ [_ ->]]]]]]]]].
      cbn [replace_sched_owned_tasks]. apply remove_In. }
 set (Drest := fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + sizeof("StackRegisterContext") <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member (&(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) d.(tdSchedMember) **
    &(p # "TaskDescriptor" ->ₛ "stack_point") # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    &(p # "TaskDescriptor" ->ₛ "event_id_trigger") # UInt |-> d.(tdEventIdTrigger) **
    &(p # "TaskDescriptor" ->ₛ "event_mode") # UInt |-> d.(tdEventMode) **
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> d.(tdExstatus) **
    &(p # "TaskDescriptor" ->ₛ "Done") # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext)).
  assert (Hdescsplit : forall p d, store_published_task p d |--
    &(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> d.(tdDelay) ** Drest p d).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescsame : forall p d,
    &(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> d.(tdDelay) ** Drest p d
    |-- store_published_task p d).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : forall p d dp,
    &(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> dp ** Drest p d
    |-- store_published_task p (replace_descriptor_delay dp d)).
  { intros p d dp. unfold Drest, store_published_task, store_task_descriptor, replace_descriptor_delay; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
set (R :=
    “ os_world_wf sg suspended /\ task_world_wf suspended ” &&
    store_idmanager sg.(os_task_stable).(task_stable_ids)
      suspended.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
      (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task suspended.(os_tasks).(task_desc_map) task **
    Drest task sd **
    store_owned_sched_nodes suspended.(os_tasks).(task_desc_map) suspended.(os_tasks).(sched_owned_tasks) **
    store_task_done sg.(os_task_stable).(task_done_ptr)
      sg.(os_task_stable).(task_done_abs) **
    assign_inv sg suspended **
    store_prio_lookup_table **
    store_zombie_queue suspended.(os_tasks).(task_desc_map)
      sg.(os_zombie_head) suspended.(zombie_queue) **
    sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
    IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
    isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
    exstatus_inv sg suspended **
    semaphore_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_semaphore_stable) suspended.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_mutex_stable) suspended.(os_mutexes) **
    event_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_event_stable) suspended.(os_events) **
    dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues)).
  assert (Hcut : os_inv sg suspended |--
    &(task # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> sd.(tdDelay) **
    delay_inv sg suspended ** tick_inv sg suspended ** R).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task task sd
      (task_desc_map (os_tasks suspended)) PreH19).
    sep_apply_l_atomic (Hdescsplit task sd).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : forall delayed dp rc,
    ktask_set_delay_step task sd wait_time dp suspended rc delayed ->
    &(task # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> dp **
    (delay_inv sg delayed ** (tick_inv sg delayed ** R))
    |-- os_inv sg delayed).
  { intros delayed dp rc Hstep. destruct Hstep as [[Hrc [Hd [Hdp ->]]] | [Hrc [Hdp [Hsame ->]]]].
    - subst dp. rewrite <- Hd. unfold R. Intros.
      sep_apply_l_atomic (Hdescsame task sd).
      sep_apply_l_atomic (store_map_merge store_published_task task sd
        (task_desc_map (os_tasks suspended)) PreH19).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial; [sepcon_assoc_change; cancel|].
      split_pures; dump_pre_spatial; tauto.
    - unfold R. Intros.
      assert (How : os_world_wf sg
          (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Hworld; auto; tauto. }
      assert (Htw : task_world_wf (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map task (replace_descriptor_delay dp sd)
        (task_desc_map (os_tasks suspended)) task = Some (replace_descriptor_delay dp sd)).
      { unfold update_task_desc_map. destruct (Z.eq_dec task task); congruence. }

      assert (Hmiss : store_map_missing_i store_published_task (task_desc_map (os_tasks suspended)) task |--
        store_map_missing_i store_published_task
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) task).
      { assert (Heq : forall q, q <> task -> task_desc_map (os_tasks suspended) q =
          update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q task); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks suspended))
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
          task Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew task sd dp).
      sep_apply_l_atomic (store_map_merge store_published_task task (replace_descriptor_delay dp sd)
        (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks suspended)) task sd dp
        (sched_owned_tasks (os_tasks suspended)) PreH19).

      sep_apply_l_atomic (Hassign sg suspended task sd dp wait_time PreH19).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks suspended)) task sd dp
        (os_zombie_head sg) (zombie_queue suspended) PreH19).

      assert (Hwait : forall l q, pure_suspend_sched_link (task_desc_map (os_tasks suspended)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) l q).
      { intros; apply Hpub; exact PreH19. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores suspended)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes suspended)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events suspended)).

      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- ?L |-- _ => change (L |--
store_idmanager sg.(os_task_stable).(task_stable_ids)
    suspended.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) **
  store_owned_sched_nodes (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    suspended.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  delay_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  assign_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    sg.(os_zombie_head) suspended.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
  exstatus_inv sg suspended **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_semaphore_stable) suspended.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_mutex_stable) suspended.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_event_stable) suspended.(os_events) **
  dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues)) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
assert (Hcontext : os_inv sg suspended |-- “ os_global_context sg ”).
  { unfold os_inv. Intros. dump_pre_spatial.
    eapply os_wf_context; eassumption. }
  prop_apply_p Hcontext. Intros.
  Right. Exists R. sep_apply_l_atomic Hcut.
    split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; (assumption || exact Hrestore || lia).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_11_2 : _SemaphoreObtain_entail_wit_11_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (replace_descriptor_delay dp d); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d ->
    update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (ktask_set_delay_updated_state p ticks d dp st)).
  { intros st p d dp ticks Hlookup Hwf.
    unfold ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d dp a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (replace_descriptor_delay dp d) T) a).
  { intros T p d dp a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (replace_descriptor_delay dp d) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall global st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    d.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
    ~ In p st.(os_tasks).(sched_owned_tasks) ->
    os_world_wf global st ->
    os_world_wf global (ktask_set_delay_updated_state p ticks d dp st)).
  { intros global st p d dp ticks Hlookup Hstat Hnot Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (ktask_set_delay_updated_state p ticks d dp st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      assert (Hneq : q <> p).
      { intro E; subst q. rewrite Hlookup in He. inversion He; subst e.
        apply Hnot; apply Hown. rewrite Hstat; discriminate. }
      exists e. constructor;
        cbn [ktask_set_delay_updated_state replace_delay_active_nodes
          replace_delay_inactive_map replace_task_desc_map].
      - change (update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q = Some e).
        unfold update_task_desc_map. destruct (Z.eq_dec q p); [contradiction|exact He].
      - exact Hentry.
      - exact Hdelay.
      - exact Hown.
      - exact Hid.
    }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (ktask_set_delay_updated_state p ticks d dp st)
        (os_idle_entry global)) (os_idle st)).
      rewrite Forall_forall in *. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, dllseg P x px y py nodes |-- dllseg Q x px y py nodes).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [dllseg]. fold (@dllseg A P) (@dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change (dllseg Q z x y py rest |-- dllseg Q z x y py rest). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    store_dll P head nodes |-- store_dll Q head nodes).
  { intros A P Q HP head nodes. unfold store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : forall T p d dp status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (replace_descriptor_delay dp d) T) status l q).
  { intros T p d dp status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : forall T p d dp tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (replace_descriptor_delay dp d) T) tasks).
  { intros T p d dp tasks Hl.
    assert (Hdet : forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (replace_descriptor_delay dp d) T) q).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems).
  { intros P Q HP sst sems.
    assert (Hpay : forall l v, store_semaphore P l v |-- store_semaphore Q l v).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Semaphore" ->ₛ "pend_list"))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals).
  { intros P Q HP sst vals.
    assert (Hpay : forall l v, store_mutex P l v |-- store_mutex Q l v).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Mutex" ->ₛ "pend_list"))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v)) |-- store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals).
  { intros P Q HP sst vals.
    assert (Hpay : forall l v, store_event P l v |-- store_event Q l v).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          (&(p # "Event" ->ₛ "pend_list"))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change (store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v)) |-- store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v))). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : forall T p d dp head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (replace_descriptor_delay dp d) T) head vals).
  { intros T p d dp head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : forall global st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv global st |-- assign_inv global (ktask_set_delay_updated_state p ticks d dp st)).
  { intros global st p d dp ticks Hl.
    unfold assign_inv, ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }
  assert (Hnotowned : ~ In task (sched_owned_tasks (os_tasks suspended))).
  { unfold linklist_suspend_prio, linklist_suspend_step in PreH18.
    destruct PreH18 as [[Hbad _] |
      [_ [stage [rc [_ [[Herr [Hret _]] | [_ [_ Hq]]]]]]]].
    - tauto.
    - exfalso. apply Herr. now rewrite <- Hret.
    - unfold linklist_semaphore_enqueue in Hq.
      destruct Hq as [s [d [nodes [_ [_ [_ [_ [_ [_ ->]]]]]]]]].
      cbn [replace_sched_owned_tasks]. apply remove_In. }
 set (Drest := fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + sizeof("StackRegisterContext") <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member (&(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) d.(tdSchedMember) **
    &(p # "TaskDescriptor" ->ₛ "stack_point") # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    &(p # "TaskDescriptor" ->ₛ "event_id_trigger") # UInt |-> d.(tdEventIdTrigger) **
    &(p # "TaskDescriptor" ->ₛ "event_mode") # UInt |-> d.(tdEventMode) **
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> d.(tdExstatus) **
    &(p # "TaskDescriptor" ->ₛ "Done") # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext)).
  assert (Hdescsplit : forall p d, store_published_task p d |--
    &(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> d.(tdDelay) ** Drest p d).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescsame : forall p d,
    &(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> d.(tdDelay) ** Drest p d
    |-- store_published_task p d).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : forall p d dp,
    &(p # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> dp ** Drest p d
    |-- store_published_task p (replace_descriptor_delay dp d)).
  { intros p d dp. unfold Drest, store_published_task, store_task_descriptor, replace_descriptor_delay; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
set (R :=
    “ os_world_wf sg suspended /\ task_world_wf suspended ” &&
    store_idmanager sg.(os_task_stable).(task_stable_ids)
      suspended.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
      (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task suspended.(os_tasks).(task_desc_map) task **
    Drest task sd **
    store_owned_sched_nodes suspended.(os_tasks).(task_desc_map) suspended.(os_tasks).(sched_owned_tasks) **
    store_task_done sg.(os_task_stable).(task_done_ptr)
      sg.(os_task_stable).(task_done_abs) **
    assign_inv sg suspended **
    store_prio_lookup_table **
    store_zombie_queue suspended.(os_tasks).(task_desc_map)
      sg.(os_zombie_head) suspended.(zombie_queue) **
    sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
    IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
    isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
    exstatus_inv sg suspended **
    semaphore_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_semaphore_stable) suspended.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_mutex_stable) suspended.(os_mutexes) **
    event_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_event_stable) suspended.(os_events) **
    dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues)).
  assert (Hcut : os_inv sg suspended |--
    &(task # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> sd.(tdDelay) **
    delay_inv sg suspended ** tick_inv sg suspended ** R).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task task sd
      (task_desc_map (os_tasks suspended)) PreH19).
    sep_apply_l_atomic (Hdescsplit task sd).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : forall delayed dp rc,
    ktask_set_delay_step task sd wait_time dp suspended rc delayed ->
    &(task # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "delay") # Ptr |-> dp **
    (delay_inv sg delayed ** (tick_inv sg delayed ** R))
    |-- os_inv sg delayed).
  { intros delayed dp rc Hstep. destruct Hstep as [[Hrc [Hd [Hdp ->]]] | [Hrc [Hdp [Hsame ->]]]].
    - subst dp. rewrite <- Hd. unfold R. Intros.
      sep_apply_l_atomic (Hdescsame task sd).
      sep_apply_l_atomic (store_map_merge store_published_task task sd
        (task_desc_map (os_tasks suspended)) PreH19).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial; [sepcon_assoc_change; cancel|].
      split_pures; dump_pre_spatial; tauto.
    - unfold R. Intros.
      assert (How : os_world_wf sg
          (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Hworld; auto; tauto. }
      assert (Htw : task_world_wf (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map task (replace_descriptor_delay dp sd)
        (task_desc_map (os_tasks suspended)) task = Some (replace_descriptor_delay dp sd)).
      { unfold update_task_desc_map. destruct (Z.eq_dec task task); congruence. }

      assert (Hmiss : store_map_missing_i store_published_task (task_desc_map (os_tasks suspended)) task |--
        store_map_missing_i store_published_task
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) task).
      { assert (Heq : forall q, q <> task -> task_desc_map (os_tasks suspended) q =
          update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q task); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks suspended))
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
          task Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew task sd dp).
      sep_apply_l_atomic (store_map_merge store_published_task task (replace_descriptor_delay dp sd)
        (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks suspended)) task sd dp
        (sched_owned_tasks (os_tasks suspended)) PreH19).

      sep_apply_l_atomic (Hassign sg suspended task sd dp wait_time PreH19).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks suspended)) task sd dp
        (os_zombie_head sg) (zombie_queue suspended) PreH19).

      assert (Hwait : forall l q, pure_suspend_sched_link (task_desc_map (os_tasks suspended)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) l q).
      { intros; apply Hpub; exact PreH19. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores suspended)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes suspended)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events suspended)).

      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- ?L |-- _ => change (L |--
store_idmanager sg.(os_task_stable).(task_stable_ids)
    suspended.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) **
  store_owned_sched_nodes (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    suspended.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  delay_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  assign_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    sg.(os_zombie_head) suspended.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
  exstatus_inv sg suspended **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_semaphore_stable) suspended.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_mutex_stable) suspended.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_event_stable) suspended.(os_events) **
  dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues)) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
assert (Hcontext : os_inv sg suspended |-- “ os_global_context sg ”).
  { unfold os_inv. Intros. dump_pre_spatial.
    eapply os_wf_context; eassumption. }
  prop_apply_p Hcontext. Intros.
  Left. Exists R. sep_apply_l_atomic Hcut.
    split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; (assumption || exact Hrestore || lia).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_1 : _SemaphoreObtain_entail_wit_12_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH2 as [[Hrc [Hd [Hptr Hstate]]] | [Hrc _]].
  - subst retval delay_after st_after.
    dump_pre_spatial. left. auto.
  - unfold KOK in Hrc. congruence.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_spatial : _SemaphoreObtain_entail_wit_12_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof PreH2 as Hstep.
  destruct PreH2 as [[Hrc [Hd [Hptr Hstate]]] | [Hrc _]].
  - subst retval delay_after st_after.
    cancel (InsideCritical sg held).
    exact (PreH23 suspended 0 (-NOMEMORY) Hstep).
  - unfold KOK in Hrc. congruence.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1 : _SemaphoreObtain_entail_wit_12_1.
Proof.
  aggressive_pre_process.
  - Goal_apply (ltac:(
      let assigned := constr:(proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_spatial
        sg before X id msec held original desc suspended sd delay_frame
        wait_time task sem idnode retval st_after delay_after
        PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10
        PreH11 PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19
        PreH20 PreH21 PreH22 PreH23 PreH24 PreH25 PreH26) in
      let split := fresh "split" in
      pose proof assigned as split;
      sepcon_assoc_change_in split;
      lazymatch type of split with
      | ?a ** (?b ** (?c ** (?d ** (“ ?p ” && ?frame)))) |-- ?q =>
        let normalized := fresh "normalized" in
        assert (normalized : a ** (b ** (c ** (d ** frame))) |-- q) by (
          unfold Crtos_C_Rules.derivable1 in split |- *;
          intros heap Hheap; apply (split heap);
          clear - Hheap PreH22;
          unfold Crtos_C_Rules.sepcon, Crtos_C_Rules.andp,
            Crtos_C_Rules.coq_prop in Hheap |- *;
          destruct Hheap as
            (m1 & r1 & Hj1 & H1 & m2 & r2 & Hj2 & H2 &
             m3 & r3 & Hj3 & H3 & m4 & r4 & Hj4 & H4 & Htail);
          exists m1, r1; refine (conj Hj1 (conj H1 _));
          exists m2, r2; refine (conj Hj2 (conj H2 _));
          exists m3, r3; refine (conj Hj3 (conj H3 _));
          exists m4, r4; exact (conj Hj4 (conj H4 (conj PreH22 Htail))));
        exact normalized
      end)).
  - Goal_apply (ltac:(
      let assigned := constr:(proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_1
        sg before X id msec held original desc suspended sd delay_frame
        wait_time task sem idnode retval st_after delay_after
        PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10
        PreH11 PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19
        PreH20 PreH21 PreH22 PreH23 PreH24 PreH25 PreH26) in
      let split := fresh "split" in
      pose proof assigned as split;
      sepcon_assoc_change_in split;
      lazymatch type of split with
      | ?a ** (?b ** (?c ** (?d ** (“ ?p ” && ?frame)))) |-- ?q =>
        let normalized := fresh "normalized" in
        assert (normalized : a ** (b ** (c ** (d ** frame))) |-- q) by (
          unfold Crtos_C_Rules.derivable1 in split |- *;
          intros heap Hheap; apply (split heap);
          clear - Hheap PreH22;
          unfold Crtos_C_Rules.sepcon, Crtos_C_Rules.andp,
            Crtos_C_Rules.coq_prop in Hheap |- *;
          destruct Hheap as
            (m1 & r1 & Hj1 & H1 & m2 & r2 & Hj2 & H2 &
             m3 & r3 & Hj3 & H3 & m4 & r4 & Hj4 & H4 & Htail);
          exists m1, r1; refine (conj Hj1 (conj H1 _));
          exists m2, r2; refine (conj Hj2 (conj H2 _));
          exists m3, r3; refine (conj Hj3 (conj H3 _));
          exists m4, r4; exact (conj Hj4 (conj H4 (conj PreH22 Htail))));
        exact normalized
      end)).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_1 : _SemaphoreObtain_entail_wit_12_2_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH2 as [[Hrc [Hd [Hptr Hstate]]] | [Hrc _]].
  - subst retval delay_after st_after.
    dump_pre_spatial. left. auto.
  - unfold KOK in Hrc. congruence.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_spatial : _SemaphoreObtain_entail_wit_12_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof PreH2 as Hstep.
  destruct PreH2 as [[Hrc [Hd [Hptr Hstate]]] | [Hrc _]].
  - subst retval delay_after st_after.
    cancel (InsideCritical sg held).
    exact (PreH23 suspended 0 (-NOMEMORY) Hstep).
  - unfold KOK in Hrc. congruence.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2 : _SemaphoreObtain_entail_wit_12_2.
Proof.
  aggressive_pre_process.
  - Goal_apply (ltac:(
      let assigned := constr:(proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_spatial
        sg before X id msec held original desc suspended sd delay_frame
        wait_time task sem idnode retval st_after delay_after
        PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10
        PreH11 PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19
        PreH20 PreH21 PreH22 PreH23 PreH24 PreH25 PreH26) in
      let split := fresh "split" in
      pose proof assigned as split;
      sepcon_assoc_change_in split;
      lazymatch type of split with
      | ?a ** (?b ** (?c ** (?d ** (“ ?p ” && ?frame)))) |-- ?q =>
        let normalized := fresh "normalized" in
        assert (normalized : a ** (b ** (c ** (d ** frame))) |-- q) by (
          unfold Crtos_C_Rules.derivable1 in split |- *;
          intros heap Hheap; apply (split heap);
          clear - Hheap PreH22;
          unfold Crtos_C_Rules.sepcon, Crtos_C_Rules.andp,
            Crtos_C_Rules.coq_prop in Hheap |- *;
          destruct Hheap as
            (m1 & r1 & Hj1 & H1 & m2 & r2 & Hj2 & H2 &
             m3 & r3 & Hj3 & H3 & m4 & r4 & Hj4 & H4 & Htail);
          exists m1, r1; refine (conj Hj1 (conj H1 _));
          exists m2, r2; refine (conj Hj2 (conj H2 _));
          exists m3, r3; refine (conj Hj3 (conj H3 _));
          exists m4, r4; exact (conj Hj4 (conj H4 (conj PreH22 Htail))));
        exact normalized
      end)).
  - Goal_apply (ltac:(
      let assigned := constr:(proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_1
        sg before X id msec held original desc suspended sd delay_frame
        wait_time task sem idnode retval st_after delay_after
        PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10
        PreH11 PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19
        PreH20 PreH21 PreH22 PreH23 PreH24 PreH25 PreH26) in
      let split := fresh "split" in
      pose proof assigned as split;
      sepcon_assoc_change_in split;
      lazymatch type of split with
      | ?a ** (?b ** (?c ** (?d ** (“ ?p ” && ?frame)))) |-- ?q =>
        let normalized := fresh "normalized" in
        assert (normalized : a ** (b ** (c ** (d ** frame))) |-- q) by (
          unfold Crtos_C_Rules.derivable1 in split |- *;
          intros heap Hheap; apply (split heap);
          clear - Hheap PreH22;
          unfold Crtos_C_Rules.sepcon, Crtos_C_Rules.andp,
            Crtos_C_Rules.coq_prop in Hheap |- *;
          destruct Hheap as
            (m1 & r1 & Hj1 & H1 & m2 & r2 & Hj2 & H2 &
             m3 & r3 & Hj3 & H3 & m4 & r4 & Hj4 & H4 & Htail);
          exists m1, r1; refine (conj Hj1 (conj H1 _));
          exists m2, r2; refine (conj Hj2 (conj H2 _));
          exists m3, r3; refine (conj Hj3 (conj H3 _));
          exists m4, r4; exact (conj Hj4 (conj H4 (conj PreH22 Htail))));
        exact normalized
      end)).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_13_1 : _SemaphoreObtain_entail_wit_13_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite <- PreH16 in PreH9.
  assert (Hids : task_idmanager_abs (os_tasks after) = task_idmanager_abs (os_tasks suspended)) by (rewrite PreH6; reflexivity).
  assert (Hinfo : os_inv sg after |--
    “ idbuckets_ok (idmax (task_stable_ids (os_task_stable sg)))
       (hoffset (task_stable_ids (os_task_stable sg)))
       (idlist (task_idmanager_abs (os_tasks suspended)))
       (idbuckets (task_idmanager_abs (os_tasks suspended))) ”).
  { unfold os_inv, task_inv, store_idmanager. Intros. dump_pre_spatial.
    rewrite <- Hids. assumption. }
  prop_apply_p Hinfo. Intros_p Hbk.
  destruct Hbk as [Hoff [Hlen [Hidsok [Hnodes [Hindices Hperm]]]]].
  assert (Hnd : NoDup (map idnode_id (List.concat (idbuckets (task_idmanager_abs (os_tasks suspended)))))).
  { eapply Permutation_NoDup; [apply Permutation_sym; exact Hperm|exact (proj2 Hidsok)]. }
  assert (Huniq : forall ns (a b : IdNodeAbs), NoDup (map idnode_id ns) ->
    In a ns -> In b ns -> idnode_id a = idnode_id b -> a = b).
  { induction ns as [|n ns IH]; intros a b Hno Ha Hb Heq; [contradiction|].
    cbn [map] in Hno. inversion Hno as [|nid ids Hnot Htail]; subst.
    destruct Ha as [Ha|Ha]; destruct Hb as [Hb|Hb].
    - congruence.
    - subst a. exfalso. apply Hnot. rewrite Heq. apply in_map. exact Hb.
    - subst b. exfalso. apply Hnot. rewrite <- Heq. apply in_map. exact Ha.
    - eapply IH; eauto. }
  assert (Hfound : task_2 = task).
  { destruct PreH2 as [Hr [Hq [p [Hp [Hin Htask]]]]].
    destruct PreH9 as [Hr2 [Hq2 [p2 [Hp2 [Hin2 Htask2]]]]].
    assert (Hidx : 0 <= idmanager_bucket_index (task_stable_ids (os_task_stable sg)) rollback_id < Zlength (idbuckets (task_idmanager_abs (os_tasks suspended)))) by
      (unfold idmanager_bucket_index; rewrite Hlen; apply Z.mod_pos_bound; exact Hoff).
    assert (Hbucket : In (Znth (idmanager_bucket_index (task_stable_ids (os_task_stable sg)) rollback_id)
      (idbuckets (task_idmanager_abs (os_tasks suspended))) nil)
      (idbuckets (task_idmanager_abs (os_tasks suspended)))) by (apply Znth_In_Zlength; exact Hidx).
    assert (Hina : In (Build_IdNodeAbs rollback_id p) (List.concat (idbuckets (task_idmanager_abs (os_tasks suspended))))) by
      (apply in_concat; eexists; split; [exact Hbucket|exact Hin]).
    assert (Hinb : In (Build_IdNodeAbs rollback_id p2) (List.concat (idbuckets (task_idmanager_abs (os_tasks suspended))))) by
      (apply in_concat; eexists; split; [exact Hbucket|exact Hin2]).
    pose proof (Huniq _ _ _ Hnd Hina Hinb eq_refl) as Heq.
    injection Heq as Heq. rewrite Hp, Hp2 in Heq.
    apply CNotation.addr_of_arrow_field_inv in Heq.
    assert (Hconst : forall a,
      CNotation.eval_addr_expr (CNotation.RE_const a (CNotation.FET_alias "TaskDescriptor")) = a).
    { intro a.
      pose proof (proj1 (assign_field_offset_axiom a)) as Hrep.
      lazymatch type of Hrep with
      | CNotation.eval_addr_expr ?R = _ =>
        pose proof (StructFieldOffsetAxiom.KTaskCNotation.eval_addr R
          (CNotation.FET_alias "TaskDescriptor")) as Hcast
      end.
      rewrite Hrep in Hcast.
      apply CNotation.eval_addr_expr_congr in Hcast.
      now rewrite Hrep in Hcast. }
    now rewrite !Hconst in Heq. }
  subst task_2.
  assert (desc_2 = sd) by congruence. subst desc_2. exfalso. apply PreH4. exact PreH26.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_13_2 : _SemaphoreObtain_entail_wit_13_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite <- PreH16 in PreH9.
  pose proof (wakeup_task_ids _ _ _ _ PreH6) as Hids.
  assert (Hinfo : os_inv sg after |--
    “ idbuckets_ok (idmax (task_stable_ids (os_task_stable sg)))
       (hoffset (task_stable_ids (os_task_stable sg)))
       (idlist (task_idmanager_abs (os_tasks suspended)))
       (idbuckets (task_idmanager_abs (os_tasks suspended))) ”).
  { unfold os_inv, task_inv, store_idmanager. Intros. dump_pre_spatial.
    rewrite <- Hids. assumption. }
  prop_apply_p Hinfo. Intros_p Hbk.
  destruct Hbk as [Hoff [Hlen [Hidsok [Hnodes [Hindices Hperm]]]]].
  assert (Hnd : NoDup (map idnode_id (List.concat (idbuckets (task_idmanager_abs (os_tasks suspended)))))).
  { eapply Permutation_NoDup; [apply Permutation_sym; exact Hperm|exact (proj2 Hidsok)]. }
  assert (Huniq : forall ns (a b : IdNodeAbs), NoDup (map idnode_id ns) ->
    In a ns -> In b ns -> idnode_id a = idnode_id b -> a = b).
  { induction ns as [|n ns IH]; intros a b Hno Ha Hb Heq; [contradiction|].
    cbn [map] in Hno. inversion Hno as [|nid ids Hnot Htail]; subst.
    destruct Ha as [Ha|Ha]; destruct Hb as [Hb|Hb].
    - congruence.
    - subst a. exfalso. apply Hnot. rewrite Heq. apply in_map. exact Hb.
    - subst b. exfalso. apply Hnot. rewrite <- Heq. apply in_map. exact Ha.
    - eapply IH; eauto. }
  assert (Hfound : task_2 = task).
  { destruct PreH2 as [Hr [Hq [p [Hp [Hin Htask]]]]].
    destruct PreH9 as [Hr2 [Hq2 [p2 [Hp2 [Hin2 Htask2]]]]].
    assert (Hidx : 0 <= idmanager_bucket_index (task_stable_ids (os_task_stable sg)) rollback_id < Zlength (idbuckets (task_idmanager_abs (os_tasks suspended)))) by
      (unfold idmanager_bucket_index; rewrite Hlen; apply Z.mod_pos_bound; exact Hoff).
    assert (Hbucket : In (Znth (idmanager_bucket_index (task_stable_ids (os_task_stable sg)) rollback_id)
      (idbuckets (task_idmanager_abs (os_tasks suspended))) nil)
      (idbuckets (task_idmanager_abs (os_tasks suspended)))) by (apply Znth_In_Zlength; exact Hidx).
    assert (Hina : In (Build_IdNodeAbs rollback_id p) (List.concat (idbuckets (task_idmanager_abs (os_tasks suspended))))) by
      (apply in_concat; eexists; split; [exact Hbucket|exact Hin]).
    assert (Hinb : In (Build_IdNodeAbs rollback_id p2) (List.concat (idbuckets (task_idmanager_abs (os_tasks suspended))))) by
      (apply in_concat; eexists; split; [exact Hbucket|exact Hin2]).
    pose proof (Huniq _ _ _ Hnd Hina Hinb eq_refl) as Heq.
    injection Heq as Heq. rewrite Hp, Hp2 in Heq.
    apply CNotation.addr_of_arrow_field_inv in Heq.
    assert (Hconst : forall a,
      CNotation.eval_addr_expr (CNotation.RE_const a (CNotation.FET_alias "TaskDescriptor")) = a).
    { intro a.
      pose proof (proj1 (assign_field_offset_axiom a)) as Hrep.
      lazymatch type of Hrep with
      | CNotation.eval_addr_expr ?R = _ =>
        pose proof (StructFieldOffsetAxiom.KTaskCNotation.eval_addr R
          (CNotation.FET_alias "TaskDescriptor")) as Hcast
      end.
      rewrite Hrep in Hcast.
      apply CNotation.eval_addr_expr_congr in Hcast.
      now rewrite Hrep in Hcast. }
    now rewrite !Hconst in Heq. }
  subst task_2.
  assert (desc_2 = sd) by congruence. subst desc_2.

  Exists after. split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity; try exact I.
    assert (Hstep : (abs_semaphore_obtain_locked id wait_time).(MonadErr.nrm) held ObtainNoMemory after).
    { eapply (semaphore_obtain_no_memory id wait_time held after original task).
      - split; [split; assumption|reflexivity].
      - exact PreH23.
      - lia.
      - split; [exact PreH16|]. split; [exact PreH17|].
        exists desc, suspended. split; [exact PreH18|].
        split; [rewrite <- PreH19; exact PreH24|].
        right. split; [exact PreH14|].
        exists sd, 0, (-NOMEMORY), suspended.
        split; [exact PreH25|]. split; [exact PreH27|].
        right. split; [unfold NOMEMORY, KOK; lia|].
        split; [reflexivity|]. exists sd. auto. }
    assert (Hguard : ~ (semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER))).
    { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
    unfold abs_semaphore_obtain in PreH30 at 1.
    rewrite (if_pure_cond_false _ _ _ Hguard) in PreH30.
    prog_nf in PreH30.
    rewrite <- PreH13 in PreH30.
    destruct PreH30 as [states [Hseen Hwp]].
    unfold safe in Hwp. rewrite wp_bind, wp_assertS in Hwp.
    destruct Hwp as [_ Hwp].
    apply (proj1 (wp_bind (task_atomic_cmd (abs_semaphore_obtain_locked id wait_time))
      (fun action => match action with
        | ObtainMissing => ret (-KERROR)
        | ObtainAcquired => ret KOK
        | ObtainTimeout => ret (-KTIMEOUT)
        | ObtainNoMemory => ret (-NOMEMORY)
        | ObtainWait t => abs_ktask_assign ;;
            assertS (semaphore_status_entry sg t) ;; task_atomic_cmd (semaphore_read_status t)
        end) X states)) in Hwp.
    exists (Crtos_RTrans after). split; [unfold LastSeen; reflexivity|].
    unfold safe.
    lazymatch type of Hwp with
    | weakestpre ?program ?continuation ?input =>
      change (continuation ObtainNoMemory (Crtos_RTrans after));
      eapply (wp_spec program input (Crtos_RTrans after) ObtainNoMemory)
        with (Q := continuation)
    end; [|exact Hwp].
    eapply task_atomic_cmd_intro; [apply Hseen; exact PreH28|exact PreH29|exact Hstep].
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_14_1 : _SemaphoreObtain_entail_wit_14_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_after
    (fun (_ : unit) => weakestpre
      (assertS (semaphore_status_entry sg task) ;;
       task_atomic_cmd (semaphore_read_status task)) X).
  split_pure_spatial.
  - cancel (InsideCritical sg held).
    exact (PreH23 st_after delay_after retval PreH2).
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + assert (Hguard : ~ (semaphore_id_invalid id \/
          (msec < 0 /\ msec <> KWAIT_FOREVER))).
      { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
      assert (Hstep : (abs_semaphore_obtain_locked id wait_time).(MonadErr.nrm)
          held (ObtainWait task) st_after).
      { apply (semaphore_obtain_wait id wait_time held st_after original task).
        - change ((In original (os_semaphores held) /\
            semaphore_id original = id) /\ held = held).
          auto.
        - exact PreH16.
        - lia.
        - unfold semaphore_obtain_wait_setup.
          split; [exact PreH9|]. split; [exact PreH10|].
          exists desc, suspended.
          split; [exact PreH11|].
          split; [rewrite <- PreH12; exact PreH17|].
          right. split; [exact PreH7|].
          exists sd, delay_after, retval, st_after.
          split; [exact PreH18|]. split; [exact PreH2|].
          left. repeat split; assumption || reflexivity. }
      unfold abs_semaphore_obtain in PreH26 at 1.
      rewrite (if_pure_cond_false _ _ _ Hguard), <- PreH6 in PreH26.
      prog_nf in PreH26.
      apply safeExec_assertS_seq in PreH26.
      pose proof (highstepbind_derive
        (task_atomic_cmd (abs_semaphore_obtain_locked id wait_time))
        (fun action => match action with
         | ObtainMissing => ret (-KERROR)
         | ObtainAcquired => ret KOK
         | ObtainTimeout => ret (-KTIMEOUT)
         | ObtainNoMemory => ret (-NOMEMORY)
         | ObtainWait t => abs_ktask_assign ;;
             assertS (semaphore_status_entry sg t) ;;
             task_atomic_cmd (semaphore_read_status t)
         end)
         (fun states => semaphore_obtain_entry sg id wait_time states /\ LastSeen before states)
         (ObtainWait task) (LastSeen st_after)) as Hadvance.
      specialize (Hadvance ltac:(
        intros states [_ Hseen];
        exists (Crtos_RTrans st_after); split;
        [eapply task_atomic_cmd_intro; [apply Hseen; exact PreH24|exact PreH25|exact Hstep]
        |unfold LastSeen; reflexivity]) X PreH26).
      cbn beta iota in Hadvance.
      destruct Hadvance as [states [Hseen Hwp]].
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      apply (proj1 (wp_bind _ _ _ states)) in Hwp.
      exact Hwp.
    + intros st [states [Hseen Hwp]].
      apply (proj1 (semaphore_obtain_status_continuation sg task st X)).
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      exact (proj1 (wp_ret tt
        (fun (_ : unit) => weakestpre
          (assertS (semaphore_status_entry sg task) ;;
           task_atomic_cmd (semaphore_read_status task)) X) states) Hwp).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_14_2 : _SemaphoreObtain_entail_wit_14_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_after
    (fun (_ : unit) => weakestpre
      (assertS (semaphore_status_entry sg task) ;;
       task_atomic_cmd (semaphore_read_status task)) X).
  split_pure_spatial.
  - cancel (InsideCritical sg held).
    exact (PreH23 st_after delay_after retval PreH2).
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + assert (Hguard : ~ (semaphore_id_invalid id \/
          (msec < 0 /\ msec <> KWAIT_FOREVER))).
      { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
      assert (Hstep : (abs_semaphore_obtain_locked id wait_time).(MonadErr.nrm)
          held (ObtainWait task) st_after).
      { apply (semaphore_obtain_wait id wait_time held st_after original task).
        - change ((In original (os_semaphores held) /\
            semaphore_id original = id) /\ held = held).
          auto.
        - exact PreH16.
        - lia.
        - unfold semaphore_obtain_wait_setup.
          split; [exact PreH9|]. split; [exact PreH10|].
          exists desc, suspended.
          split; [exact PreH11|].
          split; [rewrite <- PreH12; exact PreH17|].
          right. split; [exact PreH7|].
          exists sd, delay_after, retval, st_after.
          split; [exact PreH18|]. split; [exact PreH2|].
          left. repeat split; assumption || reflexivity. }
      unfold abs_semaphore_obtain in PreH26 at 1.
      rewrite (if_pure_cond_false _ _ _ Hguard), <- PreH6 in PreH26.
      prog_nf in PreH26.
      apply safeExec_assertS_seq in PreH26.
      pose proof (highstepbind_derive
        (task_atomic_cmd (abs_semaphore_obtain_locked id wait_time))
        (fun action => match action with
         | ObtainMissing => ret (-KERROR)
         | ObtainAcquired => ret KOK
         | ObtainTimeout => ret (-KTIMEOUT)
         | ObtainNoMemory => ret (-NOMEMORY)
         | ObtainWait t => abs_ktask_assign ;;
             assertS (semaphore_status_entry sg t) ;;
             task_atomic_cmd (semaphore_read_status t)
         end)
         (fun states => semaphore_obtain_entry sg id wait_time states /\ LastSeen before states)
         (ObtainWait task) (LastSeen st_after)) as Hadvance.
      specialize (Hadvance ltac:(
        intros states [_ Hseen];
        exists (Crtos_RTrans st_after); split;
        [eapply task_atomic_cmd_intro; [apply Hseen; exact PreH24|exact PreH25|exact Hstep]
        |unfold LastSeen; reflexivity]) X PreH26).
      cbn beta iota in Hadvance.
      destruct Hadvance as [states [Hseen Hwp]].
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      apply (proj1 (wp_bind _ _ _ states)) in Hwp.
      exact Hwp.
    + intros st [states [Hseen Hwp]].
      apply (proj1 (semaphore_obtain_status_continuation sg task st X)).
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      exact (proj1 (wp_ret tt
        (fun (_ : unit) => weakestpre
          (assertS (semaphore_status_entry sg task) ;;
           task_atomic_cmd (semaphore_read_status task)) X) states) Hwp).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_14_3 : _SemaphoreObtain_entail_wit_14_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists suspended
    (fun (_ : unit) =>
       weakestpre (assertS (semaphore_status_entry sg task) ;;
                   task_atomic_cmd (semaphore_read_status task)) X).
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + assert (Hstep :
        (abs_semaphore_obtain_locked id wait_time).(MonadErr.nrm)
          held (ObtainWait task) suspended).
      { apply (semaphore_obtain_wait id wait_time held suspended original task).
        - cbn [semaphore_lookup get MonadErr.nrm]. repeat split; assumption.
        - exact PreH16.
        - exact PreH6.
        - unfold semaphore_obtain_wait_setup.
          split; [exact PreH9 |].
          split; [exact PreH10 |].
          exists desc, suspended.
          split; [exact PreH11 |].
          split; [rewrite <- PreH12; exact PreH17 |].
          left. repeat split; lia || reflexivity. }
      unfold abs_semaphore_obtain in PreH23 at 1.
      erewrite if_pure_cond_false in PreH23
        by (unfold semaphore_id_invalid, KWAIT_FOREVER in *; lia).
      prog_nf in PreH23.
      rewrite <- PreH5 in PreH23.
      apply safeExec_assertS_seq in PreH23.
      destruct PreH23 as [states [[_ Hseen] Hsafe]].
      exists (Crtos_RTrans suspended). split; [unfold LastSeen; reflexivity |].
      unfold safe in Hsafe |- *.
      rewrite <- wp_bind.
      apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
      destruct Hsafe as [_ Hcontinuation].
      apply (Hcontinuation (ObtainWait task) (Crtos_RTrans suspended)).
      eapply task_atomic_cmd_intro; [|exact PreH22|exact Hstep].
      apply (proj2 (Hseen held)). exact PreH21.
    + intros st [states [Hseen Hsafe]].
      apply (proj1 (semaphore_obtain_status_continuation sg task st X)).
      exists states. split; [exact Hseen |].
      unfold safe in Hsafe |- *.
      apply (proj1 (wp_ret _ _ _)) in Hsafe. exact Hsafe.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_14_4 : _SemaphoreObtain_entail_wit_14_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists suspended
    (fun (_ : unit) =>
       weakestpre (assertS (semaphore_status_entry sg task) ;;
                   task_atomic_cmd (semaphore_read_status task)) X).
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + assert (Hstep :
        (abs_semaphore_obtain_locked id wait_time).(MonadErr.nrm)
          held (ObtainWait task) suspended).
      { apply (semaphore_obtain_wait id wait_time held suspended original task).
        - cbn [semaphore_lookup get MonadErr.nrm]. repeat split; assumption.
        - exact PreH16.
        - exact PreH6.
        - unfold semaphore_obtain_wait_setup.
          split; [exact PreH9 |].
          split; [exact PreH10 |].
          exists desc, suspended.
          split; [exact PreH11 |].
          split; [rewrite <- PreH12; exact PreH17 |].
          left. repeat split; lia || reflexivity. }
      unfold abs_semaphore_obtain in PreH23 at 1.
      erewrite if_pure_cond_false in PreH23
        by (unfold semaphore_id_invalid, KWAIT_FOREVER in *; lia).
      prog_nf in PreH23.
      rewrite <- PreH5 in PreH23.
      apply safeExec_assertS_seq in PreH23.
      destruct PreH23 as [states [[_ Hseen] Hsafe]].
      exists (Crtos_RTrans suspended). split; [unfold LastSeen; reflexivity |].
      unfold safe in Hsafe |- *.
      rewrite <- wp_bind.
      apply (proj1 (wp_bind _ _ _ states)) in Hsafe.
      destruct Hsafe as [_ Hcontinuation].
      apply (Hcontinuation (ObtainWait task) (Crtos_RTrans suspended)).
      eapply task_atomic_cmd_intro; [|exact PreH22|exact Hstep].
      apply (proj2 (Hseen held)). exact PreH21.
    + intros st [states [Hseen Hsafe]].
      apply (proj1 (semaphore_obtain_status_continuation sg task st X)).
      exists states. split; [exact Hseen |].
      unfold safe in Hsafe |- *.
      apply (proj1 (wp_ret _ _ _)) in Hsafe. exact Hsafe.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_15 : _SemaphoreObtain_entail_wit_15.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - destruct (PreH8 after PreH1) as [Hentry Hread].
    split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_16 : _SemaphoreObtain_entail_wit_16.
Proof.
LLM_pre_process ltac:(lia || int_auto).
prop_apply_p (PreH7 st_lock PreH1 PreH2).
Intros_p Hg. destruct Hg as [d Hd].
Exists st_lock d.
split_pure_spatial.
- cancel (InsideCritical sg st_lock).
  remember (store_int (&(task # "TaskDescriptor" ->ₛ "exstatus")) (tdExstatus d) -* os_inv sg st_lock) as W eqn:HW.
  unfold os_inv at 1. unfold task_inv at 1. Intros.
  sep_apply_l_atomic (store_map_split store_published_task task d
    (task_desc_map (os_tasks st_lock)) Hd).
  unfold store_published_task at 2. unfold store_task_descriptor. Intros.
  cancel (store_int (&(task # "TaskDescriptor" ->ₛ "exstatus")) (tdExstatus d)).
  subst W. apply_sepcon_adjoint.
  unfold os_inv, task_inv.
  split_pure_spatial.
  + sepcon_assoc_change. cancel. sep_apply_r_atomic (store_map_merge store_published_task task d
      (task_desc_map (os_tasks st_lock)) Hd).
    unfold store_published_task, store_task_descriptor.
    split_pure_spatial.
    * sepcon_assoc_change; cancel.
    * split_pures; dump_pre_spatial; assumption.
  + split_pures; dump_pre_spatial; assumption.
- split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_1 : _SemaphoreObtain_entail_wit_17_split_goal_1.
Proof.
LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_2 : _SemaphoreObtain_entail_wit_17_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  assert (Hread : (semaphore_read_status task).(MonadErr.nrm) observed
      (tdExstatus status_desc) observed).
  { split; [reflexivity|]. exists status_desc. split; [exact PreH11|reflexivity]. }
  assert (Hstep : hs_eval (task_atomic_cmd (semaphore_read_status task))
      (LastSeen scheduled) (LastSeen observed) (tdExstatus status_desc)).
  { intros states Hseen. exists (Crtos_RTrans observed). split.
    - exact (task_atomic_cmd_intro (semaphore_read_status task) states observed
        (tdExstatus status_desc) observed ((proj2 (Hseen observed)) PreH7) PreH8 Hread).
    - unfold LastSeen. reflexivity. }
  exact (highstependret_derive _ _ (tdExstatus status_desc) (fun _ => LastSeen observed)
    Hstep X PreH10).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_spatial : _SemaphoreObtain_entail_wit_17_split_goal_spatial.
Proof.
LLM_pre_process ltac:(lia || int_auto).
cancel (InsideCritical sg observed).
sep_apply_r_atomic (derivable1_wand_elim1
  (store_int (&(task # "TaskDescriptor" ->ₛ "exstatus")) (tdExstatus status_desc))
  (os_inv sg observed)).
cancel.
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_17 : _SemaphoreObtain_entail_wit_17.
Proof.
aggressive_pre_process.
Goal_apply proof_of__SemaphoreObtain_entail_wit_17_split_goal_spatial.
Goal_apply proof_of__SemaphoreObtain_entail_wit_17_split_goal_2.
Qed.

Lemma proof_of__SemaphoreObtain_return_wit_2 : _SemaphoreObtain_return_wit_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after_wakeup.
  split_pure_spatial; [cancel | dump_pre_spatial; exact PreH5].
Qed.

Lemma proof_of__SemaphoreObtain_return_wit_4 : _SemaphoreObtain_return_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists (replace_semaphores
    (semaphore_set_value (semaphore_addr original)
      (semaphore_value original - 1) (os_semaphores held)) held).
  split_pure_spatial; [cancel |].
  dump_pre_spatial. rewrite PreH6 in PreH8. exact PreH8.
Qed.

Lemma proof_of__SemaphoreObtain_return_wit_5 : _SemaphoreObtain_return_wit_5.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists held.
  split_pure_spatial; [cancel | dump_pre_spatial; exact PreH8].
Qed.

Lemma proof_of__SemaphoreObtain_return_wit_6 : _SemaphoreObtain_return_wit_6.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial; [cancel |].
  dump_pre_spatial.
  assert (Hinvalid : semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER)).
  { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
  unfold abs_semaphore_obtain in PreH7 at 1.
  unfold if_else in PreH7.
  prog_nf in PreH7.
  apply safeExec_choice_l in PreH7.
  apply safeExec_testst_bind in PreH7; [exact PreH7|intros; exact Hinvalid].
Qed.

Lemma proof_of__SemaphoreObtain_return_wit_7 : _SemaphoreObtain_return_wit_7.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial; [cancel |].
  dump_pre_spatial.
  assert (Hinvalid : semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER)).
  { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
  unfold abs_semaphore_obtain in PreH4 at 1.
  unfold if_else in PreH4.
  prog_nf in PreH4.
  apply safeExec_choice_l in PreH4.
  apply safeExec_testst_bind in PreH4; [exact PreH4|intros; exact Hinvalid].
Qed.

Lemma proof_of__SemaphoreObtain_return_wit_8 : _SemaphoreObtain_return_wit_8.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial; [cancel |].
  dump_pre_spatial.
  assert (Hinvalid : semaphore_id_invalid id \/ (msec < 0 /\ msec <> KWAIT_FOREVER)).
  { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
  unfold abs_semaphore_obtain in PreH5 at 1.
  unfold if_else in PreH5.
  prog_nf in PreH5.
  apply safeExec_choice_l in PreH5.
  apply safeExec_testst_bind in PreH5; [exact PreH5|intros; exact Hinvalid].
Qed.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
Qed.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(assumption || lia || int_auto).
Qed.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold current_task_running.
  change (assignRunningTask (os_assign held) <> 0 /\
    exists d, task_desc_map (os_tasks (semaphore_clear_status task desc held))
      (assignRunningTask (os_assign held)) = Some d /\
      tsmStat (tdSchedMember d) = TSK_RUNNING).
  rewrite <- PreH16.
  split; [exact PreH23|].
  exists (set_task_desc_exstatus desc KOK). split.
  - cbn [semaphore_clear_status replace_task_desc_map os_tasks task_desc_map].
    unfold update_task_desc_map. destruct (Z.eq_dec task task); congruence.
  - exact PreH24.
Qed.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure : _SemaphoreObtain_partial_solve_wit_19_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply (proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1
      sg before X id msec held saved original desc wait_time task sem idnode
      PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10
      PreH11 PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19 PreH20
      PreH21 PreH22 PreH23 PreH24 PreH25 PreH26 PreH27 PreH28 PreH29 PreH30).
  - Goal_apply (proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2
      sg before X id msec held saved original desc wait_time task sem idnode
      PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10
      PreH11 PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19 PreH20
      PreH21 PreH22 PreH23 PreH24 PreH25 PreH26 PreH27 PreH28 PreH29 PreH30).
  - Goal_apply (proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3
      sg before X id msec held saved original desc wait_time task sem idnode
      PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10
      PreH11 PreH12 PreH13 PreH14 PreH15 PreH16 PreH17 PreH18 PreH19 PreH20
      PreH21 PreH22 PreH23 PreH24 PreH25 PreH26 PreH27 PreH28 PreH29 PreH30).
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_1_split_goal_spatial : _SemaphoreObtain_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_1 : _SemaphoreObtain_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply (proof_of__SemaphoreObtain_which_implies_wit_1_split_goal_spatial sg before msec PreH1 PreH2).
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_2_split_goal_spatial : _SemaphoreObtain_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_2 : _SemaphoreObtain_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  Goal_apply (proof_of__SemaphoreObtain_which_implies_wit_2_split_goal_spatial sg before msec).
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_3_split_goal_spatial : _SemaphoreObtain_which_implies_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with |- _ |-- _ ** ?W => remember W as R eqn:HR end.
  unfold os_inv at 1, semaphore_inv at 1. Intros.
  match goal with H : semaphore_context _ |- _ => pose proof H as Hctx; destruct H as [Hp [_ [_ [_ [_ Hl]]]]] end.
  rewrite Hp. cancel.
  subst R. apply_sepcon_adjoint.
  unfold os_inv, semaphore_inv. rewrite Hp.
  split_pure_spatial; [sepcon_assoc_change; repeat progress cancel | split_pures; dump_pre_spatial; tauto].
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_3 : _SemaphoreObtain_which_implies_wit_3.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreObtain_which_implies_wit_3_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_4 : _SemaphoreObtain_which_implies_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst sem.
  assert (Hfresh : forall wait l x px y py p v,
    dllseg (store_semaphore wait) x px y py (map semaphore_link_node l) **
    &(p # "Semaphore" ->ₛ "value") # UShort |-> v |--
    “ ~ In p (map semaphore_addr l) ”).
  { clear. intros wait l. induction l as [|a l IH]; intros x px y py p v.
    - cbn [map]. dump_pre_spatial. simpl. tauto.
    - cbn [map dllseg]. Intros z.
      destruct (Z.eq_dec p (semaphore_addr a)) as [Heq|Hneq].
      + unfold store_semaphore. Intros. rewrite Heq.
        let q := constr:(semaphore_addr a) in
        sep_apply_l_atomic (store_ushort_undef_store_ushort (&(q # "Semaphore" ->ₛ "value")) (semaphore_value a)).
        let q := constr:(semaphore_addr a) in
        sep_apply_l_atomic (store_ushort_undef_store_ushort (&(q # "Semaphore" ->ₛ "value")) v).
        let q := constr:(semaphore_addr a) in
        sep_apply_l_atomic (undef_store_int_exclusive 2 2 (&(q # "Semaphore" ->ₛ "value")) ltac:(lia)).
        Intros_p Hbad. contradiction.
      + change (store_semaphore wait x a **
          (&(x # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> px **
          (&(x # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> z **
          (dllseg (store_semaphore wait) z x y py (map semaphore_link_node l) **
          &(p # "Semaphore" ->ₛ "value") # UShort |-> v))) |--
          “ ~ In p (semaphore_addr a :: map semaphore_addr l) ”).
        sep_apply (IH z x y py p v). Intros_p Htail. dump_pre_spatial. simpl. intuition congruence. }
  assert (Hinfo : forall wait l x px y py,
    dllseg (store_semaphore wait) x px y py (map semaphore_link_node l) |--
    “ NoDup (map semaphore_addr l) /\ Forall (fun s => 0 <= semaphore_value s <= 65535) l ”).
  { intros wait l. induction l as [|a l IH]; intros x px y py.
    - cbn [map]. dump_pre_spatial. split; constructor.
    - cbn [map]. unfold dllseg at 1. fold (@dllseg SemaphoreAbs).
      cbn [semaphore_link_node getPtr getData]. Intros z.
      unfold store_semaphore at 1. Intros.
      fold (@dllseg SemaphoreAbs (store_semaphore wait)).
      prop_apply_p (IH z x y py). Intros_p Htail.
      let p := constr:(semaphore_addr a) in
      prop_apply_p (store_ushort_range (&(p # "Semaphore" ->ₛ "value")) (semaphore_value a)).
      Intros_p Hvalue.
      sep_apply_l_atomic (Hfresh wait l z x y py (semaphore_addr a) (semaphore_value a)). Intros_p Hnot.
      dump_pre_spatial. destruct Htail as [Hnd Hvals].
      split; constructor; assumption. }
  assert (Hosinfo : forall sg0 st, os_inv sg0 st |--
    “ NoDup (map semaphore_addr (os_semaphores st)) /\
      Forall (fun s => 0 <= semaphore_value s <= 65535) (os_semaphores st) ”).
  { intros sg0 st. unfold os_inv, semaphore_inv. Intros.
    unfold store_dll. Intros h pt.
    prop_apply_p (Hinfo (pure_suspend_sched_link (task_desc_map (os_tasks st))) (os_semaphores st)
      h (semaphore_list_head (os_semaphore_stable sg0)) (semaphore_list_head (os_semaphore_stable sg0)) pt).
    Intros. dump_pre_spatial. assumption. }
  assert (Hcut : forall (A:Type) (storeA:Z -> A -> Assertion) head prefix suffix ptr (data newdata:A),
    store_dll storeA head (prefix ++ Build_DL_Node data ptr :: suffix)
    |-- storeA ptr data **
      (storeA ptr newdata -* store_dll storeA head (prefix ++ Build_DL_Node newdata ptr :: suffix))).
  { clear. intros A storeA head prefix suffix ptr data newdata.
    remember (storeA ptr newdata -* store_dll storeA head (prefix ++ Build_DL_Node newdata ptr :: suffix)) as W eqn:HW.
    unfold store_dll at 1. Intros hd pt.
    sep_apply_l_atomic (@dllseg_split A storeA hd head head pt prefix (Build_DL_Node data ptr :: suffix)).
    Intros cut beforeptr.
    cbn [dllseg]. Intros nxt. subst cut.
    fold (@dllseg A storeA).
    sepcon_assoc_change.
    cancel (storeA ptr data). subst W. apply_sepcon_adjoint.
    unfold store_dll at 1. Exists hd pt.
    split_pure_spatial.
    - cbn [getPtr getData].
      change ((&(ptr # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> beforeptr **
        (&(ptr # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> nxt **
        (dllseg storeA nxt ptr head pt suffix **
        (&(head # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> pt **
        (&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> hd **
        dllseg storeA hd head ptr beforeptr prefix))))) ** storeA ptr newdata
        |-- &(head # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> pt **
            &(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> hd **
            dllseg storeA hd head head pt (prefix ++ Build_DL_Node newdata ptr :: suffix)).
      sep_apply_l_atomic (dllseg_head_insert A storeA beforeptr ptr nxt head pt newdata suffix).
      sep_apply_l_atomic (@dllseg_concat A storeA hd head ptr beforeptr head pt prefix (Build_DL_Node newdata ptr :: suffix)).
      sepcon_assoc_change; cancel.
    - dump_pre_spatial.
      destruct H as [Hhead [Hpt [Hhd Hnodes]]].
      repeat split; try assumption.
      unfold dll_nodes_nonzero in *. rewrite Forall_app in *.
      destruct Hnodes as [Hp Hs]. split; [exact Hp|]. inversion Hs; subst. constructor; assumption.
  }

  assert (Hsemvalue : forall wait sg pre obj post value,
    semaphore_inv wait sg (pre ++ obj::post) |--
      &(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> semaphore_value obj **
      (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> value -*
       semaphore_inv wait sg (pre ++ {| semaphore_addr:=semaphore_addr obj; semaphore_id:=semaphore_id obj;
          semaphore_value:=value; semaphore_pending_addrs:=semaphore_pending_addrs obj |}::post))).
  { clear - Hcut. intros wait sg pre obj post value.
    set (newobj := {| semaphore_addr:=semaphore_addr obj; semaphore_id:=semaphore_id obj;
          semaphore_value:=value; semaphore_pending_addrs:=semaphore_pending_addrs obj |}).
    assert (Hmanager : semaphore_manager (pre ++ newobj::post) = semaphore_manager (pre ++ obj::post)).
    { unfold semaphore_manager. f_equal.
      - rewrite !map_app. cbn [map newobj semaphore_id]. reflexivity.
      - apply map_ext. intro k. rewrite !filter_app, !map_app.
        cbn [filter newobj semaphore_id]. destruct (Z.eqb (semaphore_id obj mod 16) (Z.of_nat k));
          cbn [map semaphore_idnode newobj semaphore_id semaphore_addr]; reflexivity. }
    remember (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> value -*
       semaphore_inv wait sg (pre ++ newobj::post)) as W eqn:HW.
    unfold semaphore_inv at 1. Intros_p Hcontext.
    rewrite map_app. cbn [map].
    sep_apply_l_atomic (Hcut SemaphoreAbs (store_semaphore wait) (semaphore_list_head sg)
      (map semaphore_link_node pre) (map semaphore_link_node post)
      (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "link")) obj newobj).
    unfold store_semaphore at 1. Intros_p Hobj.
    cancel (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> semaphore_value obj).
    subst W. apply_sepcon_adjoint.
    unfold semaphore_inv at 1. rewrite Hmanager.
    split_pure_spatial.
    - cancel (store_idmanager (semaphore_manager_stable sg) (semaphore_manager (pre ++ obj::post)) (semaphore_manager_ptr sg)).
      rewrite map_app. cbn [map semaphore_link_node newobj semaphore_addr].
      sep_apply_r_atomic (derivable1_wand_elim1
        (store_semaphore wait (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "link")) newobj)
        (store_dll (store_semaphore wait) (semaphore_list_head sg)
          (map semaphore_link_node pre ++ Build_DL_Node newobj (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "link")) :: map semaphore_link_node post))).
      cancel (store_semaphore wait (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "link")) newobj -*
        store_dll (store_semaphore wait) (semaphore_list_head sg)
          (map semaphore_link_node pre ++ Build_DL_Node newobj (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "link")) :: map semaphore_link_node post)).
      unfold store_semaphore. cbn [newobj semaphore_addr semaphore_value semaphore_pending_addrs].
      split_pure_spatial; [sepcon_assoc_change; cancel|dump_pre_spatial; exact Hobj].
    - dump_pre_spatial; exact Hcontext. }
  assert (Hglobal : forall sg st pre obj post value,
    os_semaphores st = pre ++ obj::post ->
    os_inv sg st |--
      &(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> semaphore_value obj **
      (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> value -*
       os_inv sg (replace_semaphores (pre ++ {| semaphore_addr:=semaphore_addr obj; semaphore_id:=semaphore_id obj;
          semaphore_value:=value; semaphore_pending_addrs:=semaphore_pending_addrs obj |}::post) st))).
  { clear - Hsemvalue. intros sg st pre obj post value Hss.
    set (newobj := {| semaphore_addr:=semaphore_addr obj; semaphore_id:=semaphore_id obj;
          semaphore_value:=value; semaphore_pending_addrs:=semaphore_pending_addrs obj |}).
    set (after := replace_semaphores (pre ++ newobj::post) st).
    assert (Howners : os_sched_owners after = os_sched_owners st).
    { unfold os_sched_owners, after, replace_semaphores. cbn. rewrite Hss.
      unfold semaphore_waiters. rewrite !map_app. cbn [map newobj semaphore_pending_addrs]. reflexivity. }
    assert (Hsvc : forall entry slot, service_slot_wf st entry slot -> service_slot_wf after entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *. destruct (service_phase slot); try assumption.
      destruct Hs as [d Hd]. exists d. destruct Hd; constructor; assumption. }
    assert (Hworld : os_world_wf sg st -> os_world_wf sg after).
    { intro Hw. constructor.
      - exact (os_wf_context sg st Hw).
      - apply Hsvc. exact (os_wf_recycler sg st Hw).
      - change (Forall (service_slot_wf after (os_idle_entry sg)) (os_idle st)).
        apply Forall_forall. intros slot Hin. apply Hsvc.
        pose proof (os_wf_idle sg st Hw) as Hi. rewrite Forall_forall in Hi. apply Hi; exact Hin.
      - rewrite Howners. exact (os_wf_sched_nodup sg st Hw).
      - intro t. rewrite Howners. exact (os_wf_sched_domain sg st Hw t). }
    assert (Hqueues : dataqueue_inv (pre ++ obj::post) (os_dataqueues st) |-- dataqueue_inv (pre ++ newobj::post) (os_dataqueues st)).
    { unfold dataqueue_inv. Intros_p Hq.
      split_pure_spatial; [cancel|]. dump_pre_spatial. intros p q Hmap.
      destruct (Hq p q Hmap) as [Hr [Hb Hd]]. split; [exact Hr|].
      assert (Hmove : forall id, (exists s, In s (pre ++ obj::post) /\ semaphore_id s = id) ->
          exists s, In s (pre ++ newobj::post) /\ semaphore_id s = id).
      { intros id [s [Hs Hid]]. apply in_app_iff in Hs. destruct Hs as [Hs|[Hs|Hs]].
        - exists s. split; [apply in_or_app;left;exact Hs|exact Hid].
        - subst s. exists newobj. split; [apply in_or_app;right;left;reflexivity|exact Hid].
        - exists s. split; [apply in_or_app;right;right;exact Hs|exact Hid]. }
      split; apply Hmove; assumption. }
    match goal with |- _ |-- _ ** ?R => remember R as W eqn:HW end.
    unfold os_inv at 1. Intros_p Hw.
    unfold task_inv at 1. Intros_p Htask.
    assert (Htaskafter : task_world_wf after).
    { destruct Htask; constructor; assumption. }
    rewrite Hss.
    sep_apply_l_atomic (Hsemvalue (pure_suspend_sched_link (task_desc_map (os_tasks st))) (os_semaphore_stable sg) pre obj post value).
    cancel (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> semaphore_value obj).
    subst W. apply_sepcon_adjoint.
    fold newobj.
    sep_apply_l_atomic (derivable1_wand_elim2
      (&(((semaphore_addr obj)) # "Semaphore" ->ₛ "value") # UShort |-> value)
      (semaphore_inv (pure_suspend_sched_link (task_desc_map (os_tasks st))) (os_semaphore_stable sg) (pre ++ newobj::post))).
    sep_apply_l_atomic Hqueues.
    unfold os_inv, task_inv. unfold after, replace_semaphores.
    cbn [os_tasks os_semaphores os_dataqueues os_recycle os_idle os_isr os_mutexes os_events zombie_queue].
    fold after.
    change (tick_inv sg after) with (tick_inv sg st).
    change (delay_inv sg after) with (delay_inv sg st).
    change (assign_inv sg after) with (assign_inv sg st).
    change (exstatus_inv sg after) with (exstatus_inv sg st).
    split_pure_spatial.
    - sepcon_assoc_change; repeat progress cancel.
      match goal with |- ?P |-- _ => change (P |-- P) end. cancel.
    - split_pures; dump_pre_spatial; first [exact Htaskafter | apply Hworld; exact Hw]. }
  prop_apply_p (Hosinfo sg held). Intros_p Hinfoheld.
  destruct Hinfoheld as [Hnd Hvals].
  pose proof (proj1 (Forall_forall _ _) Hvals original PreH1) as Hv.
  destruct (in_split original (os_semaphores held) PreH1) as [pre [post Hss]].
  destruct (Z.eq_dec (semaphore_value original) 0) as [Hz|Hnz].
  - Left.
    assert (Heqobj : {| semaphore_addr:=semaphore_addr original; semaphore_id:=semaphore_id original;
       semaphore_value:=0; semaphore_pending_addrs:=semaphore_pending_addrs original |}=original).
    { destruct original; cbn in *; subst; reflexivity. }
    assert (Heqstate : replace_semaphores (pre ++ {| semaphore_addr:=semaphore_addr original; semaphore_id:=semaphore_id original;
       semaphore_value:=0; semaphore_pending_addrs:=semaphore_pending_addrs original |}::post) held = held).
    { rewrite Heqobj, <-Hss. destruct held; reflexivity. }
    pose proof (Hglobal sg held pre original post 0 Hss) as Hview.
    rewrite Heqstate, Hz in Hview.
    split_pure_spatial; [exact Hview|split_pures; dump_pre_spatial; auto].
  - Right.
    assert (Hnot : ~ In (semaphore_addr original) (map semaphore_addr pre ++ map semaphore_addr post)).
    { rewrite Hss, map_app in Hnd. cbn [map] in Hnd. exact (NoDup_remove_2 _ _ _ Hnd). }
    assert (Hident : forall xs, ~ In (semaphore_addr original) (map semaphore_addr xs) ->
      semaphore_set_value (semaphore_addr original) (semaphore_value original-1) xs = xs).
    { intros xs Hnotin. unfold semaphore_set_value. rewrite <- (map_id xs) at 2. apply map_ext_in. intros a Hin.
      destruct (Z.eq_dec (semaphore_addr a) (semaphore_addr original)); [exfalso;apply Hnotin;rewrite <- e;apply in_map;exact Hin|reflexivity]. }
    assert (Hset : semaphore_set_value (semaphore_addr original) (semaphore_value original-1) (os_semaphores held) =
       pre ++ {| semaphore_addr:=semaphore_addr original; semaphore_id:=semaphore_id original;
        semaphore_value:=semaphore_value original-1; semaphore_pending_addrs:=semaphore_pending_addrs original |}::post).
    { rewrite Hss. unfold semaphore_set_value at 1. rewrite map_app. cbn [map].
      destruct (Z.eq_dec (semaphore_addr original) (semaphore_addr original)); [|contradiction].
      fold (semaphore_set_value (semaphore_addr original) (semaphore_value original-1) pre).
      fold (semaphore_set_value (semaphore_addr original) (semaphore_value original-1) post).
      rewrite !Hident; [reflexivity|intro Hi;apply Hnot;apply in_or_app;right;exact Hi|intro Hi;apply Hnot;apply in_or_app;left;exact Hi]. }
    rewrite Hset.
    split_pure_spatial.
    + exact (Hglobal sg held pre original post (semaphore_value original-1) Hss).
    + split_pures; dump_pre_spatial. all: cbn in Hv; intuition lia.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_6_split_goal_spatial : _SemaphoreObtain_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst sem_value. apply derivable1_wand_elim2.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_6 : _SemaphoreObtain_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreObtain_which_implies_wit_6_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_7_split_goal_spatial : _SemaphoreObtain_which_implies_wit_7_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv. Intros_p Hworld.
  assert (Hassign : assign_ptr (os_assign_stable sg) = &("Assign")).
  { pose proof (os_wf_context _ _ Hworld) as Hctx.
    unfold os_global_context, assign_context in Hctx; tauto. }
  unfold assign_inv. Intros_p Hawf. rewrite Hassign.
  csimpl. cancel (store_ptr (&(&("Assign") ->ₛ "os_running_task")) (assignRunningTask (os_assign held))). apply_sepcon_adjoint.
  split_pure_spatial; [repeat progress cancel|].
  split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_7 : _SemaphoreObtain_which_implies_wit_7.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreObtain_which_implies_wit_7_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_8_split_goal_spatial : _SemaphoreObtain_which_implies_wit_8_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_r_atomic (derivable1_wand_elim1
    (store_ptr (&(&("Assign") ->ₛ "os_running_task")) task)
    (os_inv sg held)).
  cancel.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_8 : _SemaphoreObtain_which_implies_wit_8.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreObtain_which_implies_wit_8_split_goal_spatial.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_10_split_goal_1 : _SemaphoreObtain_which_implies_wit_10_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_10 : _SemaphoreObtain_which_implies_wit_10.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply os_inv_delay_window.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_11 : _SemaphoreObtain_which_implies_wit_11.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hseg : forall ns x px y py n, In n ns ->
    dllseg store_idnode x px y py (idnodes_to_dll ns) |--
    store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) **
    (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) -*
      dllseg store_idnode x px y py (idnodes_to_dll ns))).
  { induction ns as [|a ns IH]; intros x px y py n Hin; [contradiction|].
    remember (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) -*
      dllseg store_idnode x px y py (idnodes_to_dll (a::ns))) as W eqn:HW.
    cbn [idnodes_to_dll map idnode_to_dll getData getPtr dllseg]. Intros z.
    fold (dllseg store_idnode z x y py (idnodes_to_dll ns)).
    destruct Hin as [Heq|Hin].
    - subst n. unfold store_idnode at 1. Intros.
      cancel (store_ushort (&(((idnode_addr a)) # "IdNode" ->ₛ "id")) (idnode_id a)).
      subst W. apply_sepcon_adjoint.
      cbn [idnodes_to_dll map idnode_to_dll getData getPtr dllseg]. Exists z.
      unfold store_idnode. split_pure_spatial; [sepcon_assoc_change; cancel | split_pures; dump_pre_spatial; tauto].
      all: cbn [idnode_to_dll getData getPtr]; cancel.
    - sep_apply_l_atomic (IH z x y py n Hin).
      cancel (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n)).
      subst W. apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim1
        (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n))
        (dllseg store_idnode z x y py (idnodes_to_dll ns))).
      cbn [idnodes_to_dll map idnode_to_dll getData getPtr dllseg]. Exists z.
      split_pure_spatial; [sepcon_assoc_change; cancel | split_pures; dump_pre_spatial; assumption].
      change (dllseg store_idnode z x y py (idnodes_to_dll ns) |-- dllseg store_idnode z x y py (idnodes_to_dll ns)). cancel.
  }
  assert (Hnodes : forall ns h n, In n ns ->
    store_idnodes h ns |--
    store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) **
    (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) -* store_idnodes h ns)).
  { intros ns h n Hin.
    remember (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) -* store_idnodes h ns) as W eqn:HW.
    unfold store_idnodes, store_dll at 1. Intros hd pt.
    sep_apply_l_atomic (Hseg ns hd h h pt n Hin).
    cancel (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n)).
    subst W. apply_sepcon_adjoint.
    sep_apply_l_atomic (derivable1_wand_elim1
      (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n))
      (dllseg store_idnode hd h h pt (idnodes_to_dll ns))).
    unfold store_idnodes, store_dll. Exists hd pt.
    split_pure_spatial; [sepcon_assoc_change; cancel | split_pures; dump_pre_spatial; assumption].
  }
  assert (Hbucket : forall ns h n, In n ns ->
    store_idbucket h ns |--
    store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) **
    (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) -* store_idbucket h ns)).
  { intros ns h n Hin. destruct ns as [|a ns]; [contradiction|].
    cbn [store_idbucket]. apply Hnodes. exact Hin. }
  assert (Hbuckets : forall bs ht idx n, In n (List.concat bs) ->
    store_idbucket_list ht idx bs |--
    store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) **
    (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) -* store_idbucket_list ht idx bs)).
  { induction bs as [|b bs IH]; intros ht idx n Hin; [contradiction|].
    remember (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n) -* store_idbucket_list ht idx (b::bs)) as W eqn:HW.
    cbn [store_idbucket_list]. cbn [List.concat] in Hin. apply in_app_iff in Hin.
    destruct Hin as [Hin|Hin].
    - sep_apply_l_atomic (Hbucket b (ht + idx * sizeof("SysDoubleLinklistNode")) n Hin).
      cancel (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n)).
      subst W. apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim1
        (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n))
        (store_idbucket (ht + idx * sizeof("SysDoubleLinklistNode")) b)).
      cbn [store_idbucket_list]. sepcon_assoc_change. cancel.
    - sep_apply_l_atomic (IH ht (idx+1) n Hin).
      cancel (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n)).
      subst W. apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim1
        (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n))
        (store_idbucket_list ht (idx+1) bs)).
      cbn [store_idbucket_list]. sepcon_assoc_change. cancel.
  }
  assert (Hindexed : forall off bs start n,
    idbuckets_index_ok off start bs -> In n (List.concat bs) ->
    0 <= idnode_id n mod off - start < Zlength bs /\
    In n (Znth (idnode_id n mod off - start) bs nil)).
  { intros off bs; induction bs as [|b bs IH]; intros start n Hidx Hin; [contradiction|].
    cbn [idbuckets_index_ok] in Hidx. destruct Hidx as [Hb Hbs].
    cbn [List.concat] in Hin. apply in_app_iff in Hin. destruct Hin as [Hin|Hin].
    - apply Forall_forall with (x:=n) in Hb; [|exact Hin].
      rewrite Hb, Z.sub_diag. split.
      + rewrite Zlength_cons. pose proof (Zlength_nonneg bs); lia.
      + exact Hin.
    - specialize (IH (start+1) n Hbs Hin). destruct IH as [Hrange Hmem].
      split.
      + rewrite Zlength_cons. lia.
      + rewrite Znth_cons by lia.
        replace (idnode_id n mod off - start - 1) with (idnode_id n mod off - (start+1)) by lia. exact Hmem.
  }
  unfold os_inv at 1. unfold task_inv at 1. unfold store_idmanager at 1. Intros.
  assert (Ht : In task (task_ptr_list (os_tasks suspended))) by (eapply task_wf_map_present; eauto).
  assert (Hnodeaddr : In (&(task # "TaskDescriptor" ->ₛ "id")) (map idnode_addr (task_id_nodes suspended))).
  { eapply Permutation_in.
    - apply Permutation_sym. exact (task_wf_id_nodes suspended H0).
    - apply in_map_iff. exists task. split; [reflexivity|exact Ht]. }
  apply in_map_iff in Hnodeaddr. destruct Hnodeaddr as [n [Haddrn Hinn]].
  unfold task_id_nodes in Hinn.
  pose proof H1 as Hbok.
  destruct Hbok as [Hoff [Hlen [Hids [Hnodesok [Hindices Hperm]]]]].
  pose proof (Hindexed _ _ 0 n Hindices Hinn) as [_ Hmember].
  rewrite Z.sub_0_r in Hmember.
  assert (Hidin : In (idnode_id n) (idlist (task_idmanager_abs (os_tasks suspended)))).
  { eapply Permutation_in; [exact Hperm|]. unfold idnode_ids. apply in_map. exact Hinn. }
  assert (Hidrange : 0 <= idnode_id n < idmax (task_stable_ids (os_task_stable sg))).
  { pose proof (proj1 Hids) as Hrange. apply Forall_forall with (x:=idnode_id n) in Hrange; [exact Hrange|exact Hidin]. }
  assert (Hquery : get_task_with_idnode_success sg suspended (idnode_id n) task).
  { unfold get_task_with_idnode_success. split; [exact Hidrange|]. split.
    - apply id_in_ids_true_iff. exact Hidin.
    - exists (idnode_addr n). split; [exact Haddrn|]. split; [|exact Ht].
      destruct n; exact Hmember. }
  assert (Haddr : &(((idnode_addr n)) # "IdNode" ->ₛ "id") = &(task # "TaskDescriptor" ->ₛ "id" .ₛ "id")).
  { rewrite Haddrn. csimpl. reflexivity. }
  unfold store_idbuckets.
  sep_apply_l_atomic (Hbuckets (idbuckets (task_idmanager_abs (os_tasks suspended))) (htable (task_stable_ids (os_task_stable sg))) 0 n Hinn).
  prop_apply_p (valid_store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n)). Intros.
  Exists (idnode_id n). split_pure_spatial.
  - rewrite <- Haddr.
    cancel (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n)).
    apply_sepcon_adjoint.
    sep_apply_l_atomic (derivable1_wand_elim1
      (store_ushort (&(((idnode_addr n)) # "IdNode" ->ₛ "id")) (idnode_id n))
      (store_idbucket_list (htable (task_stable_ids (os_task_stable sg))) 0
        (idbuckets (task_idmanager_abs (os_tasks suspended))))).
    unfold os_inv, task_inv, store_idmanager, store_idbuckets.
    split_pure_spatial; [sepcon_assoc_change; cancel | split_pures; dump_pre_spatial; assumption].
  - split_pures; dump_pre_spatial; try assumption; try reflexivity; lia.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_12_split_goal_spatial : _SemaphoreObtain_which_implies_wit_12_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (derivable1_wand_elim1 (store_ushort (&(task # "TaskDescriptor" ->ₛ "id" .ₛ "id")) rollback_id) (os_inv sg suspended)).
  cancel.
Qed.

Lemma proof_of__SemaphoreObtain_which_implies_wit_12 : _SemaphoreObtain_which_implies_wit_12.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__SemaphoreObtain_which_implies_wit_12_split_goal_spatial.
Qed.

