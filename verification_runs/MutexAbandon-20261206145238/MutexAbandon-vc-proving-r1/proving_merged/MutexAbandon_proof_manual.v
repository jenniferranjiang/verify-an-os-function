From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexAbandon_goal.
From CRTOS_Verify.VC.mutex Require Import MutexAbandon_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
Require Import CRTOS_Verify.VC.mutex.MutexAbandon_lib.
Local Open Scope sac.

Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc : _MutexAbandon_entail_wit_1_nonnull_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_2_null_split_goal_1 : _MutexAbandon_entail_wit_2_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_entail_wit_2_null : _MutexAbandon_entail_wit_2_null.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_entail_wit_2_null_split_goal_1.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_3_nonnull_oc : _MutexAbandon_entail_wit_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try solve [assumption | reflexivity].
    destruct PreH1 as [states [Hseen Hsafe]].
    unfold monadesafe_lib.safe, MonadErrHoare.weakestpre in Hsafe.
    destruct Hsafe as [_ Hret].
    specialize (Hret retval states ltac:(split; reflexivity)).
    destruct Hret as [states' [Heq Hafter]].
    subst states'. exists states; split; assumption.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_4_nonnull_oc : _MutexAbandon_entail_wit_4_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_abandon_after_get in PreH6.
  prog_nf in PreH6.
  pose proof (monadesafe_lib.safeExec_assertS_seq _ _ _ _ PreH6) as
    (states & [Hentry Hseen] & Hcont).
  unfold LastSeen in Hseen.
  unfold mutex_runtime_entry in Hentry.
  specialize (Hentry current (proj2 (Hseen current) PreH1) PreH2).
  prop_apply_p Hentry.
  Intros_p Hpresent.
  destruct Hpresent as [[original Hfind] _].
  Exists current original.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption.
    remember (os_mutexes current) as objects in Hfind.
    clear Heqobjects.
    induction objects as [|m rest IH]; simpl in Hfind; [discriminate |].
    destruct (Z.eq_dec (mutex_addr m) mutex) as [Heq|Hneq].
    + inversion Hfind; subst; reflexivity.
    + apply IH; exact Hfind.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold mutex_abandon_after_get in PreH10 at 1.
  destruct PreH10 as [states [Hseen Hwp]].
  unfold safe in Hwp. rewrite MonadErrHoare.wp_bind, MonadErrHoare.wp_assertS in Hwp.
  destruct Hwp as [_ Hwp].
  apply (proj1 (MonadErrHoare.wp_bind (task_atomic_cmd (mutex_abandon_locked mutex cached))
    (fun outcome => IF (snd outcome = true)
       (abs_ktask_assign ;; ret (fst outcome)) (ret (fst outcome))) X states)) in Hwp.
  exists (Crtos_RTrans (mutex_task_status cached (-KERROR) held)).
  split; [unfold LastSeen; reflexivity|].
  unfold safe.
  assert (Hnrm : (task_atomic_cmd (mutex_abandon_locked mutex cached)).(MonadErr.nrm)
       states (-KERROR, false) (Crtos_RTrans (mutex_task_status cached (-KERROR) held))).
  { apply (task_atomic_cmd_intro _ _ held).
    - apply Hseen; exact PreH6.
    - exact PreH7.
    - cbn [mutex_abandon_locked MonadErr.nrm fst snd].
      exists original; split; [exact PreH8|]. left; repeat split; auto. }
  pose proof (MonadErrHoare.wp_spec _ _ _ _ Hnrm _ Hwp) as Hstep.
  cbn [fst snd] in Hstep.
  exact (proj2 (MonadErrHoare.wp_progequiv _
    _ X (if_pure_cond_false (false = true)
      (abs_ktask_assign ;; ret (-KERROR)) (ret (-KERROR)) ltac:(discriminate))
    (Crtos_RTrans (mutex_task_status cached (-KERROR) held))) Hstep).
Qed.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold KERROR in *.
  cancel (InsideCritical sg held).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc : _MutexAbandon_entail_wit_5_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply (proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial sg before X mutex seen cached held original resched desc PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10).
  - Goal_apply (proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2 sg before X mutex seen cached held original resched desc PreH1 PreH2 PreH3 PreH4 PreH5 PreH6 PreH7 PreH8 PreH9 PreH10).
Qed.

Lemma proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc : _MutexAbandon_entail_wit_6_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after. split_pure_spatial.
  - subst mutex. cancel.
  - split_pures; dump_pre_spatial; try reflexivity; try exact I.
    eapply schedule__wake_transition; try eassumption.
    apply (wake_step__wake_transition mutex cached held original waiter rest desc after); try assumption.
    unfold mutex_pending_head. rewrite <- PreH18. exact PreH2.
Qed.

Lemma proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc : _MutexAbandon_entail_wit_6_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  Exists (mutex_abandon_write (mutex_addr original) (unsigned_last_nbits (mutex_value original + 1) 16) 0 0 255 held).
  split_pure_spatial.
  - sepcon_right_assoc.
    match goal with
    | |- context [wand ?P ?Q] =>
      sep_apply_r_atomic (derivable1_wand_elim2 P Q)
    end.
    sepcon_right_assoc; cancel.
  - split_pures; dump_pre_spatial; try lia; try exact I.
    eapply safe_noschedule__empty_or_recursive; [eassumption|eassumption|eassumption|].
    exists original. split; [assumption|].
    right. split; [congruence|]. split; [reflexivity|].
    right. split; [assumption|].
    left. split; [assumption|]. split; [reflexivity|].
    unfold mutex_abandon_write, mutex_runtime_write.
    f_equal.
    eapply runtime_fields_agree__empty_or_recursive; [eassumption|reflexivity].
Qed.

Lemma proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc : _MutexAbandon_entail_wit_6_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  Exists (mutex_abandon_write (mutex_addr original) (mutex_value original) (unsigned_last_nbits (mutex_recursive_count original - 1) 8) (mutex_holder original) (mutex_original_priority original) held).
  split_pure_spatial.
  - sepcon_right_assoc.
    match goal with
    | |- context [wand ?P ?Q] =>
      sep_apply_r_atomic (derivable1_wand_elim2 P Q)
    end.
    sepcon_right_assoc; cancel.
  - split_pures; dump_pre_spatial; try lia; try exact I.
    eapply safe_noschedule__empty_or_recursive; [eassumption|eassumption|eassumption|].
    exists original. split; [assumption|].
    right. split; [congruence|]. split; [reflexivity|].
    left. split; [assumption|]. split; [reflexivity|].
    unfold mutex_abandon_write, mutex_runtime_write.
    f_equal.
    eapply runtime_fields_agree__empty_or_recursive; [eassumption|reflexivity].
Qed.

Lemma proof_of__MutexAbandon_return_wit_1_nonnull_oc : _MutexAbandon_return_wit_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial.
    unfold monadesafe_lib.safeExec in PreH1.
    destruct PreH1 as [states [Hseen Hret]].
    unfold monadesafe_lib.safe in Hret.
    apply (proj1 (MonadErrHoare.wp_ret tt
      (mutex_abandon_schedule_post X) states)) in Hret.
    unfold mutex_abandon_schedule_post in Hret at 1.
    prog_nf in Hret.
    destruct Hret as [states' [Heq Hret]].
    subst states'.
    unfold monadesafe_lib.safeExec.
    exists states.
    split; assumption.
Qed.

Lemma proof_of__MutexAbandon_return_wit_2_nonnull_oc : _MutexAbandon_return_wit_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists released.
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial. exact PreH3.
Qed.

Lemma proof_of__MutexAbandon_return_wit_3_nonnull_oc : _MutexAbandon_return_wit_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists (mutex_task_status cached (-KERROR) held).
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial. exact PreH2.
Qed.

Lemma proof_of__MutexAbandon_return_wit_4_null_split_goal_1 : _MutexAbandon_return_wit_4_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_return_wit_4_null : _MutexAbandon_return_wit_4_null.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_return_wit_4_null_split_goal_1.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  change (monadesafe_lib.safeExec (LastSeen before)
            (Monad.bind abs_get_ktask_descriptor (mutex_abandon_after_get sg mutex)) X)
    in PreH6.
  destruct PreH6 as [states [Hseen Hsafe]].
  unfold monadesafe_lib.safe in Hsafe.
  rewrite MonadErrHoare.wp_bind in Hsafe.
  exists states; split; [exact Hseen |].
  unfold monadesafe_lib.safe, MonadErrHoare.weakestpre.
  sets_unfold.
  split.
  - eapply MonadErrHoare.wp_spec_err; exact Hsafe.
  - intros task states' Hstep.
    unfold mutex_abandon_get_post.
    exists states'; split; [reflexivity |].
    destruct Hsafe as [_ Hpost]. exact (Hpost task states' Hstep).
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | H : mutex_addr ?m = ?p |- _ =>
      prop_apply_p (valid_store_ptr (&("mutex")) (mutex_addr m));
      Intros_p Hvalid; rewrite <- H
  end.
  dump_pre_spatial.
  apply pending_head_nonzero__wake_transition.
  destruct Hvalid as [_ [Hlo _]]. exact Hlo.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. congruence.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold linklist_pending_nodes. right. left.
  eexists (mutex_runtime_fields original (mutex_value original) 1 waiter (tsmCurPrio (tdSchedMember desc))).
  cbn [mutex_runtime_fields].
  split.
  - unfold mutex_abandon_write, mutex_runtime_write. simpl os_mutexes.
    exact (proj1 (update_found__wake_transition mutex (os_mutexes held) original
      (fun m => mutex_runtime_fields m (mutex_value original) 1 waiter
        (tsmCurPrio (tdSchedMember desc))) (fun m => m) PreH19)).
  - split.
    + change (mutex_pending_head mutex = mutex_pending_head (mutex_addr original)).
      rewrite PreH20. reflexivity.
    + reflexivity.
Qed.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3.
  - Goal_apply proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial : _MutexAbandon_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct (found_prefix__holder_counter _ _ _ PreH2) as (pre & suf & Hlist & Haddr).
  subst mutex.
  unfold os_inv at 1. unfold mutex_inv at 1.
  Intros.
  rewrite Hlist.
  sep_apply_l_atomic (dll_borrow_field__holder_counter
    (pure_suspend_sched_link (task_desc_map (os_tasks held)))
    (mutex_list_head (os_mutex_stable sg)) pre original original suf _ _
    eq_refl (fun q => holder_payload__holder_counter _ q original)).
  cancel (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder original)).
  apply_sepcon_adjoint.
  match goal with |- context[(?P -* ?R)%sac] =>
    sep_apply_l_atomic (derivable1_wand_elim2 P R) end.
  unfold os_inv, mutex_inv.
  rewrite Hlist.
  split_pure_spatial.
  - sepcon_right_assoc. cancel.
  - apply _derivable1_andp_intros; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_1 : _MutexAbandon_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial : _MutexAbandon_which_implies_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_3 : _MutexAbandon_which_implies_wit_3.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_4 : _MutexAbandon_which_implies_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH2 as [states [Hseen Hwp]].
  unfold mutex_abandon_after_get in Hwp at 1.
  unfold safe in Hwp. rewrite MonadErrHoare.wp_bind, MonadErrHoare.wp_assertS in Hwp.
  destruct Hwp as [Hentry _].
  assert (Hmem : states held) by (apply Hseen; exact PreH3).
  pose proof (Hentry held Hmem PreH4) as Hneed.
  prop_apply_p Hneed. Intros_p Hready.
  destruct Hready as [_ [actual_desc Hactual]].
  clear Hneed Hentry Hmem Hseen states.
  rename sg into sg_actual.
  set (up := fun p d st => replace_task_desc_map
     (update_task_desc_map p (set_task_desc_exstatus d (-KERROR))
       (task_desc_map (os_tasks st))) st).
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d (-KERROR)); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (up p d st)).
  { intros st p d   Hlookup Hwf.
    unfold up, replace_task_desc_map; cbn.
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
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) index bs).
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
  assert (Hworld : forall sg st p d,
    st.(os_tasks).(task_desc_map) p = Some d -> os_world_wf sg st ->
    os_world_wf sg (up p d st)).
  { intros sg st p d Hlookup Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (up p d st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      destruct (Z.eq_dec q p) as [->|Hne].
      - rewrite Hlookup in He. inversion He; subst e.
        exists (set_task_desc_exstatus d (-KERROR)). constructor; simpl; try assumption.
        unfold up, replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
      - exists e. constructor; try assumption.
        unfold up, replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec q p); congruence. }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (up p d st)
        (os_idle_entry sg)) (os_idle st)).
      rewrite Forall_forall. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (set_task_desc_exstatus d (-KERROR))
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
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) status l q).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) tasks).
  { intros T p d  tasks Hl.
    assert (Hdet : forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) q).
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
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) head vals).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (up p d st)).
  { intros sg st p d   Hl.
    unfold assign_inv, up, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (up p d st)).
  { intros sg st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold up, replace_task_desc_map; cbn; cancel|]. split_pures; dump_pre_spatial.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d (-KERROR))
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
        exists (set_task_desc_exstatus d (-KERROR)); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d (-KERROR)); simpl; tauto.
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
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> (-KERROR) ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d (-KERROR))).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  rename actual_desc into desc. rename Hactual into Hlookup.
  rename sg_actual into sg.
  set (p := cached) in *.
  assert (Heq : mutex_task_status p (-KERROR) held = up p desc held).
  { unfold mutex_task_status. rewrite Hlookup. reflexivity. }
  rewrite Heq. clear Heq.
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
  assert (Hrestore : &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> (-KERROR) ** R
    |-- os_inv sg (up p desc held)).
  { unfold R. Intros.
    assert (How : os_world_wf sg (up p desc held)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (up p desc held)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p (set_task_desc_exstatus desc (-KERROR))
        (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc (-KERROR))).
      { unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence. }

      assert (Hmiss : store_map_missing_i store_published_task (task_desc_map (os_tasks held)) p |--
        store_map_missing_i store_published_task
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) p).
      { assert (Heq : forall q, q <> p -> task_desc_map (os_tasks held) q =
          update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held))
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))
          p Heq)). }

      sep_apply_l_atomic Hmiss.

      sep_apply_l_atomic (Hdescnew p desc ).
      sep_apply_l_atomic (store_map_merge store_published_task p (set_task_desc_exstatus desc (-KERROR))
        (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held)) p desc
        (sched_owned_tasks (os_tasks held)) Hlookup).

      sep_apply_l_atomic (Hassign sg held p desc   Hlookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held)) p desc
        (os_zombie_head sg) (zombie_queue held) Hlookup).

      assert (Hwait : forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) l q).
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
  store_map store_published_task (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) **
  store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))
    held.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg held **
  delay_inv sg (up p desc held) **
  assign_inv sg (up p desc held) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))
    sg.(os_zombie_head) held.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
  exstatus_inv sg held **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))) sg.(os_semaphore_stable) held.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))) sg.(os_mutex_stable) held.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held)))) sg.(os_event_stable) held.(os_events) **
  dataqueue_inv held.(os_semaphores) held.(os_dataqueues)) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  Exists desc.
  split_pure_spatial.
  - sep_apply_l_atomic Hcut.
    cancel (&(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> tdExstatus desc).
    apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial : _MutexAbandon_which_implies_wit_5_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_5 : _MutexAbandon_which_implies_wit_5.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial : _MutexAbandon_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct (found_prefix__holder_counter _ _ _ PreH2) as (pre & suf & Hlist & Haddr & Hpre).
  subst mutex.
  set (count := unsigned_last_nbits (mutex_recursive_count original - 1) 8).
  set (new := mutex_runtime_fields original (mutex_value original) count
    (mutex_holder original) (mutex_original_priority original)).
  assert (Hupdate : mutex_abandon_write (mutex_addr original) (mutex_value original)
    count (mutex_holder original) (mutex_original_priority original) held =
    replace_mutexes (pre ++ new :: suf) held).
  { unfold mutex_abandon_write, mutex_runtime_write. rewrite Hlist.
    rewrite update_prefix__holder_counter by assumption || reflexivity. reflexivity. }
  rewrite Hupdate.
  unfold os_inv at 1. unfold mutex_inv at 1.
  Intros.
  rewrite Hlist.
  sep_apply_l_atomic (dll_borrow_field__holder_counter
    (pure_suspend_sched_link (task_desc_map (os_tasks held)))
    (mutex_list_head (os_mutex_stable sg)) pre original new suf _ _
    eq_refl (fun q => count_payload__holder_counter _ q original count)).
  cancel (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) (mutex_recursive_count original)).
  apply_sepcon_adjoint.
  match goal with |- context[(?P -* ?R)%sac] =>
    sep_apply_l_atomic (derivable1_wand_elim2 P R) end.
  unfold os_inv, mutex_inv.
  sep_apply_l_atomic (task_frame__holder_counter sg held (pre ++ new :: suf)).
  change (tick_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (tick_inv sg held).
  change (delay_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (delay_inv sg held).
  change (assign_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (assign_inv sg held).
  change (exstatus_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (exstatus_inv sg held).
  cbn [replace_mutexes os_mutexes os_tasks os_recycle os_idle os_events os_semaphores
    os_isr os_dataqueues zombie_queue].
  subst new.
  rewrite count_manager__holder_counter.
  split_pure_spatial.
  - sepcon_right_assoc. cancel.
  - apply _derivable1_andp_intros; dump_pre_spatial.
    + apply count_world__holder_counter; assumption.
    + assumption.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_6 : _MutexAbandon_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial : _MutexAbandon_which_implies_wit_8_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite PreH2.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_8 : _MutexAbandon_which_implies_wit_8.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial : _MutexAbandon_which_implies_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (mutex_find_new_fields__queued_spatial (os_mutexes held)
    mutex original (mutex_value original) 0 (mutex_holder original)
    (mutex_original_priority original) PreH2) as Hfind.
  unfold os_inv at 1.
  Intros_p Hworld.
  unfold mutex_inv at 1.
  Intros_p Hctx.
  cbn [mutex_abandon_write mutex_runtime_write replace_mutexes os_mutexes os_tasks].
  match goal with
  | |- context [DLL.store_dll (store_mutex ?wait) ?head (map mutex_link_node ?objects)] =>
      sep_apply_l_atomic (pend_dll__queued_spatial wait objects mutex
        (mutex_runtime_fields original (mutex_value original) 0
          (mutex_holder original) (mutex_original_priority original)) head Hfind)
  end.
  cbn [mutex_runtime_fields mutex_addr mutex_pending_addrs].
  subst mutex.
  cancel (DLL.store_dll (pure_suspend_sched_link (task_desc_map (os_tasks held)))
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (mutex_pending_addrs original))).
  apply_sepcon_adjoint.
  unfold os_inv, mutex_inv.
  cbn [mutex_abandon_write mutex_runtime_write replace_mutexes os_mutexes os_tasks].
  split_pure_spatial.
  - sepcon_assoc_change.
    match goal with
    | |- ?L |-- ?R => match L with
      | context [wand ?P (DLL.store_dll ?A ?head ?l)] =>
          sep_apply_r_atomic (derivable1_wand_elim2 P (DLL.store_dll A head l))
      end
    end.
    cbn [poly_store]; sepcon_assoc_change; cancel.
    match goal with |- ?A |-- _ => change (A |-- A); cancel end.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_9 : _MutexAbandon_which_implies_wit_9.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_10 : _MutexAbandon_which_implies_wit_10.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct (mutex_pending_addrs original) as [|w rest] eqn:Hpending.
  { exfalso. apply PreH2. reflexivity. }
  cbn [map].
  match goal with
  | |- context [wand (DLL.store_dll (pure_suspend_sched_link ?T) ?head ?pending) ?Q] =>
      let view := fresh "view" in
      pose proof (pending_head_view__queued_spatial T mutex w rest Q) as view;
      cbn [map] in view; sep_apply view
  end.
  Intros d.
  Exists w rest d.
  split_pure_spatial; [cbn [poly_store]; sepcon_assoc_change; cancel|].
  split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial : _MutexAbandon_which_implies_wit_12_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_12 : _MutexAbandon_which_implies_wit_12.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial : _MutexAbandon_which_implies_wit_13_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite <- (write_fields_compose__queued_spatial held mutex
    (mutex_value original) 0 (mutex_holder original) (mutex_original_priority original)
    (mutex_value original) 1 waiter (tsmCurPrio (tdSchedMember desc))).
  set (st0 := mutex_abandon_write mutex (mutex_value original) 0
    (mutex_holder original) (mutex_original_priority original) held) in *.
  set (m0 := mutex_runtime_fields original (mutex_value original) 0
    (mutex_holder original) (mutex_original_priority original)) in *.
  assert (Hfind : mutex_delete_find_addr mutex (os_mutexes st0) = Some m0).
  { apply mutex_find_new_fields__queued_spatial; exact PreH2. }
  pose proof (update_world__queued_spatial sg st0 mutex (mutex_value original)
    1 waiter (tsmCurPrio (tdSchedMember desc))) as Hnew.
  pose proof (update_task_world__queued_spatial st0 mutex (mutex_value original)
    1 waiter (tsmCurPrio (tdSchedMember desc))) as Htasknew.
  unfold os_inv at 1.
  Intros_p Hworld.
  specialize (Hnew Hworld).
  unfold task_inv at 1.
  Intros_p Htask.
  specialize (Htasknew Htask).
  unfold mutex_inv at 1.
  Intros_p Hctx.
  pose proof (task_prio_map__queued_spatial (task_desc_map (os_tasks st0))
    waiter desc PreH3) as Hslot.
  cbv zeta in Hslot.
  sep_apply Hslot.
  pose proof (fields_dll__queued_spatial
    (pure_suspend_sched_link (task_desc_map (os_tasks st0))) (os_mutexes st0)
    mutex m0 (mutex_value original) 1 waiter (tsmCurPrio (tdSchedMember desc))
    (mutex_list_head (os_mutex_stable sg)) Hfind eq_refl) as Hcells.
  cbv zeta in Hcells.
  sep_apply Hcells.
  cbn [mutex_runtime_fields mutex_addr mutex_holder mutex_original_priority mutex_recursive_count] in *.
  unfold m0.
  cbn [mutex_runtime_fields mutex_addr mutex_holder mutex_original_priority mutex_recursive_count].
  subst mutex.
  cancel (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex"%string)) "holder"%string)))) (mutex_holder original)).
  cancel (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string)))) (mutex_original_priority original)).
  cancel (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string)))) 0).
  cancel (store_uchar (&(waiter # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio"))
    (tsmCurPrio (tdSchedMember desc))).
  apply_sepcon_adjoint.
  unfold os_inv, task_inv, mutex_inv.
  split_pure_spatial.
  - cbn [mutex_abandon_write mutex_runtime_write replace_mutexes os_mutexes os_tasks].
    repeat rewrite update_manager__queued_spatial.
    sepcon_assoc_change.
    match goal with
    | |- ?L |-- _ =>
        match L with
        | context [wand ?P (store_map store_published_task ?T)] =>
            sep_apply_r_atomic (derivable1_wand_elim2 P (store_map store_published_task T))
        end
    end.
    match goal with
    | |- ?L |-- _ =>
        match L with
        | context [wand ?P (DLL.store_dll ?A ?head ?l)] =>
            sep_apply_r_atomic (derivable1_wand_elim2 P (DLL.store_dll A head l))
        end
    end.
    cbn [poly_store]; sepcon_assoc_change; cancel.
    match goal with |- ?A |-- _ => change (A |-- A); cancel end.
  - split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_13 : _MutexAbandon_which_implies_wit_13.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial : _MutexAbandon_which_implies_wit_15_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
  end.
  cbn [poly_store]; sepcon_assoc_change; cancel.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_15 : _MutexAbandon_which_implies_wit_15.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_1 : _MutexAbandon_which_implies_wit_16_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  first [ apply map_eq_nil in PreH2; exact PreH2
        | destruct (mutex_pending_addrs original) eqn:Hpending; [reflexivity|simpl in *; discriminate] ].
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial : _MutexAbandon_which_implies_wit_16_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  set (st0 := mutex_abandon_write mutex (mutex_value original) 0
    (mutex_holder original) (mutex_original_priority original) held).
  set (m0 := mutex_runtime_fields original (mutex_value original) 0
    (mutex_holder original) (mutex_original_priority original)).
  set (newval := unsigned_last_nbits (mutex_value original + 1) 16).
  assert (Hfind :
    mutex_delete_find_addr mutex (os_mutexes st0) = Some m0).
  { unfold st0, m0, mutex_abandon_write, mutex_runtime_write.
    cbn [replace_mutexes os_mutexes].
    apply triple_find__empty_or_recursive. assumption. }
  assert (Hupdate :
    mutex_runtime_write mutex
      (fun a => mutex_runtime_fields a newval (mutex_recursive_count a) 0 255) st0 =
    mutex_abandon_write mutex newval 0 0 255 held).
  { unfold st0, mutex_abandon_write, mutex_runtime_write.
    cbn [replace_mutexes os_mutexes].
    rewrite triple_update_twice__empty_or_recursive.
    destruct held; reflexivity. }
  pose proof (triple_os_borrow__empty_or_recursive sg st0 mutex m0 newval 0 255 Hfind) as Hb.
  rewrite Hupdate in Hb.
  match goal with
  | |- context [wand ?P (os_inv sg ?st)] =>
    sep_apply_l_atomic (derivable1_wand_elim2 P (os_inv sg st))
  end.
  sep_apply_l_atomic Hb.
  unfold m0, newval.
  cbn [mutex_runtime_fields mutex_value mutex_holder mutex_original_priority].
  sepcon_right_assoc; cancel.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_16 : _MutexAbandon_which_implies_wit_16.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial.
  - Goal_apply proof_of__MutexAbandon_which_implies_wit_16_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before waiting.
  split_pure_spatial.
  - cancel (os_inv sg before).
    Intros_r retval.
    apply derivable1_wand_sepcon_adjoint.
    Intros after_2.
    Exists after_2.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; assumption.
  - split_pures; dump_pre_spatial; assumption.
Qed.

