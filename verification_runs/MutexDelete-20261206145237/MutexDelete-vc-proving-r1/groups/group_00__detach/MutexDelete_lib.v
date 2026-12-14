From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import MonadErr Monad MonadNotation.
Local Open Scope monad.
(** Continuation after the existing OC waiter-resume call. *)
Definition mutex_delete_after_resume (sg : StableGlobalState) (p : addr)
    : program (VarGlobalState -> Prop) unit :=
  assertS (mutex_detach_entry_condition sg p) ;;
  task_atomic_cmd (abs_mutex_detach_locked p) ;;
  ret tt.


From Coq Require Import Lia.

Lemma nodup_middle__detach {A : Type} (pre : list A) a post :
  NoDup (pre ++ a :: post) -> ~ In a (pre ++ post).
Proof.
  induction pre as [|x pre IH]; simpl; intros H.
  - inversion H; assumption.
  - inversion H as [|? ? Hnot Htail]; subst.
    intros [Heq|Hin].
    + subst x. apply Hnot. apply in_or_app. right. now left.
    + apply (IH Htail Hin).
Qed.

Lemma remove_id_middle__detach (pre post : list Z) id :
  ~ In id (pre ++ post) ->
  IDNode.idlist_remove id (pre ++ id :: post) = pre ++ post.
Proof.
  intros H. unfold IDNode.idlist_remove.
  rewrite remove_app.
  simpl. destruct (Z.eq_dec id id); [|contradiction].
  rewrite !notin_remove; auto.
  all: intros Hin; apply H; apply in_or_app; auto.
Qed.

Lemma bucket_drop_middle__detach (pre post : list MutexAbs) m k :
  ~ In (mutex_id m) (map mutex_id (pre ++ post)) ->
  IDNode.idnodes_remove_id (mutex_id m)
    (map mutex_idnode (filter (fun x => (mutex_id x mod 16 =? k)%Z) (pre ++ m :: post))) =
  map mutex_idnode (filter (fun x => (mutex_id x mod 16 =? k)%Z) (pre ++ post)).
Proof.
  induction pre as [|x pre IH]; intro H.
  - cbn [app filter].
    assert (Hkeep : forall l, (forall n, In n l -> idnode_id n <> mutex_id m) ->
      IDNode.idnodes_remove_id (mutex_id m) l = l).
    { induction l as [|y l IHl]; intros Hnone; simpl; auto.
      destruct (Z.eq_dec (idnode_id y) (mutex_id m)) as [Heq|Hneq].
      - exfalso. exact (Hnone y (or_introl eq_refl) Heq).
      - f_equal. apply IHl. intros n Hin. apply Hnone. now right. }
    assert (Hkeep' : IDNode.idnodes_remove_id (mutex_id m)
        (map mutex_idnode (filter (fun x => (mutex_id x mod 16 =? k)%Z) post)) =
        map mutex_idnode (filter (fun x => (mutex_id x mod 16 =? k)%Z) post)).
    { apply Hkeep. intros n Hin Heq. apply in_map_iff in Hin as [y [Hy Hin]].
      subst n. change (mutex_id y = mutex_id m) in Heq.
      apply H. rewrite <- Heq. apply in_map. now apply filter_In in Hin as [Hin _]. }
    destruct (mutex_id m mod 16 =? k)%Z; [|exact Hkeep'].
    simpl. destruct (Z.eq_dec (mutex_id m) (mutex_id m)); [exact Hkeep'|contradiction].
  - simpl app in *. simpl map in H.
    cbn [filter]; destruct (mutex_id x mod 16 =? k)%Z.
    + cbn [map IDNode.idnodes_remove_id]. change (idnode_id (mutex_idnode x)) with (mutex_id x).
      destruct (Z.eq_dec (mutex_id x) (mutex_id m)).
      * exfalso. apply H. now left.
      * f_equal. apply IH. intros Hin. apply H. now right.
    + apply IH. intros Hin. apply H. now right.
Qed.

Lemma bucket_filter_no_insert__detach (pre post : list MutexAbs) m k :
  (mutex_id m mod 16)%Z <> k ->
  filter (fun x => (mutex_id x mod 16 =? k)%Z) (pre ++ m :: post) =
  filter (fun x => (mutex_id x mod 16 =? k)%Z) (pre ++ post).
Proof.
  intro Hne. rewrite !filter_app. cbn [filter]. rewrite Z.eqb_neq in * || idtac.
  replace (mutex_id m mod 16 =? k)%Z with false by (symmetry; now apply Z.eqb_neq).
  reflexivity.
Qed.

Lemma remove_mutex_middle__detach (pre post : list MutexAbs) m :
  ~ In (mutex_addr m) (map mutex_addr pre) ->
  mutex_delete_remove (mutex_addr m) (pre ++ m :: post) = pre ++ post.
Proof.
  induction pre as [|x pre IH]; intro H.
  - simpl. destruct (Z.eq_dec (mutex_addr m) (mutex_addr m)); congruence.
  - simpl in *. destruct (Z.eq_dec (mutex_addr x) (mutex_addr m)).
    + exfalso. apply H. now left.
    + f_equal. apply IH. intros Hin. apply H. now right.
Qed.

Lemma idnode_membership__detach (sm : StableIdmanager)
  (pre post : list MutexAbs) m node :
  hoffset sm = 16%Z ->
  ~ In (mutex_id m) (map mutex_id (pre ++ post)) ->
  idmanager_contains sm (mutex_manager (pre ++ m :: post)) (mutex_id m) node ->
  node = idnode_addr (mutex_idnode m).
Proof.
  intros Hoff Hno Hin.
  unfold idmanager_contains, mutex_manager in Hin.
  cbn [idbuckets] in Hin. rewrite Hoff in Hin.
  unfold ListLib.Base.Positional.Znth in Hin.
  pose proof (Z.mod_pos_bound (mutex_id m) 16 ltac:(lia)) as Hbound.
  generalize Hin. clear Hin.
  set (idx := Z.to_nat (mutex_id m mod 16)).
  set (buckets := map (fun i => map mutex_idnode
     (filter (fun x => (mutex_id x mod 16 =? Z.of_nat i)%Z) (pre ++ m :: post))) (seq 0 16)).
  assert (Hi : (idx < length buckets)%nat).
  { unfold buckets. rewrite length_map, length_seq.
    unfold idx. apply Nat2Z.inj_lt. rewrite Z2Nat.id by lia. lia. }
  pose proof (nth_In buckets nil Hi) as HinBucket.
  unfold buckets in HinBucket.
  apply in_map_iff in HinBucket as [i [HiBucket _]].
  unfold buckets. rewrite <- HiBucket. intro Hin.
  apply in_map_iff in Hin as [x [Hx Hin]].
  apply filter_In in Hin as [Hin _].
  assert (Hid : mutex_id x = mutex_id m) by (inversion Hx; reflexivity).
  apply in_app_or in Hin as [Hin|[Heq|Hin]].
  - exfalso. apply Hno. rewrite <- Hid. apply in_map. apply in_or_app. auto.
  - subst x. inversion Hx. reflexivity.
  - exfalso. apply Hno. rewrite <- Hid. apply in_map. apply in_or_app. auto.
Qed.

Lemma manager_drop_middle__detach (sm : StableIdmanager) (pre post : list MutexAbs) m :
  hoffset sm = 16%Z ->
  ~ In (mutex_id m) (map mutex_id (pre ++ post)) ->
  IDNode.idmanager_remove sm (mutex_manager (pre ++ m :: post)) (mutex_id m) =
    mutex_manager (pre ++ post).
Proof.
  intros Hoffset Hno.
  unfold IDNode.idmanager_remove, mutex_manager, IDNode.idmanager_remove_bucket.
  cbn [idlist idbuckets]. rewrite Hoffset.
  f_equal.
  - rewrite !map_app in *. cbn [map]. now apply remove_id_middle__detach.
  - pose proof (Z.mod_pos_bound (mutex_id m) 16 ltac:(lia)) as Hb.
    assert (Hcases : mutex_id m mod 16 = 0 \/ mutex_id m mod 16 = 1 \/
      mutex_id m mod 16 = 2 \/ mutex_id m mod 16 = 3 \/ mutex_id m mod 16 = 4 \/
      mutex_id m mod 16 = 5 \/ mutex_id m mod 16 = 6 \/ mutex_id m mod 16 = 7 \/
      mutex_id m mod 16 = 8 \/ mutex_id m mod 16 = 9 \/ mutex_id m mod 16 = 10 \/
      mutex_id m mod 16 = 11 \/ mutex_id m mod 16 = 12 \/ mutex_id m mod 16 = 13 \/
      mutex_id m mod 16 = 14 \/ mutex_id m mod 16 = 15) by lia.
    repeat destruct Hcases as [Hcase|Hcases]; try rename Hcases into Hcase;
      rewrite Hcase;
      unfold ListLib.Base.Positional.Znth, ListLib.Base.Positional.replace_Znth;
      repeat match goal with
      | |- context[Z.to_nat ?i] =>
          let n := eval vm_compute in (Z.to_nat i) in change (Z.to_nat i) with n
      end;
      cbn [seq map Z.of_nat ListLib.Base.Positional.replace_nth nth];
      rewrite bucket_drop_middle__detach by exact Hno;
      repeat rewrite bucket_filter_no_insert__detach by lia;
      reflexivity.
Qed.

Lemma detach_world__detach sg st pre post m :
  os_mutexes st = pre ++ m :: post ->
  mutex_pending_addrs m = nil ->
  os_world_wf sg st ->
  os_world_wf sg (replace_mutexes (pre ++ post) st).
Proof.
  intros Hlist Hemp H.
  assert (Howners : os_sched_owners (replace_mutexes (pre ++ post) st) =
    os_sched_owners st).
  { unfold os_sched_owners. cbn. rewrite Hlist.
    unfold mutex_waiters. rewrite !map_app, !concat_app. simpl. now rewrite Hemp. }
  destruct H as [Hctx Hrec Hidle Hnodup Hdomain].
  constructor.
  - exact Hctx.
  - unfold service_slot_wf in *. simpl.
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrec as [desc Hd]. exists desc. destruct Hd; constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros a Ha.
    unfold service_slot_wf in *. destruct (service_phase a); try assumption.
    destruct Ha as [desc Hd]. exists desc. destruct Hd; constructor; assumption.
  - now rewrite Howners.
  - intros t. rewrite Howners. apply Hdomain.
Qed.

Lemma detach_safe__detach sg p seen held after removed X :
  Crtos_RTrans seen held ->
  current_task_running held ->
  (abs_mutex_detach_locked p).(nrm) held removed after ->
  safeExec (LastSeen seen) (mutex_delete_after_resume sg p) X ->
  safeExec (LastSeen after) (ret tt) X.
Proof.
  intros Hrel Hrun Hstep Hsafe.
  change (safeExec (LastSeen seen)
    (assertS (mutex_detach_entry_condition sg p) ;;
       task_atomic_cmd (abs_mutex_detach_locked p) ;; ret tt) X) in Hsafe.
  apply safeExec_assertS_seq in Hsafe.
  eapply (highstepend_derive
    (task_atomic_cmd (abs_mutex_detach_locked p) ;; ret tt)
    (fun states => mutex_detach_entry_condition sg p states /\ LastSeen seen states)
    (LastSeen after)).
  - exists tt. intros states [_ Hseen].
    exists (Crtos_RTrans after). split; [|unfold LastSeen; intro st; split; intro H; exact H].
    exists removed, (Crtos_RTrans after). split.
    + apply (task_atomic_cmd_intro (abs_mutex_detach_locked p) states held removed).
      * apply (proj2 (Hseen held)). exact Hrel.
      * exact Hrun.
      * exact Hstep.
    + split; reflexivity.
  - exact Hsafe.
Qed.
