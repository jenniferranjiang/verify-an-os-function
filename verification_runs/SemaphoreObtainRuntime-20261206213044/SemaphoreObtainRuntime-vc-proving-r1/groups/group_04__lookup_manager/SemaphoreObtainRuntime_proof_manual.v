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
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_2 : _SemaphoreObtain_entail_wit_1_1_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_3 : _SemaphoreObtain_entail_wit_1_1_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_4 : _SemaphoreObtain_entail_wit_1_1_split_goal_4.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1 : _SemaphoreObtain_entail_wit_1_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_1 : _SemaphoreObtain_entail_wit_1_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_2 : _SemaphoreObtain_entail_wit_1_2_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_3 : _SemaphoreObtain_entail_wit_1_2_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_4 : _SemaphoreObtain_entail_wit_1_2_split_goal_4.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2 : _SemaphoreObtain_entail_wit_1_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_1 : _SemaphoreObtain_entail_wit_1_3_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_2 : _SemaphoreObtain_entail_wit_1_3_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_3 : _SemaphoreObtain_entail_wit_1_3_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_4 : _SemaphoreObtain_entail_wit_1_3_split_goal_4.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3 : _SemaphoreObtain_entail_wit_1_3.
Proof. Admitted.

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
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_2 : _SemaphoreObtain_entail_wit_5_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_spatial : _SemaphoreObtain_entail_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_5 : _SemaphoreObtain_entail_wit_5.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_6_split_goal_1 : _SemaphoreObtain_entail_wit_6_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_6_split_goal_2 : _SemaphoreObtain_entail_wit_6_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_6 : _SemaphoreObtain_entail_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_7 : _SemaphoreObtain_entail_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_8 : _SemaphoreObtain_entail_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_1 : _SemaphoreObtain_entail_wit_9_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_2 : _SemaphoreObtain_entail_wit_9_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_spatial : _SemaphoreObtain_entail_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_9 : _SemaphoreObtain_entail_wit_9.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_10 : _SemaphoreObtain_entail_wit_10.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_11_1 : _SemaphoreObtain_entail_wit_11_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_11_2 : _SemaphoreObtain_entail_wit_11_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_1 : _SemaphoreObtain_entail_wit_12_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_spatial : _SemaphoreObtain_entail_wit_12_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1 : _SemaphoreObtain_entail_wit_12_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_1 : _SemaphoreObtain_entail_wit_12_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_spatial : _SemaphoreObtain_entail_wit_12_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2 : _SemaphoreObtain_entail_wit_12_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_13_1 : _SemaphoreObtain_entail_wit_13_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_13_2 : _SemaphoreObtain_entail_wit_13_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_14_1 : _SemaphoreObtain_entail_wit_14_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_14_2 : _SemaphoreObtain_entail_wit_14_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_14_3 : _SemaphoreObtain_entail_wit_14_3.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_14_4 : _SemaphoreObtain_entail_wit_14_4.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_15 : _SemaphoreObtain_entail_wit_15.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_16 : _SemaphoreObtain_entail_wit_16.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_1 : _SemaphoreObtain_entail_wit_17_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_2 : _SemaphoreObtain_entail_wit_17_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_spatial : _SemaphoreObtain_entail_wit_17_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_17 : _SemaphoreObtain_entail_wit_17.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_2 : _SemaphoreObtain_return_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_4 : _SemaphoreObtain_return_wit_4.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_5 : _SemaphoreObtain_return_wit_5.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_6 : _SemaphoreObtain_return_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_7 : _SemaphoreObtain_return_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_8 : _SemaphoreObtain_return_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure : _SemaphoreObtain_partial_solve_wit_19_pure.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_1_split_goal_spatial : _SemaphoreObtain_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_1 : _SemaphoreObtain_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_2_split_goal_spatial : _SemaphoreObtain_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_2 : _SemaphoreObtain_which_implies_wit_2.
Proof. Admitted.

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
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_6_split_goal_spatial : _SemaphoreObtain_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_6 : _SemaphoreObtain_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_7_split_goal_spatial : _SemaphoreObtain_which_implies_wit_7_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_7 : _SemaphoreObtain_which_implies_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_8_split_goal_spatial : _SemaphoreObtain_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_8 : _SemaphoreObtain_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_10_split_goal_1 : _SemaphoreObtain_which_implies_wit_10_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_10 : _SemaphoreObtain_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_11 : _SemaphoreObtain_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_12_split_goal_spatial : _SemaphoreObtain_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_12 : _SemaphoreObtain_which_implies_wit_12.
Proof. Admitted.

