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
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_2 : _SemaphoreObtain_entail_wit_3_1_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_spatial : _SemaphoreObtain_entail_wit_3_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1 : _SemaphoreObtain_entail_wit_3_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_1 : _SemaphoreObtain_entail_wit_3_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_2 : _SemaphoreObtain_entail_wit_3_2_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_spatial : _SemaphoreObtain_entail_wit_3_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2 : _SemaphoreObtain_entail_wit_3_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_4_1 : _SemaphoreObtain_entail_wit_4_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_4_2 : _SemaphoreObtain_entail_wit_4_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_4_3 : _SemaphoreObtain_entail_wit_4_3.
Proof. Admitted.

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
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_3 : _SemaphoreObtain_which_implies_wit_3.
Proof. Admitted.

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

