From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexObtain_goal.
From CRTOS_Verify.VC.mutex Require Import MutexObtain_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
Require Import CRTOS_Verify.VC.mutex.MutexObtain_lib.
Local Open Scope sac.

Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_1_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold NULL_PTR in *; reflexivity).
Qed.

Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc : _MutexObtain_entail_wit_1_nonnull_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_entail_wit_2_null_split_goal_1 : _MutexObtain_entail_wit_2_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold NULL_PTR in *; reflexivity).
Qed.

Lemma proof_of__MutexObtain_entail_wit_2_null : _MutexObtain_entail_wit_2_null.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_entail_wit_2_null_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_3_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold KOK in *; reflexivity).
Qed.

Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc : _MutexObtain_entail_wit_3_nonnull_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_entail_wit_4_null_split_goal_1 : _MutexObtain_entail_wit_4_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold KOK in *; reflexivity).
Qed.

Lemma proof_of__MutexObtain_entail_wit_4_null : _MutexObtain_entail_wit_4_null.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_entail_wit_4_null_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_entail_wit_5_nonnull_oc : _MutexObtain_entail_wit_5_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try solve [auto].
    unfold safeExec, safe in PreH1.
    destruct PreH1 as [states [Hseen Hwp]].
    apply (proj1 (MonadErrHoare.wp_ret _ _ states)) in Hwp.
    unfold mutex_obtain_get_post in Hwp.
    destruct Hwp as [states' [Heq Hsafe]].
    subst states'. exists states. auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KTICK_HALF_RANGE; lia.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc : _MutexObtain_entail_wit_6_1_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1.
  - Goal_apply proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: unfold KTICK_HALF_RANGE; lia.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: reflexivity.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc : _MutexObtain_entail_wit_6_2_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1.
  - Goal_apply proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: try subst retval.
  all: assert (Hticks : 0 <= tick_from_time_ms (unsigned_last_nbits msec 32) < 429496731).
  { pose proof (unsigned_Lastnbits_range msec 32 ltac:(lia)) as Hms.
    change (0 <= unsigned_last_nbits msec 32 < 4294967296) in Hms.
    unfold tick_from_time_ms.
    assert (Hdiv : 0 <= (unsigned_last_nbits msec 32 * 100) / 1000 < 429496730).
    { split.
      - apply Z.div_pos; lia.
      - apply Z.div_lt_upper_bound; lia. }
    destruct Z.eq_dec; [lia |].
    destruct andb; lia. }
  all: rewrite (signed_last_nbits_eq (tick_from_time_ms (unsigned_last_nbits msec 32)) 32
    ltac:(lia)
    ltac:(change (-2147483648 <= tick_from_time_ms (unsigned_last_nbits msec 32) < 2147483648); lia)).
  all: change (tick_from_time_ms (unsigned_last_nbits msec 32) < 2147483647); lia.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: try subst retval.
  all: assert (Hticks : 0 <= tick_from_time_ms (unsigned_last_nbits msec 32) < 429496731).
  { pose proof (unsigned_Lastnbits_range msec 32 ltac:(lia)) as Hms.
    change (0 <= unsigned_last_nbits msec 32 < 4294967296) in Hms.
    unfold tick_from_time_ms.
    assert (Hdiv : 0 <= (unsigned_last_nbits msec 32 * 100) / 1000 < 429496730).
    { split.
      - apply Z.div_pos; lia.
      - apply Z.div_lt_upper_bound; lia. }
    destruct Z.eq_dec; [lia |].
    destruct andb; lia. }
  all: rewrite (signed_last_nbits_eq (tick_from_time_ms (unsigned_last_nbits msec 32)) 32
    ltac:(lia)
    ltac:(change (-2147483648 <= tick_from_time_ms (unsigned_last_nbits msec 32) < 2147483648); lia)).
  all: lia.
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: try subst retval.
  all: assert (Hticks : 0 <= tick_from_time_ms (unsigned_last_nbits msec 32) < 429496731).
  { pose proof (unsigned_Lastnbits_range msec 32 ltac:(lia)) as Hms.
    change (0 <= unsigned_last_nbits msec 32 < 4294967296) in Hms.
    unfold tick_from_time_ms.
    assert (Hdiv : 0 <= (unsigned_last_nbits msec 32 * 100) / 1000 < 429496730).
    { split.
      - apply Z.div_pos; lia.
      - apply Z.div_lt_upper_bound; lia. }
    destruct Z.eq_dec; [lia |].
    destruct andb; lia. }
  all: rewrite (signed_last_nbits_eq (tick_from_time_ms (unsigned_last_nbits msec 32)) 32
    ltac:(lia)
    ltac:(change (-2147483648 <= tick_from_time_ms (unsigned_last_nbits msec 32) < 2147483648); lia)).
  all: unfold mutex_wait_ticks, KWAIT_FOREVER.
  all: destruct (Z.eq_dec msec 0); [lia |].
  all: destruct (Z.eq_dec msec (-1)); [lia | reflexivity].
Qed.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc : _MutexObtain_entail_wit_6_3_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1.
  - Goal_apply proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2.
  - Goal_apply proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3.
Qed.

Lemma proof_of__MutexObtain_entail_wit_7_nonnull_oc : _MutexObtain_entail_wit_7_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof PreH10 as Hexec.
  unfold safeExec, safe in Hexec.
  destruct Hexec as [states [Hseen Hwp]].
  unfold mutex_obtain_after_get in Hwp.
  prog_nf in Hwp.
  apply (proj1 (MonadErrHoare.wp_bind _ _ _ states)) in Hwp.
  apply (proj1 (MonadErrHoare.wp_assertS _ _ states)) in Hwp.
  destruct Hwp as [Hentry _].
  unfold LastSeen in Hseen.
  specialize (Hentry current (proj2 (Hseen current) PreH1) PreH2).
  prop_apply_p Hentry.
  Intros_p Hfacts.
  clear Hentry.
  destruct Hfacts as [Hpresent [[desc Hdesc] _]].
  unfold mutex_present in Hpresent.
  destruct Hpresent as [original Hfind].
  assert (Haddr : mutex = mutex_addr original).
  {
    revert Hfind.
    induction (os_mutexes current) as [|m rest IH]; simpl; [discriminate|].
    destruct (Z.eq_dec (mutex_addr m) mutex) as [Heq|Hne].
    - intros H. inversion H; subst. reflexivity.
    - exact IH.
  }
  Exists current original desc.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  eapply failure_obtain_exec__early_status_failures with (seen := seen) (msec := msec)
    (ptr := mutex) (sg := sg); try eassumption.
  unfold mutex_obtain_locked. cbn [MonadErr.nrm].
  exists original. split; [eassumption|]. left; split; [assumption|]. left; tauto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  change (-KERROR) with (-1).
  cancel (InsideCritical sg held). apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc : _MutexObtain_entail_wit_8_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial.
  - Goal_apply proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_9_nonnull_oc : _MutexObtain_entail_wit_9_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  set (out := mutex_obtain_write (mutex_addr original) (mutex_value original)
    (unsigned_last_nbits (mutex_recursive_count original + 1) 8)
    (mutex_holder original) (mutex_original_priority original)
    (mutex_task_status cached KOK held)).
  Exists held out.
  split_pure_spatial.
  - sep_apply_l_atomic (derivable1_wand_elim2
      (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
          (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex"%string))
          "recursive_cnt"%string)))
        (unsigned_last_nbits (mutex_recursive_count original + 1) 8))
      (os_inv sg out)).
    sepcon_right_assoc; cancel.
  - split_pures; dump_pre_spatial; try assumption; try exact I.
    unfold out.
    eapply rec_success__recursive_acquire; eassumption.
Qed.

Lemma proof_of__MutexObtain_entail_wit_10_nonnull_oc : _MutexObtain_entail_wit_10_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  Exists held
    (mutex_obtain_write (mutex_addr original) (mutex_value original - 1)
       (unsigned_last_nbits (mutex_recursive_count original + 1) 8)
       cached (tsmCurPrio (tdSchedMember desc))
       (mutex_task_status cached KOK held)).
  split_pure_spatial.
  - cancel (InsideCritical sg held).
    match goal with
    | |- context [wand ?A ?B] => sep_apply_r_atomic (derivable1_wand_elim2 A B)
    end.
    sepcon_right_assoc. repeat progress cancel.
  - split_pures; dump_pre_spatial; try lia.
    all: first [
      solve [eapply (acquire_safe__positive_acquire sg (mutex_addr original) msec cached
          seen held original desc X); eassumption || lia]
      | exact I].
Qed.



Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  change (-KTIMEOUT) with (-2).
  sep_apply_l_atomic (derivable1_wand_elim2
      (store_int (&(cached # "TaskDescriptor" ->ₛ "exstatus")) (-2))
      (os_inv sg (mutex_task_status cached (-2) (mutex_task_status cached KOK held)))).
  prop_apply_p (mutex_value_nonneg__early_status_failures sg
    (mutex_task_status cached (-2) (mutex_task_status cached KOK held)) mutex original
    ltac:(rewrite !status_preserves_mutexes__early_status_failures; exact PreH13)).
  Intros_p Hv.
  dump_pre_spatial.
  eapply failure_obtain_exec__early_status_failures with (seen := seen) (msec := msec)
    (ptr := mutex) (sg := sg); try eassumption.
  unfold mutex_obtain_locked. cbn [MonadErr.nrm].
  exists original. split; [eassumption|]. right; split; [assumption|]. right.
  split; [lia|]. left. rewrite <- PreH9. tauto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  change (-KTIMEOUT) with (-2).
  cancel (InsideCritical sg held). apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc : _MutexObtain_entail_wit_11_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial.
  - Goal_apply proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_5.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_6.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc : _MutexObtain_entail_wit_12_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  set (cleared := mutex_task_status cached KOK held).
  assert (Hr : Crtos_RTrans seen cleared) by exact I.
  assert (Hrun : current_task_running cleared) by
    (unfold cleared; apply mutex_clear_running__pend_setup; exact PreH15).
  assert (Hlookup : mutex_delete_find_addr mutex cleared.(os_mutexes) = Some original).
  { unfold cleared, mutex_task_status. rewrite PreH13. exact PreH12. }
  pose proof (mutex_find_member__pend_setup _ _ _ Hlookup) as Hmember.
  prop_apply_p (mutex_inv_val_nonneg__pend_setup sg cleared original Hmember).
  Intros_p Hnonneg.
  assert (Hzero : mutex_value original = 0) by lia.
  prop_apply_p (mutex_entry_safe__pend_setup sg mutex msec cached seen X cleared PreH16 Hr Hrun).
  Intros_p Hentry.
  destruct Hentry as [_ [_ Htake]].
  assert (Hticks : mutex_wait_ticks msec <> 0) by lia.
  destruct (Htake original Hlookup PreH4 Hzero Hticks) as [Htask Hrole].
  assert (Hadmit : linklist_suspend_admissible cached 1 cleared) by
    (apply linklist_suspend_lock_admissible; assumption).
  assert (Hnodes : mutex_pending_nodes mutex cleared
      (map sched_link_node (mutex_pending_addrs original))).
  { exists original. repeat split; auto. }
  split_pure_spatial.
  - rewrite PreH11. cancel.
  - split_pures; dump_pre_spatial; try assumption; try lia; reflexivity.
Qed.

Lemma proof_of__MutexObtain_entail_wit_13_nonnull_oc : _MutexObtain_entail_wit_13_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct PreH14 as [Hnz [rd [Hrd Hrun]]].
  rewrite <- PreH13 in Hrd.
  destruct (linklist_mutex_suspend_prio_running_post _ _ _ _ _ Hrd Hrun PreH2)
    as [sd [Hsd [Hstat [[Hnull|Hin] _]]]].
  - Right. Exists after sd. split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto.
  - Left. Exists after sd. split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_14_1_nonnull_oc : _MutexObtain_entail_wit_14_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Right.
  pose proof (mutex_suspend_notowned__timed_delay_frame _ _ _ _ PreH12) as Hnotowned.
  sep_apply_l_atomic (cut_delay__timed_delay_frame sg suspended cached sd wait_time
    PreH13 PreH14 Hnotowned).
  Intros R. Intros.
  Exists R. split_pure_spatial.
  - cancel.
    sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; (assumption || lia).
Qed.

Lemma proof_of__MutexObtain_entail_wit_14_2_nonnull_oc : _MutexObtain_entail_wit_14_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Left.
  pose proof (mutex_suspend_notowned__timed_delay_frame _ _ _ _ PreH12) as Hnotowned.
  sep_apply_l_atomic (cut_delay__timed_delay_frame sg suspended cached sd wait_time
    PreH13 PreH14 Hnotowned).
  Intros R. Intros.
  Exists R. split_pure_spatial.
  - cancel.
    sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; (assumption || lia).
Qed.

Lemma proof_of__MutexObtain_entail_wit_15_1_nonnull_oc : _MutexObtain_entail_wit_15_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_after delay_after.
  split_pure_spatial.
  - Intros. cancel (InsideCritical sg held).
    match goal with
    | H : forall delayed dp rc, ktask_set_delay_step _ _ _ dp _ rc delayed -> _ |- _ =>
      first [solve [sepcon_assoc_change; exact (H st_after delay_after retval PreH1)]
            | sep_apply_l_atomic (H st_after delay_after retval PreH1); sepcon_assoc_change; cancel]
    end.
  - split_pures; dump_pre_spatial; (assumption || lia).
Qed.

Lemma proof_of__MutexObtain_entail_wit_15_2_nonnull_oc : _MutexObtain_entail_wit_15_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_after delay_after.
  split_pure_spatial.
  - Intros. cancel (InsideCritical sg held).
    match goal with
    | H : forall delayed dp rc, ktask_set_delay_step _ _ _ dp _ rc delayed -> _ |- _ =>
      first [solve [sepcon_assoc_change; exact (H st_after delay_after retval PreH1)]
            | sep_apply_l_atomic (H st_after delay_after retval PreH1); sepcon_assoc_change; cancel]
    end.
  - split_pures; dump_pre_spatial; (assumption || lia).
Qed.

Lemma proof_of__MutexObtain_entail_wit_16_nonnull_oc : _MutexObtain_entail_wit_16_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hd : delayed = suspended).
  { destruct PreH16 as [[_ [_ [_ Hd]]]|[Hr _]]; [exact Hd|unfold KOK in Hr; lia]. }
  subst delayed.
  sep_apply_l_atomic (borrow_registered_task_id__rollback sg suspended cached sd PreH14).
  Intros task_id.
  Intros.
  Exists sd task_id.
  split_pure_spatial.
  - cancel. match goal with |- ?P |-- _ => change (P |-- P) end. cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity; unfold KOK in *; lia.
Qed.

Lemma proof_of__MutexObtain_entail_wit_17_nonnull_oc : _MutexObtain_entail_wit_17_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hwd : task_desc_map (os_tasks after) cached = Some (set_task_desc_woken rollback_desc)).
  { rewrite (wakeup_task_map _ _ _ _ PreH2).
    unfold update_task_desc_map. destruct (Z.eq_dec cached cached); congruence. }
  Exists after (set_task_desc_woken rollback_desc).
  split_pure_spatial; [cancel|split_pures; dump_pre_spatial; assumption || reflexivity].
Qed.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  eapply safe_failure__rollback; eauto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (derivable1_wand_elim2 (store_int (&(cached # "TaskDescriptor" ->ₛ "exstatus")) rc) (os_inv sg (mutex_task_status cached rc woken))).
  cancel.
Qed.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc : _MutexObtain_entail_wit_18_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial.
  - Goal_apply proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_19_1_nonnull_oc : _MutexObtain_entail_wit_19_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists delayed.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try lia.
    all: try solve [exact I].
    all: eapply obtain_schedule_prefix__schedule_bind; try eassumption.
    all: cbn [MonadErr.nrm mutex_obtain_locked].
    all: exists original; split; [eassumption|].
    all: right; split; [eassumption|].
    all: right; split; [eassumption|]; right; split.
    all: try solve [rewrite <- PreH5; assumption].
    all: unfold mutex_obtain_wait_setup.
    all: exists suspended; split; [eassumption|].
    right. split; [rewrite <- PreH5; lia|].
    exists sd, dp, rc, delayed. split; [eassumption|].
    split; [rewrite <- PreH5; eassumption|].
    left. repeat split; try reflexivity. unfold KOK. assumption.
Qed.

Lemma proof_of__MutexObtain_entail_wit_19_2_nonnull_oc : _MutexObtain_entail_wit_19_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists suspended.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try lia.
    all: try solve [exact I].
    all: eapply obtain_schedule_prefix__schedule_bind; try eassumption.
    all: cbn [MonadErr.nrm mutex_obtain_locked].
    all: exists original; split; [eassumption|].
    all: right; split; [eassumption|].
    all: right; split; [eassumption|]; right; split.
    all: try solve [rewrite <- PreH5; assumption].
    all: unfold mutex_obtain_wait_setup.
    all: exists suspended; split; [eassumption|].
    left. repeat split; try reflexivity. rewrite <- PreH5. lia.
Qed.

Lemma proof_of__MutexObtain_entail_wit_19_3_nonnull_oc : _MutexObtain_entail_wit_19_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists suspended.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try lia.
    all: try solve [exact I].
    all: eapply obtain_schedule_prefix__schedule_bind; try eassumption.
    all: cbn [MonadErr.nrm mutex_obtain_locked].
    all: exists original; split; [eassumption|].
    all: right; split; [eassumption|].
    all: right; split; [eassumption|]; right; split.
    all: try solve [rewrite <- PreH5; assumption].
    all: unfold mutex_obtain_wait_setup.
    all: exists suspended; split; [eassumption|].
    left. repeat split; try reflexivity. rewrite <- PreH5. lia.
Qed.

Lemma proof_of__MutexObtain_entail_wit_20_nonnull_oc : _MutexObtain_entail_wit_20_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try lia.
    eapply obtain_schedule_return__schedule_bind; eassumption.
Qed.

Lemma proof_of__MutexObtain_entail_wit_21_nonnull_oc : _MutexObtain_entail_wit_21_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | Hrun : current_task_running ?cur, Htrans : Crtos_RTrans ?old ?cur,
    Hexec : safeExec (LastSeen ?old) ?prog ?X |- context [os_inv ?sg ?cur] =>
      let H := constr:(read_status_checked__status_reads sg cached old cur (mutex_obtain_after_observed sg mutex cached) X Htrans Hrun Hexec) in prop_apply_p H
  end.
  Intros_p Hfacts.
  destruct Hfacts as [d [Hmap Hread]].
  Exists current d.
  split_pure_spatial.
  - pose proof (read_exstatus_slot__status_reads sg current cached d Hmap) as Hslot.
    cbv zeta in Hslot.
    cancel (InsideCritical sg current).
    exact Hslot.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold Crtos_GTrans, Crtos_C_Rules.GTrans; simpl; auto).
Qed.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  cancel (InsideCritical sg observed).
  match goal with |- context [wand ?C ?I] => sep_apply_l_atomic (derivable1_wand_elim1 C I) end.
  cancel.
Qed.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc : _MutexObtain_entail_wit_22_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_entail_wit_23_nonnull_oc : _MutexObtain_entail_wit_23_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | Hrun : current_task_running ?cur, Htrans : Crtos_RTrans ?old ?cur,
    Hexec : safeExec (LastSeen ?old) ?prog ?X |- context [os_inv ?sg ?cur] =>
      let H := constr:(read_status_error_checked__status_reads sg mutex cached old cur observed_status X Htrans Hrun ltac:(unfold KOK; congruence) Hexec) in prop_apply_p H
  end.
  Intros_p Hfacts.
  destruct Hfacts as [d [Hmap Hread]].
  Exists current d.
  split_pure_spatial.
  - pose proof (read_exstatus_slot__status_reads sg current cached d Hmap) as Hslot.
    cbv zeta in Hslot.
    cancel (InsideCritical sg current).
    exact Hslot.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold Crtos_GTrans, Crtos_C_Rules.GTrans; simpl; auto).
Qed.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  cancel (InsideCritical sg returned).
  match goal with |- context [wand ?C ?I] => sep_apply_l_atomic (derivable1_wand_elim1 C I) end.
  cancel.
Qed.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc : _MutexObtain_entail_wit_24_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_entail_wit_25_nonnull_oc : _MutexObtain_entail_wit_25_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  try replace observed_status with KOK in * by (unfold KOK; lia).
  prop_apply_p (recheck_lookups__holder_recheck sg mutex cached observed current X PreH1 PreH2 PreH7).
  Intros_p Hreg. destruct Hreg as [[rm Hrm] [rd Hrd]].
  Exists current rm rd.
  split_pure_spatial; [cancel|].
  split_pures; dump_pre_spatial; try assumption; try reflexivity.
  symmetry. eapply (proj2 (mutex_find_member__holder_recheck _ _ _ Hrm)).
Qed.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  eapply recheck_finish__holder_recheck; try eassumption.
  exists rm. split; [exact PreH9|]. right. repeat split; auto.
Qed.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  replace (-1) with (-KERROR) by (unfold KERROR; lia).
  sep_apply_l_atomic (derivable1_wand_elim2
    (store_int (&(cached # "TaskDescriptor" ->ₛ "exstatus")) (-KERROR))
    (os_inv sg (mutex_task_status cached (-KERROR) rechecked))).
  cancel.
Qed.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc : _MutexObtain_entail_wit_26_nonnull_oc.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial.
  Goal_apply proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2.
Qed.

Lemma proof_of__MutexObtain_entail_wit_27_nonnull_oc : _MutexObtain_entail_wit_27_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  try subst mutex.
  Exists rechecked rechecked.
  split_pure_spatial.
  - sep_apply_l_atomic (derivable1_wand_elim2
      (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr rm) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder rm))
      (os_inv sg rechecked)).
    sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; try assumption; try (unfold Crtos_GTrans; exact I).
    eapply recheck_finish__holder_recheck; try eassumption.
    exists rm. split; [eassumption|]. left. repeat split; auto.
Qed.

Lemma proof_of__MutexObtain_return_wit_1_nonnull_oc : _MutexObtain_return_wit_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [OutsideCritical _ ?st] => Exists st
  end.
  unfold KOK in *.
  split_pure_spatial; try solve [cancel];
    split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexObtain_return_wit_2_nonnull_oc : _MutexObtain_return_wit_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [OutsideCritical _ ?st] => Exists st
  end.
  unfold KOK in *.
  split_pure_spatial; try solve [cancel];
    split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexObtain_return_wit_3_nonnull_oc : _MutexObtain_return_wit_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [OutsideCritical _ ?st] => Exists st
  end.
  unfold KOK in *.
  split_pure_spatial; try solve [cancel];
    split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexObtain_return_wit_4_nonnull_oc : _MutexObtain_return_wit_4_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [OutsideCritical _ ?st] => Exists st
  end.
  unfold KERROR in *.
  split_pure_spatial; try solve [cancel];
    split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexObtain_return_wit_7_nonnull_oc : _MutexObtain_return_wit_7_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [OutsideCritical _ ?st] => Exists st
  end.
  unfold KTIMEOUT in *.
  split_pure_spatial; try solve [cancel];
    split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexObtain_return_wit_8_nonnull_oc : _MutexObtain_return_wit_8_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  match goal with
  | |- context [OutsideCritical _ ?st] => Exists st
  end.
  unfold KERROR in *.
  split_pure_spatial; try solve [cancel];
    split_pures; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexObtain_return_wit_9_null_split_goal_1 : _MutexObtain_return_wit_9_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold INVALID in *; reflexivity).
Qed.

Lemma proof_of__MutexObtain_return_wit_9_null : _MutexObtain_return_wit_9_null.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_return_wit_9_null_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold safeExec, safe in PreH9 |- *.
  destruct PreH9 as [states [Hseen Hwp]].
  exists states. split; [exact Hseen|].
  change (MonadErrHoare.weakestpre
    (task <- abs_get_ktask_descriptor ;; mutex_obtain_after_get sg mutex msec task)
    X states) in Hwp.
  apply (proj1 (MonadErrHoare.wp_bind _ _ _ states)) in Hwp.
  revert Hwp.
  apply MonadErrHoare.wp_conseq.
  intros a observed Hafter.
  unfold mutex_obtain_get_post.
  exists observed. split; [reflexivity|exact Hafter].
Qed.

Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(unfold KOK in *; reflexivity).
Qed.

Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial : _MutexObtain_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rename sg into sys.
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d KOK) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d KOK); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d KOK) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (mutex_task_status p KOK st)).
  { intros st p d   Hlookup Hwf.
    unfold mutex_task_status; rewrite Hlookup; unfold replace_task_desc_map; cbn.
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
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d KOK) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d KOK) T) index bs).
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
    os_world_wf sg (mutex_task_status p KOK st)).
  { intros sg st p d Hlookup Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (mutex_task_status p KOK st) entry slot).
    { intros entry slot Hs. unfold mutex_task_status; rewrite Hlookup.
      unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      destruct (Z.eq_dec q p) as [->|Hne].
      - rewrite Hlookup in He. inversion He; subst e.
        exists (set_task_desc_exstatus d KOK). constructor; simpl; try assumption.
        cbn [replace_task_desc_map os_tasks task_desc_map].
        unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
      - exists e. constructor; try assumption.
        cbn [replace_task_desc_map os_tasks task_desc_map].
        unfold update_task_desc_map. destruct (Z.eq_dec q p); congruence. }
    unfold mutex_task_status. rewrite Hlookup.
    unfold mutex_task_status in Hs; rewrite Hlookup in Hs.
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d KOK) (task_desc_map (os_tasks st))) st)
        (os_idle_entry sg)) (os_idle st)).
      rewrite Forall_forall. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (set_task_desc_exstatus d KOK)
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
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d KOK) T) status l q).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d KOK) T) tasks).
  { intros T p d  tasks Hl.
    assert (Hdet : forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d KOK) T) q).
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
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d KOK) T) head vals).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (mutex_task_status p KOK st)).
  { intros sg st p d   Hl.
    unfold assign_inv, mutex_task_status; rewrite Hl; unfold replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (mutex_task_status p KOK st)).
  { intros sg st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold mutex_task_status; rewrite Hl; unfold replace_task_desc_map; cbn; cancel|]. split_pures; dump_pre_spatial.
    unfold mutex_task_status; rewrite Hl.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d KOK)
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
        exists (set_task_desc_exstatus d KOK); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d KOK); simpl; tauto.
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
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> KOK ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d KOK)).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  rename PreH2 into Hlookup.
  set (p := cached) in *.
set (R :=
    “ os_world_wf sys held /\ task_world_wf held ” &&
    store_idmanager sys.(os_task_stable).(task_stable_ids)
      held.(os_tasks).(task_idmanager_abs) sys.(os_task_stable).(task_idmanager_ptr) **
    store_dll pure_task_link_member sys.(os_task_stable).(task_list_head)
      (task_link_nodes held.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task held.(os_tasks).(task_desc_map) p **
    Drest p desc **
    store_owned_sched_nodes held.(os_tasks).(task_desc_map) held.(os_tasks).(sched_owned_tasks) **
    store_task_done sys.(os_task_stable).(task_done_ptr)
      sys.(os_task_stable).(task_done_abs) **
    tick_inv sys held **
    delay_inv sys held **
    assign_inv sys held **
    store_prio_lookup_table **
    store_zombie_queue held.(os_tasks).(task_desc_map)
      sys.(os_zombie_head) held.(zombie_queue) **
    sys.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
    IntArray.full sys.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
    isrmanager_inv sys.(os_isr_stable) held.(os_isr) **
    exstatus_inv sys held **
    semaphore_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sys.(os_semaphore_stable) held.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sys.(os_mutex_stable) held.(os_mutexes) **
    event_inv (pure_suspend_sched_link held.(os_tasks).(task_desc_map))
      sys.(os_event_stable) held.(os_events) **
    dataqueue_inv held.(os_semaphores) held.(os_dataqueues)).
  assert (Hcut : os_inv sys held |--
    &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> desc.(tdExstatus) ** R).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p desc
      (task_desc_map (os_tasks held)) Hlookup).
    sep_apply_l_atomic (Hdescsplit p desc).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : &(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> KOK ** R
    |-- os_inv sys (mutex_task_status p KOK held)).
  { unfold R. Intros.
    assert (How : os_world_wf sys (mutex_task_status p KOK held)).
    { apply (Hworld sys held p desc Hlookup). tauto. }
    assert (Htw : task_world_wf (mutex_task_status p KOK held)).
    { apply (Htaskwf held p desc Hlookup). tauto. }
      assert (Hlook : update_task_desc_map p (set_task_desc_exstatus desc KOK)
        (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc KOK)).
      { unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence. }

      assert (Hmiss : store_map_missing_i store_published_task (task_desc_map (os_tasks held)) p |--
        store_map_missing_i store_published_task
          (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held))) p).
      { assert (Heq : forall q, q <> p -> task_desc_map (os_tasks held) q =
          update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held))
          (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held)))
          p Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew p desc ).
      sep_apply_l_atomic (store_map_merge store_published_task p (set_task_desc_exstatus desc KOK)
        (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held)) p desc 
        (sched_owned_tasks (os_tasks held)) Hlookup).

      sep_apply_l_atomic (Hassign sys held p desc   Hlookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held)) p desc 
        (os_zombie_head sys) (zombie_queue held) Hlookup).

      assert (Hwait : forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held))) l q).
      { intros; apply Hpub; exact Hlookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sys) (os_semaphores held)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sys) (os_mutexes held)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sys) (os_events held)).

      sep_apply_l_atomic (Hdelay sys held p desc Hlookup).
      assert (Hstate : mutex_task_status p KOK held =
        replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus desc KOK)
          (task_desc_map (os_tasks held))) held).
      { unfold mutex_task_status; now rewrite Hlookup. }
      rewrite Hstate in How, Htw |- *.
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      +
        match goal with |- ?L |-- _ => change (L |--
store_idmanager sys.(os_task_stable).(task_stable_ids)
    held.(os_tasks).(task_idmanager_abs)
    sys.(os_task_stable).(task_idmanager_ptr) **
  store_dll pure_task_link_member sys.(os_task_stable).(task_list_head)
    (task_link_nodes held.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held))) **
  store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held)))
    held.(os_tasks).(sched_owned_tasks) **
  store_task_done sys.(os_task_stable).(task_done_ptr)
    sys.(os_task_stable).(task_done_abs) **
tick_inv sys held **
  delay_inv sys (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held))) held) **
  assign_inv sys (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held))) held) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held)))
    sys.(os_zombie_head) held.(zombie_queue) **
  sys.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
  IntArray.full sys.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
  isrmanager_inv sys.(os_isr_stable) held.(os_isr) **
  exstatus_inv sys held **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held)))) sys.(os_semaphore_stable) held.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held)))) sys.(os_mutex_stable) held.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc KOK) (task_desc_map (os_tasks held)))) sys.(os_event_stable) held.(os_events) **
  dataqueue_inv held.(os_semaphores) held.(os_dataqueues)) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  sep_apply_l_atomic Hcut.
  cancel ((&(p # "TaskDescriptor" ->ₛ "exstatus")) # Int |-> desc.(tdExstatus)).
  apply_sepcon_adjoint.
  sep_apply_l_atomic Hrestore.
  cancel.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_1 : _MutexObtain_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial : _MutexObtain_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_2 : _MutexObtain_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial : _MutexObtain_which_implies_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hm : os_mutexes (mutex_task_status cached KOK held) = os_mutexes held).
  { unfold mutex_task_status. destruct (task_desc_map (os_tasks held) cached); reflexivity. }
  assert (Hfind : mutex_delete_find_addr mutex (os_mutexes (mutex_task_status cached KOK held)) = Some original).
  { rewrite Hm. assumption. }
  subst mutex.
  eapply (borrow_mutex_slot__initial_status_holder _ _
    (fun m => let p := mutex_addr m in (&(p # "Mutex" ->ₛ "holder")) # Ptr |-> mutex_holder m)
    _ original); [|exact Hfind].
  intros x m. unfold store_mutex. Intros_p Hm'.
  set (p := mutex_addr m) in *.
  cancel ((&(p # "Mutex" ->ₛ "holder")) # Ptr |-> mutex_holder m).
  apply_sepcon_adjoint.
  split_pure_spatial; [sepcon_assoc_change; cancel|split_pures; dump_pre_spatial; tauto].
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_3 : _MutexObtain_which_implies_wit_3.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial : _MutexObtain_which_implies_wit_5_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_5 : _MutexObtain_which_implies_wit_5.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial : _MutexObtain_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  set (st := mutex_task_status cached KOK held).
  assert (Hfind : mutex_delete_find_addr mutex st.(os_mutexes) = Some original).
  { unfold st, mutex_task_status.
    destruct (held.(os_tasks).(task_desc_map) cached); exact PreH2. }

  assert (Hidentity : mutex_obtain_write mutex (mutex_value original)
      (mutex_recursive_count original) (mutex_holder original)
      (mutex_original_priority original) st = st).
  { unfold mutex_obtain_write, mutex_runtime_write.
    rewrite (rec_identity__recursive_acquire st.(os_mutexes) mutex original Hfind).
    destruct st; reflexivity. }
  pose proof (rec_borrow_world__recursive_acquire sg st mutex original
    (mutex_recursive_count original) (eq_sym PreH1) Hfind) as Hborrow.
  rewrite Hidentity in Hborrow. exact Hborrow.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_6 : _MutexObtain_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial : _MutexObtain_which_implies_wit_8_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_8 : _MutexObtain_which_implies_wit_8.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial : _MutexObtain_which_implies_wit_9_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply borrow_cleared_exstatus__early_status_failures; eassumption.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_9 : _MutexObtain_which_implies_wit_9.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial : _MutexObtain_which_implies_wit_10_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_10 : _MutexObtain_which_implies_wit_10.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial : _MutexObtain_which_implies_wit_11_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  set (st := mutex_task_status cached KOK held).
  assert (Hfind : mutex_delete_find_addr mutex st.(os_mutexes) = Some original).
  { unfold st, mutex_task_status.
    destruct (held.(os_tasks).(task_desc_map) cached); exact PreH2. }

  apply rec_borrow_world__recursive_acquire; [symmetry; assumption|exact Hfind].
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_11 : _MutexObtain_which_implies_wit_11.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial : _MutexObtain_which_implies_wit_12_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_12 : _MutexObtain_which_implies_wit_12.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial : _MutexObtain_which_implies_wit_13_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (Hm : os_mutexes (mutex_task_status cached KOK held) = os_mutexes held).
  { unfold mutex_task_status. destruct (task_desc_map (os_tasks held) cached); reflexivity. }
  assert (Hfind : mutex_delete_find_addr mutex (os_mutexes (mutex_task_status cached KOK held)) = Some original).
  { rewrite Hm. assumption. }
  subst mutex.
  eapply (borrow_mutex_slot__initial_status_holder _ _
    (fun m => let p := mutex_addr m in (&(p # "Mutex" ->ₛ "val")) # UShort |-> mutex_value m)
    _ original); [|exact Hfind].
  intros x m. unfold store_mutex. Intros_p Hm'.
  set (p := mutex_addr m) in *.
  cancel ((&(p # "Mutex" ->ₛ "val")) # UShort |-> mutex_value m).
  apply_sepcon_adjoint.
  split_pure_spatial; [sepcon_assoc_change; cancel|split_pures; dump_pre_spatial; tauto].
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_13 : _MutexObtain_which_implies_wit_13.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_1 : _MutexObtain_which_implies_wit_15_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (valid_store_ushort (&(mutex # "Mutex" ->ₛ "val")) (mutex_value original)).
  Intros_p Hrange.
  dump_pre_spatial. lia.
Qed.


Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial : _MutexObtain_which_implies_wit_15_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.


Lemma proof_of__MutexObtain_which_implies_wit_15 : _MutexObtain_which_implies_wit_15.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial.
  - Goal_apply proof_of__MutexObtain_which_implies_wit_15_split_goal_1.
Qed.


Lemma proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial : _MutexObtain_which_implies_wit_16_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  set (p := mutex_addr original).
  set (st := mutex_task_status cached KOK held).
  set (v := mutex_value original - 1).
  set (c := unsigned_last_nbits (mutex_recursive_count original + 1) 8).
  set (q := tsmCurPrio (tdSchedMember desc)).
  set (f := fun a => mutex_runtime_fields a v c cached q).
  set (wait := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (ms := os_mutexes st).
  set (newms := mutex_runtime_update p f ms).
  set (stable := os_mutex_stable sg).
  assert (Hms : mutex_delete_find_addr p ms = Some original).
  { unfold ms, st, p, mutex_task_status. rewrite PreH3. exact PreH2. }
  assert (Hdesc : task_desc_map (os_tasks st) cached = Some (set_task_desc_exstatus desc KOK)).
  { apply acquire_cleared_lookup__positive_acquire. exact PreH3. }
  pose proof (acquire_update_projections__positive_acquire p v c cached q ms)
    as [Hids [Hbucket Hpending]].
  fold f newms in Hids, Hbucket, Hpending.
  assert (Hmanager : mutex_manager newms = mutex_manager ms).
  { unfold mutex_manager. rewrite Hids. f_equal.
    apply map_ext. intro i. apply Hbucket. }
  lazymatch goal with |- _ |-- ?R => change (os_inv sg st |-- R) end.
  unfold os_inv at 1. fold wait ms stable.
  Intros_p Hworld.
  unfold mutex_inv at 1. Intros.
  unfold store_dll at 1. Intros firstnode lastnode.
  sep_apply_l_atomic (acquire_dllseg__positive_acquire wait ms original p v c cached q
    firstnode (mutex_list_head stable) (mutex_list_head stable) lastnode Hms).
  sep_apply_l_atomic (acquire_task_inv__positive_acquire sg st cached (set_task_desc_exstatus desc KOK) Hdesc).
  cbn [set_task_desc_exstatus tdSchedMember].
  fold p q.
  cancel (&(p # "Mutex" ->ₛ "val") # UShort |-> mutex_value original).
  cancel (&(p # "Mutex" ->ₛ "holder") # Ptr |-> mutex_holder original).
  cancel (&(p # "Mutex" ->ₛ "origin_prio") # UChar |-> mutex_original_priority original).
  cancel (&(p # "Mutex" ->ₛ "recursive_cnt") # UChar |-> mutex_recursive_count original).
  cancel (&(cached # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio") # UChar |-> q).
  apply_sepcon_adjoint.
  unfold os_inv.
  cbn [mutex_obtain_write mutex_runtime_write replace_mutexes os_tasks os_semaphores os_events os_dataqueues
    os_mutexes os_tick os_delays os_assign zombie_queue os_recycle os_idle os_isr os_exstatus].
  fold f newms wait stable.
  split_pure_spatial.
  - unfold mutex_inv.
    split_pure_spatial.
    + lazymatch goal with
      | |- _ |-- ?R => lazymatch R with context [mutex_manager ?M] => change (mutex_manager M) with (mutex_manager newms) end
      end.
      rewrite Hmanager.
      unfold store_dll at 1.
      Exists firstnode lastnode.
      split_pure_spatial.
      * sepcon_right_assoc.
        lazymatch goal with
        | |- _ |-- ?R => lazymatch R with context [task_inv ?SG ?S] =>
            change (task_inv SG S) with (task_inv sg (replace_mutexes newms st))
          end
        end.
        sep_apply_r_atomic (acquire_preserve_task_inv__positive_acquire sg st newms).
        sepcon_right_assoc.
        match goal with
        | |- context [wand ?A (task_inv _ _)] => sep_apply_r_atomic (derivable1_wand_elim2 A (task_inv sg st))
        end.
        sepcon_right_assoc.
        lazymatch goal with
        | |- ?L |-- ?R =>
          lazymatch L with context [wand ?A (dllseg ?F ?x ?px ?y ?py ?l)] =>
            let B := constr:(dllseg F x px y py l) in
            lazymatch R with context [dllseg ?F' ?x' ?px' ?y' ?py' ?l'] =>
                  change (dllseg F' x' px' y' py' l') with B
            end;
            sep_apply_r_atomic (derivable1_wand_elim2 A B)
          end
        end.
        change (tick_inv sg (mutex_obtain_write p v c cached q st)) with (tick_inv sg st).
        change (delay_inv sg (mutex_obtain_write p v c cached q st)) with (delay_inv sg st).
        change (assign_inv sg (mutex_obtain_write p v c cached q st)) with (assign_inv sg st).
        change (exstatus_inv sg (mutex_obtain_write p v c cached q st)) with (exstatus_inv sg st).
        sepcon_right_assoc. repeat progress cancel.
      * dump_pre_spatial.
        destruct H0 as [Hhead [Hlast [Hfirst Hall]]].
        repeat split; try assumption.
        exact (acquire_dll_nodes_nonzero__positive_acquire p v c cached q ms Hall).
    + dump_pre_spatial. assumption.
  - dump_pre_spatial. apply acquire_world_wf__positive_acquire. exact Hworld.
Qed.



Lemma proof_of__MutexObtain_which_implies_wit_16 : _MutexObtain_which_implies_wit_16.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial.
Qed.



Lemma proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial : _MutexObtain_which_implies_wit_17_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_17 : _MutexObtain_which_implies_wit_17.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial : _MutexObtain_which_implies_wit_18_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  eapply borrow_cleared_exstatus__early_status_failures; eassumption.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_18 : _MutexObtain_which_implies_wit_18.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial : _MutexObtain_which_implies_wit_19_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (derivable1_wand_elim2 (store_ushort (&(cached # "TaskDescriptor" ->ₛ "id" .ₛ "id")) rollback_id) (os_inv sg delayed)).
  cancel.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_19 : _MutexObtain_which_implies_wit_19.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial : _MutexObtain_which_implies_wit_20_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply (borrow_exstatus__rollback sg woken cached wd rc PreH1).
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_20 : _MutexObtain_which_implies_wit_20.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial : _MutexObtain_which_implies_wit_21_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply mutex_holder_cut__holder_recheck. assumption.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_21 : _MutexObtain_which_implies_wit_21.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial : _MutexObtain_which_implies_wit_23_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_23 : _MutexObtain_which_implies_wit_23.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial : _MutexObtain_which_implies_wit_24_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply borrow_exstatus_for_error__holder_recheck. assumption.
Qed.

Lemma proof_of__MutexObtain_which_implies_wit_24 : _MutexObtain_which_implies_wit_24.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial.
Qed.

Lemma proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic : LinklistSuspend_mutex_ic_entail_mutex_prio_ic.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before mutex waiting.
  split_pure_spatial.
  - cancel.
    Intros_r retval.
    apply derivable1_wand_sepcon_adjoint.
    Intros after_2.
    assert (Hstep1 : linklist_mutex_suspend_step mutex task 1 before retval after_2).
    { match goal with Hflag : flag = 1 |- _ =>
        rewrite <- Hflag; assumption
      end. }
    match goal with
    | Htask : task = assignRunningTask (os_assign before),
      Hrun : current_task_running before |- _ =>
        destruct (mutex_prio_step_success__pend_setup mutex task before retval after_2 Htask Hrun Hstep1)
          as [Hv Hprio]
    end.
    Exists after_2.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; assumption.
  - split_pures; dump_pre_spatial; assumption.
Qed.

