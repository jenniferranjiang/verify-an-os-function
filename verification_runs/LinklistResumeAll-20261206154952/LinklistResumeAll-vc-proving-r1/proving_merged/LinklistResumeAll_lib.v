From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.

Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
From SimpleC.SL Require Import Mem.

(** The selected published object and its exact current waiting order. *)
Definition resume_queue_pending (queue : ResumeAllQueue)
    (st : VarGlobalState) (waiting : list addr) : Prop :=
  match queue with
  | ResumeMutex p =>
      exists m, mutex_delete_find_addr p st.(os_mutexes) = Some m /\
        m.(mutex_pending_addrs) = waiting
  | ResumeSemaphore p =>
      exists s, In s st.(os_semaphores) /\ s.(semaphore_addr) = p /\
        s.(semaphore_pending_addrs) = waiting
  | ResumeEvent p =>
      exists e, In e st.(os_events) /\ e.(event_addr) = p /\
        e.(event_pending_addrs) = waiting
  end.

(** The unprocessed suffix stays in the published object's own queue. Its
    verified completion must yield the whole batch effect from lock entry. *)
Definition resume_queue_progress (queue : ResumeAllQueue)
    (initial current : VarGlobalState) (remaining : list addr) : Prop :=
  forall final, resume_queue_pending queue final nil ->
    (match queue with
     | ResumeMutex p => mutex_delete_resume_waiters p remaining current final
     | ResumeSemaphore p => semaphore_resume_all_steps p remaining current final
     | ResumeEvent p => exists e, In e current.(os_events) /\
         e.(event_addr) = p /\ e.(event_pending_addrs) = remaining /\
         event_resume_all_steps e.(event_id) p remaining current final
     end) ->
    resume_all_queue_effect queue initial final.

Require Import Coq.Strings.String.
From SimpleC.SL Require Import SeparationLogic.
Require Import Logic.LogicGenerator.demo932.Interface.
Local Open Scope string.
Local Open Scope sac.

(** Restore the invariant after returning the borrowed next, exstatus or ID
    cell. Keeping the address/value as separate logical arguments allows
    symbolic execution to compare them on the empty and nonempty paths. *)
Definition mutex_resume_next_restore (sg : StableGlobalState)
    (st : VarGlobalState) (head next : addr) : Assertion :=
  (&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next) -* os_inv sg st.
Definition mutex_resume_exstatus_restore (sg : StableGlobalState)
    (st : VarGlobalState) (task value : Z) : Assertion :=
  (&(task # "TaskDescriptor" ->ₛ "exstatus") # Int |-> value) -* os_inv sg st.
Definition mutex_resume_id_restore (sg : StableGlobalState)
    (st : VarGlobalState) (task id : Z) : Assertion :=
  (&(task # "TaskDescriptor" ->ₛ "id" .ₛ "id") # UShort |-> id) -* os_inv sg st.

(** The first pointer read from a selected waiting list either denotes the
    sentinel of an empty queue or an aligned, registered suspended task. *)
Definition resume_next_select (st : VarGlobalState)
    (head : addr) (waiting : list addr) (next : addr) : Prop :=
  (waiting = nil /\ next = head) \/
  exists first tail d,
    waiting = first :: tail /\
    next = sched_link_of first /\ next <> head /\
    addr_aligned first ALIGN_SIZE /\
    st.(os_tasks).(task_desc_map) first = Some d /\
    d.(tdSchedMember).(tsmStat) = TSK_SUSPEND.

(** Address uniqueness for the selected owner class, derivable from its
    management DLL. It lets head wakeup identify the precise object update. *)
Definition resume_queue_unique (queue : ResumeAllQueue)
    (st : VarGlobalState) : Prop :=
  match queue with
  | ResumeMutex _ => NoDup (map mutex_addr st.(os_mutexes))
  | ResumeSemaphore _ => NoDup (map semaphore_addr st.(os_semaphores))
  | ResumeEvent _ => NoDup (map event_addr st.(os_events))
  end.


From Coq Require Import Lia.
From Coq Require Import Logic.FunctionalExtensionality Logic.Classical micromega.Lia.
From Coq Require Import Sorting.Permutation micromega.Lia.
Lemma same_id_in_bucket__specs_and_constants :
  forall (nodes : list IdNodeAbs) id p q,
    NoDup (IDNode.idnode_ids nodes) ->
    In (Build_IdNodeAbs id p) nodes ->
    In (Build_IdNodeAbs id q) nodes ->
    p = q.
Proof.
  induction nodes as [|node tail IH]; intros id p q Hnd Hp Hq.
  - contradiction.
  - change (NoDup (idnode_id node :: IDNode.idnode_ids tail)) in Hnd.
    inversion Hnd as [|? ? Hnot Htail]; subst.
    destruct Hp as [Hp|Hp], Hq as [Hq|Hq].
    + congruence.
    + subst node. exfalso. apply Hnot.
      unfold IDNode.idnode_ids. exact (in_map idnode_id _ _ Hq).
    + subst node. exfalso. apply Hnot.
      unfold IDNode.idnode_ids. exact (in_map idnode_id _ _ Hp).
    + eapply IH; eauto.
Qed.
Lemma task_id_lookup_unique__specs_and_constants :
  forall sg st id t,
    get_task_with_idnode_success sg st id t ->
    os_inv sg st |-- “ forall u, get_task_with_idnode_success sg st id u -> u = t ”.
Proof.
  intros sg st id t Ht.
  unfold os_inv, task_inv, IDNode.store_idmanager.
  Intros_p Hworld. Intros_p Htasks. Intros_p Hbuckets.
  dump_pre_spatial.
  intros u Hu.
  unfold get_task_with_idnode_success in Ht, Hu.
  destruct Ht as [_ [_ [p [Hp [HinP _]]]]].
  destruct Hu as [_ [_ [q [Hq [HinQ _]]]]].
  destruct Hbuckets as [_ [_ [_ [Hnodes _]]]].
  assert (Hnd : NoDup (IDNode.idnode_ids
    (Znth (IDNode.idmanager_bucket_index sg.(os_task_stable).(task_stable_ids) id)
      st.(os_tasks).(task_idmanager_abs).(idbuckets) nil))).
  { unfold Znth.
    match goal with |- context [nth ?i ?buckets nil] =>
      destruct (Compare_dec.lt_dec i (List.length buckets)) as [Hlt|Hge];
      [pose proof ((proj1 (@Forall_nth _ _ _)) Hnodes i nil Hlt) as Hbucket
      |rewrite nth_overflow by lia]
    end.
    - destruct Hbucket as [[_ Hnd] _]. exact Hnd.
    - constructor. }
  pose proof (same_id_in_bucket__specs_and_constants _ _ _ _ Hnd HinP HinQ) as Heq.
  subst p q.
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
  rewrite !Hconst in Heq.
  symmetry. exact Heq.
Qed.
Lemma rest_transfer__batch_entry : forall (T U : Z -> option TaskDescriptorAbs),
 (forall x, option_map (fun d => tsmRestTimeslice (tdSchedMember d)) (T x) =
            option_map (fun d => tsmRestTimeslice (tdSchedMember d)) (U x)) ->
 forall node ticks, ready_node_rest_timeslice T node ticks ->
 ready_node_rest_timeslice U node ticks.
Proof.
 intros T U H node ticks [d [[Hnz [Hptr Hd]] [Hal Hticks]]].
 specialize (H (getData node)). rewrite Hd in H.
 destruct (U (getData node)) as [d'|] eqn:Hu; [|discriminate].
 cbn in H. injection H as Hrest.
 exists d'. unfold ready_node_task_desc.
 repeat split; try assumption; congruence.
Qed.
Lemma rrr_transfer__batch_entry : forall (T U : Z -> option TaskDescriptorAbs),
 (forall x, option_map (fun d => tsmRestTimeslice (tdSchedMember d)) (T x) =
            option_map (fun d => tsmRestTimeslice (tdSchedMember d)) (U x)) ->
 forall sched node before after,
 rrr_bucket_insert T sched node before after ->
 rrr_bucket_insert U sched node before after.
Proof.
 intros T U H sched node before after [[Hadv Hord]|[Hadv Heq]].
 - left. split; [assumption|].
   destruct Hord as [prefix [suffix [Hb [Ha [Hpre Hsuf]]]]].
   exists prefix, suffix. repeat split; try assumption.
   + eapply Forall_impl; [|exact Hpre]. intros n [ticks [Hr Hle]].
     exists ticks. split; [eapply rest_transfer__batch_entry; eauto|exact Hle].
   + destruct suffix as [|first suffix]; [exact I|].
     destruct Hsuf as [ticks [Hr Hgt]]. exists ticks.
     split; [eapply rest_transfer__batch_entry; eauto|exact Hgt].
 - right. auto.
Qed.
Lemma assign_transfer__batch_entry : forall T U task d e before after,
 (forall x, option_map (fun a => tsmRestTimeslice (tdSchedMember a)) (T x) =
            option_map (fun a => tsmRestTimeslice (tdSchedMember a)) (U x)) ->
 U task = Some e ->
 set_task_desc_woken (set_task_desc_exstatus d (-1)) =
 set_task_desc_woken (set_task_desc_exstatus e (-1)) ->
 assign_insert_step_ic T task d before after ->
 assign_insert_step_ic U task e before after.
Proof.
 intros T U task d e before after Hrest Hu Hsched
 [[Hd Hprio] [Halign [Hnz [bucket [Hinsert Hafter]]]]].
 pose proof (f_equal (fun k => tsmCurPrio (tdSchedMember k)) Hsched) as Hprioeq.
 pose proof (f_equal (fun k => tsmAdvanceCnt (tdSchedMember k)) Hsched) as Hadveq.
 pose proof (f_equal (fun k => tsmRestTimeslice (tdSchedMember k)) Hsched) as Hresteq.
 pose proof (f_equal (fun k => tsmBitmapColumn (tdSchedMember k)) Hsched) as Hbit.
 cbn in Hprioeq, Hadveq, Hresteq, Hbit.
 unfold assign_insert_step_ic. split; [split; [exact Hu|congruence]|].
 split; [exact Halign|]. split; [exact Hnz|]. exists bucket.
 change (tsmCurPrio (tdSchedMember d) = tsmCurPrio (tdSchedMember e)) in Hprioeq.
 change (tsmAdvanceCnt (tdSchedMember d) = tsmAdvanceCnt (tdSchedMember e)) in Hadveq.
 change (tsmRestTimeslice (tdSchedMember d) = tsmRestTimeslice (tdSchedMember e)) in Hresteq.
 change (tsmBitmapColumn (tdSchedMember d) = tsmBitmapColumn (tdSchedMember e)) in Hbit.
 split.
 - unfold rrr_bucket_insert in *.
   cbn [set_sched_member_status] in *. cbn in Hinsert |- *.
   rewrite <- Hprioeq, <- Hadveq, <- Hresteq.
   destruct Hinsert as [[Ha Ho]|[Ha ->]]; [left|right; auto].
   split; [exact Ha|].
   assert (HR : forall x,
      option_map (fun d => tsmRestTimeslice (tdSchedMember d))
        (update_task_desc_map task (set_task_desc_ready d) T x) =
      option_map (fun d => tsmRestTimeslice (tdSchedMember d))
        (update_task_desc_map task (set_task_desc_ready e) U x)).
   { intro x. unfold update_task_desc_map. destruct (Z.eq_dec x task);
       [change (Some (tsmRestTimeslice (tdSchedMember d)) =
                Some (tsmRestTimeslice (tdSchedMember e))); now rewrite Hresteq|apply Hrest]. }
   destruct Ho as [prefix [suffix [Hb [Hr [Hpre Hsuf]]]]].
   exists prefix, suffix. repeat split; try assumption.
   + eapply Forall_impl; [|exact Hpre]. intros n [ticks [HR0 Hle]].
     exists ticks. split; [eapply rest_transfer__batch_entry; eauto|exact Hle].
   + destruct suffix as [|first suffix]; [exact I|].
     destruct Hsuf as [ticks [HR0 Hgt]]. exists ticks.
     split; [eapply rest_transfer__batch_entry; eauto|exact Hgt].
 - unfold assign_insert_ready_vector_after, assign_policy_insert_ready_vector,
     assign_policy_highest_after in *.
   cbn in Hafter |- *. now rewrite <- Hprioeq, <- Hbit.
Qed.
Lemma normalized_lookup__batch_entry : forall (T U : Z -> option TaskDescriptorAbs),
 (forall x, option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (T x) =
            option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (U x)) ->
 forall task d, T task = Some d ->
 exists e, U task = Some e /\
 set_task_desc_woken (set_task_desc_exstatus d (-1)) =
 set_task_desc_woken (set_task_desc_exstatus e (-1)).
Proof.
 intros T U H task d Hd. specialize (H task). rewrite Hd in H.
 destruct (U task) as [e|] eqn:He; [|discriminate].
 exists e. split; [reflexivity|].
 exact (f_equal (fun x => match x with Some y => y | None => d end) H).
Qed.
Lemma normalized_rest__batch_entry : forall (T U : Z -> option TaskDescriptorAbs),
 (forall x, option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (T x) =
            option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (U x)) ->
 forall x, option_map (fun d => tsmRestTimeslice (tdSchedMember d)) (T x) =
            option_map (fun d => tsmRestTimeslice (tdSchedMember d)) (U x).
Proof.
 intros T U H x. specialize (H x).
 destruct (T x) as [d|], (U x) as [e|]; try discriminate; try reflexivity.
 apply (f_equal (option_map (fun a => tsmRestTimeslice (tdSchedMember a)))) in H.
 exact H.
Qed.
Lemma ready_fold_transfer__batch_entry : forall waiting T U P Q,
 (forall x, option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (T x) =
            option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (U x)) ->
 (forall r, P r -> Q r) ->
 forall after,
 fold_left (fun states task => fun r => exists b d,
   states b /\ T task = Some d /\ assign_insert_step_ic T task d b r) waiting P after ->
 fold_left (fun states task => fun r => exists b d,
   states b /\ U task = Some d /\ assign_insert_step_ic U task d b r) waiting Q after.
Proof.
 intros waiting. induction waiting as [|task tail IH]; intros T U P Q Hnorm Hpq after H.
 - apply Hpq, H.
 - cbn in *. eapply IH; [exact Hnorm| |exact H].
   intros r [b [d [Hb [Hd Hins]]]].
   destruct (normalized_lookup__batch_entry T U Hnorm task d Hd)
     as [e [He Hsched]].
   exists b, e. split; [apply Hpq, Hb|].
   split; [exact He|].
   eapply (assign_transfer__batch_entry T U task d e b r).
   + exact (normalized_rest__batch_entry T U Hnorm).
   + exact He.
   + exact Hsched.
   + exact Hins.
Qed.
Lemma normalized_update__batch_entry : forall T task d,
 T task = Some d ->
 forall x,
 option_map (fun a => set_task_desc_woken (set_task_desc_exstatus a (-1)))
  (update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus d (-1))) T x) =
 option_map (fun a => set_task_desc_woken (set_task_desc_exstatus a (-1))) (T x).
Proof.
 intros T task d Hd x. unfold update_task_desc_map.
 destruct (Z.eq_dec x task); [subst x; rewrite Hd|reflexivity].
 destruct d as [a b c e s f g h i j]. destruct s. reflexivity.
Qed.
Lemma steps_task_facts__batch_entry :  forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall task tail before after, R (task :: tail) before after ->
   exists middle desc,
     R tail middle after /\
     task_desc_map (os_tasks before) task = Some desc /\
     tsmStat (tdSchedMember desc) = TSK_SUSPEND /\
     task_desc_map (os_tasks middle) =
       update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus desc (-1)))
           (task_desc_map (os_tasks before)) /\
     assign_insert_step_ic (task_desc_map (os_tasks before)) task desc
         (assignReadyVector (os_assign before)) (assignReadyVector (os_assign middle)) /\
     (exists marked ds, marked.(os_delays) = before.(os_delays) /\
                 ktask_unset_delay_step desc.(tdDelay) marked ds /\
                 middle.(os_delays) = ds.(os_delays))) ->
 forall waiting before after,
 R waiting before after ->
 NoDup waiting /\
 Forall (fun task => exists desc,
 task_desc_map (os_tasks before) task = Some desc /\
 tsmStat (tdSchedMember desc) = TSK_SUSPEND) waiting /\
 task_desc_map (os_tasks after) =
 resume_all_task_map (task_desc_map (os_tasks before)) waiting.
Proof.
 intros R Hnil Hcons waiting. induction waiting as [|task tail IH]; intros before after Hsteps.
 - apply Hnil in Hsteps. subst after. split; [constructor|].
   split; [constructor|]. apply functional_extensionality. intro x.
   unfold resume_all_task_map. cbn. destruct (task_desc_map (os_tasks before) x); reflexivity.
 - destruct (Hcons _ _ _ _ Hsteps) as [middle [desc [Hstep [Hd [Hs [Hmap _]]]]]].
   destruct (IH _ _ Hstep) as [Hnd [Hall Hfinal]].
   assert (Hnot : ~ In task tail).
   { intro Hin. rewrite Forall_forall in Hall.
     destruct (Hall task Hin) as [d [Hd' Hs']].
     rewrite Hmap in Hd'. unfold update_task_desc_map in Hd'.
     destruct (Z.eq_dec task task); [|contradiction].
     injection Hd' as <-. discriminate. }
   assert (Horig : Forall (fun t => exists d,
     task_desc_map (os_tasks before) t = Some d /\
     tsmStat (tdSchedMember d) = TSK_SUSPEND) tail).
   { apply Forall_forall. intros t Hin.
     rewrite Forall_forall in Hall.
     destruct (Hall t Hin) as [d [Hd' Hs']].
     exists d. split; [|exact Hs'].
     rewrite Hmap in Hd'. unfold update_task_desc_map in Hd'.
     destruct (Z.eq_dec t task); [subst; contradiction|exact Hd']. }
   split; [constructor; assumption|].
   split; [constructor; [eauto|exact Horig]|].
   rewrite Hfinal, Hmap.
   apply functional_extensionality. intro x.
   unfold resume_all_task_map, update_task_desc_map.
   destruct (Z.eq_dec x task) as [->|Hneq].
   + rewrite Hd. destruct (in_dec Z.eq_dec task tail) as [Hin|Hout]; [contradiction|].
     destruct (in_dec Z.eq_dec task (task :: tail)) as [Hinall|Houtall]; [reflexivity|].
     exfalso. apply Houtall. now left.
   + destruct (task_desc_map (os_tasks before) x); [|reflexivity].
     destruct (in_dec Z.eq_dec x tail) as [Hin|Hout];
       destruct (in_dec Z.eq_dec x (task :: tail)) as [Hinall|Houtall]; try reflexivity.
     * exfalso. apply Houtall. now right.
     * exfalso. apply Hout. destruct Hinall; congruence.
Qed.
Lemma steps_ready__batch_entry :  forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall task tail before after, R (task :: tail) before after ->
   exists middle desc,
     R tail middle after /\
     task_desc_map (os_tasks before) task = Some desc /\
     tsmStat (tdSchedMember desc) = TSK_SUSPEND /\
     task_desc_map (os_tasks middle) =
       update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus desc (-1)))
           (task_desc_map (os_tasks before)) /\
     assign_insert_step_ic (task_desc_map (os_tasks before)) task desc
         (assignReadyVector (os_assign before)) (assignReadyVector (os_assign middle)) /\
     (exists marked ds, marked.(os_delays) = before.(os_delays) /\
                 ktask_unset_delay_step desc.(tdDelay) marked ds /\
                 middle.(os_delays) = ds.(os_delays))) ->
 forall waiting before after,
 R waiting before after ->
 resume_all_ready (task_desc_map (os_tasks before)) waiting
  (assignReadyVector (os_assign before)) (assignReadyVector (os_assign after)).
Proof.
 intros R Hnil Hcons waiting. induction waiting as [|task tail IH]; intros before after Hsteps.
 - apply Hnil in Hsteps. subst after. reflexivity.
 - destruct (Hcons _ _ _ _ Hsteps) as [middle [d [Htail [Hd [Hs [Hmap [Hfirst _]]]]]]].
   pose proof (IH _ _ Htail) as Hreadytail.
   assert (Hnorm : forall x,
      option_map (fun a => set_task_desc_woken (set_task_desc_exstatus a (-1)))
        (task_desc_map (os_tasks middle) x) =
      option_map (fun a => set_task_desc_woken (set_task_desc_exstatus a (-1)))
        (task_desc_map (os_tasks before) x)).
   { rewrite Hmap. apply normalized_update__batch_entry, Hd. }
   unfold resume_all_ready in *. cbn.
   eapply ready_fold_transfer__batch_entry; [exact Hnorm| |exact Hreadytail].
   intros r ->. exists (assignReadyVector (os_assign before)), d.
   split; [reflexivity|]. split; [exact Hd|exact Hfirst].
Qed.
Lemma dllseg_conflict__batch_entry : forall A (storeA : addr -> A -> Assertion)
 l x px y py q v,
 In q (map (@getPtr A) l) ->
 (&(q # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> v) **
 DLL.dllseg storeA x px y py l |-- “ False ”.
Proof.
 intros A storeA l. induction l as [|n tail IH]; intros x px y py q v Hin.
 - contradiction.
 - cbn in Hin. cbn [DLL.dllseg]. Intros z. subst x. fold (DLL.dllseg storeA z (getPtr n) y py tail).
   destruct Hin as [Heq|Hin].
   + subst q.
     prop_apply_p (dup_store_ptr
       (&(((getPtr n)) # "SysDoubleLinklistNode" ->ₛ "node_prev")) v px).
     Intros_p Hfalse. contradiction.
   + prop_apply_p (IH z (getPtr n) y py q v Hin).
     Intros_p Hfalse. contradiction.
Qed.
Lemma dllseg_nodup__batch_entry : forall A (storeA : addr -> A -> Assertion)
 l x px y py,
 DLL.dllseg storeA x px y py l |-- “ NoDup (map (@getPtr A) l) ”.
Proof.
 intros A storeA l. induction l as [|n tail IH]; intros x px y py.
 - cbn [DLL.dllseg]. Intros. dump_pre_spatial. constructor.
 - cbn [DLL.dllseg]. Intros z. fold (@DLL.dllseg A storeA). subst x.
   prop_apply_p (IH z (getPtr n) y py).
   Intros_p Hnd.
   destruct (in_dec Z.eq_dec (getPtr n) (map (@getPtr A) tail)) as [Hin|Hnot].
   + prop_apply_p (dllseg_conflict__batch_entry A storeA tail
       z (getPtr n) y py (getPtr n) px Hin).
     Intros_p Hfalse. contradiction.
   + dump_pre_spatial. constructor; assumption.
Qed.
Lemma dll_nodup__batch_entry : forall A (storeA : addr -> A -> Assertion) head l,
 DLL.store_dll storeA head l |-- “ NoDup (map (@getPtr A) l) ”.
Proof.
 intros. unfold DLL.store_dll. Intros h pt.
 prop_apply_p (dllseg_nodup__batch_entry A storeA l h head head pt).
 Intros_p Hnd. dump_pre_spatial. exact Hnd.
Qed.
Lemma dll_conflict__batch_entry : forall A (storeA : addr -> A -> Assertion)
 l head q v,
 In q (map (@getPtr A) l) ->
 (&(q # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> v) **
 DLL.store_dll storeA head l |-- “ False ”.
Proof.
 intros. unfold DLL.store_dll. Intros h pt.
 prop_apply_p (dllseg_conflict__batch_entry A storeA l h head head pt q v H).
 Intros_p Hfalse. contradiction.
Qed.
Lemma delay_disjoint__batch_entry : forall inactive active head,
 store_map store_inactive_delay inactive **
 DLL.store_dll store_delay_info head active |--
 “ (forall delay info, inactive delay = Some info ->
    ~ In (&(delay # "Delay" ->ₛ "link")) (map (@getPtr TaskDelayAbs) active)) ”.
Proof.
 intros inactive active head.
 destruct (classic (forall delay info, inactive delay = Some info ->
    ~ In (&(delay # "Delay" ->ₛ "link")) (map (@getPtr TaskDelayAbs) active))) as [Hgood|Hbad].
 - dump_pre_spatial. exact Hgood.
 - apply not_all_ex_not in Hbad. destruct Hbad as [delay Hbad].
   apply not_all_ex_not in Hbad. destruct Hbad as [info Hbad].
   assert (Hlookup : inactive delay = Some info) by tauto.
   assert (Hin : In (&(delay # "Delay" ->ₛ "link")) (map (@getPtr TaskDelayAbs) active)) by tauto.
   sep_apply_l_atomic (store_map_split store_inactive_delay delay info inactive Hlookup).
   unfold store_inactive_delay, store_node_self_linked. Intros.
   prop_apply_p (dll_conflict__batch_entry TaskDelayAbs store_delay_info active head
      (&(delay # "Delay" ->ₛ "link")) (&(delay # "Delay" ->ₛ "link")) Hin).
   Intros_p Hfalse. contradiction.
Qed.
Lemma ptr_unique__batch_entry : forall A (l : list (DL_Node A)),
 NoDup (map (@getPtr A) l) ->
 forall n m, In n l -> In m l -> getPtr n = getPtr m -> n = m.
Proof.
 intros A l. induction l as [|a l IH]; intros Hnd n m Hn Hm Heq; [contradiction|].
 inversion Hnd as [|? ? Hnot Htail]; subst.
 destruct Hn as [<-|Hn], Hm as [<-|Hm]; auto.
 - exfalso. apply Hnot. rewrite Heq. now apply in_map.
 - exfalso. apply Hnot. rewrite <- Heq. now apply in_map.
Qed.
Lemma find_ptr__batch_entry : forall A (l : list (DL_Node A)) n,
 NoDup (map (@getPtr A) l) -> In n l ->
 find (fun x => Z.eqb (getPtr x) (getPtr n)) l = Some n.
Proof.
 intros A l n Hnd Hin.
 destruct (find (fun x => Z.eqb (getPtr x) (getPtr n)) l) as [m|] eqn:Hfind.
 - apply find_some in Hfind as [Hm Heq].
   apply Z.eqb_eq in Heq.
   assert (m=n) by (eapply ptr_unique__batch_entry; eauto).
   now subst.
 - apply find_none with (x:=n) in Hfind; [|exact Hin].
   rewrite Z.eqb_refl in Hfind. discriminate.
Qed.
Lemma filter_all__batch_entry : forall A (f : A -> bool) l,
 (forall x, In x l -> f x = true) -> filter f l = l.
Proof.
 intros A f l. induction l as [|x l IH]; intros H; [reflexivity|].
 cbn. rewrite H by now left. f_equal. apply IH. intros y Hy. apply H. now right.
Qed.
Lemma remove_ptr_filter__batch_entry : forall A (l r : list (DL_Node A)) n,
 NoDup (map (@getPtr A) l) -> In n l ->
 remove_found_prop n l r ->
 r = filter (fun x => negb (Z.eqb (getPtr x) (getPtr n))) l.
Proof.
 intros A l r n Hnd Hin [[Habs _]|[a [b [Hl Hr]]]]; [contradiction|].
 subst l r. rewrite filter_app. cbn. rewrite Z.eqb_refl. cbn.
 assert (Hnot : ~ In (getPtr n) (map (@getPtr A) (a++b))).
 { rewrite map_app in Hnd. cbn in Hnd.
   pose proof (NoDup_remove_2 _ _ _ Hnd) as Hnot.
   rewrite map_app. exact Hnot. }
 assert (Ha : filter (fun x : DL_Node A => negb (Z.eqb (getPtr x) (getPtr n))) a = a).
 { apply filter_all__batch_entry. intros x Hx.
   apply Bool.negb_true_iff, Z.eqb_neq. intro Heq.
   apply Hnot. rewrite <- Heq. apply in_map. apply in_or_app. now left. }
 assert (Hb : filter (fun x : DL_Node A => negb (Z.eqb (getPtr x) (getPtr n))) b = b).
 { apply filter_all__batch_entry. intros x Hx.
   apply Bool.negb_true_iff, Z.eqb_neq. intro Heq.
   apply Hnot. rewrite <- Heq. apply in_map. apply in_or_app. now right. }
 now rewrite Ha, Hb.
Qed.
Lemma filter_nodup_ptr__batch_entry : forall A (f : DL_Node A -> bool) l,
 NoDup (map (@getPtr A) l) -> NoDup (map (@getPtr A) (filter f l)).
Proof.
 intros A f l. induction l as [|x l IH]; intro H; [constructor|].
 inversion H as [|? ? Hnot Htail]; subst. cbn.
 destruct (f x); [constructor|]; auto.
 intro Hin. apply in_map_iff in Hin as [y [Heq Hy]].
 apply filter_In in Hy as [Hy _]. apply Hnot. rewrite <- Heq. now apply in_map.
Qed.
Lemma unset_summary__batch_entry : forall p before after,
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before))) ->
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
       (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before)))) ->
 ktask_unset_delay_step p before after ->
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays after))) /\
 (forall x info, delay_inactive_map (os_delays after) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
       (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays after)))) /\
 delay_active_nodes (os_delays after) =
   (if Z.eq_dec p 0 then delay_active_nodes (os_delays before) else
     filter (fun n => negb (Z.eqb (getPtr n) (&(p # "Delay" ->ₛ "link"))))
       (delay_active_nodes (os_delays before))) /\
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   delay_inactive_map (os_delays after) x = Some info) /\
 (forall x, delay_inactive_map (os_delays after) x = delay_inactive_map (os_delays before) x \/
   (x = p /\ p <> 0 /\ exists node,
     In node (delay_active_nodes (os_delays before)) /\
     getPtr node = &(p # "Delay" ->ₛ "link") /\
     delay_inactive_map (os_delays after) x = Some (delay_mark_inactive (getData node)))) /\
 (p <> 0 -> delay_inactive_map (os_delays after) p <> None).
Proof.
 intros p before after Hnd Hdis Hstep.
 destruct Hstep as [[Hp ->]|[[Hnz [info [Hlookup ->]]]|[Hnz [info [Hin Hrec]]]]].
 - subst p. split; [exact Hnd|]. split; [exact Hdis|].
   split; [destruct (Z.eq_dec 0 0); [reflexivity|contradiction]|].
   split; [auto|]. split; [auto|contradiction].
 - split; [exact Hnd|]. split; [exact Hdis|].
   split.
   + destruct (Z.eq_dec p 0); [contradiction|]. symmetry.
     apply filter_all__batch_entry. intros node Hnode.
     apply Bool.negb_true_iff, Z.eqb_neq. intro Heq.
     apply (Hdis p info Hlookup). rewrite <- Heq. now apply in_map.
   + split; [auto|]. split; [auto|]. intros _. rewrite Hlookup. discriminate.
 - pose proof (unset_delay_active_nodes _ _ _ _ Hrec) as Hr.
   pose proof (unset_delay_inactive_map _ _ _ _ Hrec) as Hm.
   pose proof (remove_ptr_filter__batch_entry _ _ _
     (Build_DL_Node info (&(p # "Delay" ->ₛ "link"))) Hnd Hin Hr) as Ha.
   cbn in Ha.
   assert (Habs : delay_inactive_map (os_delays before) p = None).
   { destruct (delay_inactive_map (os_delays before) p) as [a|] eqn:Hpa; [|reflexivity].
     exfalso. apply (Hdis p a Hpa).
     apply in_map_iff. exists (Build_DL_Node info (&(p # "Delay" ->ₛ "link"))). auto. }
   assert (Hsub : forall node, In node (delay_active_nodes (os_delays after)) ->
     In node (delay_active_nodes (os_delays before))).
   { intros node Hnode. rewrite Ha in Hnode. now apply filter_In in Hnode as [Hnode _]. }
   split.
   + rewrite Ha. now apply filter_nodup_ptr__batch_entry.
   + split.
     * intros x a Hxa Hina. rewrite Hm in Hxa.
       unfold Mapping.partial_mapping_update in Hxa.
       destruct (Z.eq_dec p x) as [<-|Hneq].
       -- apply in_map_iff in Hina as [node [Heq Hnode]].
          rewrite Ha in Hnode. apply filter_In in Hnode as [_ Hf].
          rewrite Heq, Z.eqb_refl in Hf. discriminate.
       -- apply (Hdis x a Hxa).
          apply in_map_iff in Hina as [node [Heq Hnode]].
          apply in_map_iff. exists node. split; [exact Heq|now apply Hsub].
     * split; [rewrite Ha; destruct (Z.eq_dec p 0); [contradiction|reflexivity]|].
       split.
       -- intros x a Hxa. rewrite Hm. unfold Mapping.partial_mapping_update.
          destruct (Z.eq_dec p x); [subst; congruence|exact Hxa].
       -- split.
          ++ intro x. rewrite Hm. unfold Mapping.partial_mapping_update.
             destruct (Z.eq_dec p x) as [<-|Hneq]; [right|now left].
             split; [reflexivity|]. split; [exact Hnz|].
             exists (Build_DL_Node info (&(p # "Delay" ->ₛ "link"))).
             repeat split; assumption || reflexivity.
          ++ intros _. rewrite Hm, Mapping.partial_mapping_update_eq. discriminate.
Qed.
Lemma selected_normalized__batch_entry : forall waiting (T U : addr -> option TaskDescriptorAbs),
 (forall x, option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (T x) =
            option_map (fun d => set_task_desc_woken (set_task_desc_exstatus d (-1))) (U x)) ->
 fold_right (fun task delays => match T task with
   | Some d => if Z.eq_dec (tdDelay d) 0 then delays else tdDelay d :: delays
   | None => delays end) [] waiting =
 fold_right (fun task delays => match U task with
   | Some d => if Z.eq_dec (tdDelay d) 0 then delays else tdDelay d :: delays
   | None => delays end) [] waiting.
Proof.
 intros waiting T U H. induction waiting as [|task tail IH]; [reflexivity|].
 cbn. rewrite IH. specialize (H task).
 destruct (T task) as [d|], (U task) as [e|]; try discriminate; try reflexivity.
 apply (f_equal (fun x => match x with Some a => tdDelay a | None => 0 end)) in H.
 cbn in H. now rewrite H.
Qed.
Lemma filter_selected_cons__batch_entry : forall p selected nodes,
 filter (fun n : DL_Node TaskDelayAbs =>
   negb (existsb (fun d => Z.eqb (getPtr n) (&(d # "Delay" ->ₛ "link"))) selected))
 (filter (fun n => negb (Z.eqb (getPtr n) (&(p # "Delay" ->ₛ "link")))) nodes) =
 filter (fun n : DL_Node TaskDelayAbs =>
   negb (existsb (fun d => Z.eqb (getPtr n) (&(d # "Delay" ->ₛ "link"))) (p::selected))) nodes.
Proof.
 intros p selected nodes. induction nodes as [|n nodes IH]; [reflexivity|].
 cbn. destruct (Z.eqb (getPtr n) (&(p # "Delay" ->ₛ "link"))) eqn:Hone;
 destruct (existsb (fun d => Z.eqb (getPtr n) (&(d # "Delay" ->ₛ "link"))) selected) eqn:Htail;
 cbn; rewrite ?Htail; cbn; rewrite ?IH; reflexivity.
Qed.
Lemma steps_delays_summary__batch_entry :  forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall task tail before after, R (task :: tail) before after ->
   exists middle desc,
     R tail middle after /\
     task_desc_map (os_tasks before) task = Some desc /\
     tsmStat (tdSchedMember desc) = TSK_SUSPEND /\
     task_desc_map (os_tasks middle) =
       update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus desc (-1)))
           (task_desc_map (os_tasks before)) /\
     assign_insert_step_ic (task_desc_map (os_tasks before)) task desc
         (assignReadyVector (os_assign before)) (assignReadyVector (os_assign middle)) /\
     (exists marked ds, marked.(os_delays) = before.(os_delays) /\
                 ktask_unset_delay_step desc.(tdDelay) marked ds /\
                 middle.(os_delays) = ds.(os_delays))) ->
 forall waiting before after,
 R waiting before after ->
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before))) ->
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
       (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before)))) ->
 let selected := fold_right (fun task delays =>
   match task_desc_map (os_tasks before) task with
   | Some d => if Z.eq_dec (tdDelay d) 0 then delays else tdDelay d :: delays
   | None => delays end) [] waiting in
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays after))) /\
 (forall x info, delay_inactive_map (os_delays after) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
       (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays after)))) /\
 delay_active_nodes (os_delays after) =
   filter (fun n => negb (existsb (fun d => Z.eqb (getPtr n) (&(d # "Delay" ->ₛ "link"))) selected))
     (delay_active_nodes (os_delays before)) /\
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   delay_inactive_map (os_delays after) x = Some info) /\
 (forall x, delay_inactive_map (os_delays after) x = delay_inactive_map (os_delays before) x \/
   (In x selected /\ exists node,
     In node (delay_active_nodes (os_delays before)) /\
     getPtr node = &(x # "Delay" ->ₛ "link") /\
     delay_inactive_map (os_delays after) x = Some (delay_mark_inactive (getData node)))) /\
 (forall x, In x selected -> delay_inactive_map (os_delays after) x <> None).
Proof.
 intros R Hnil Hcons waiting. induction waiting as [|task tail IH]; intros before after Hsteps Hnd Hdis.
 - apply Hnil in Hsteps. subst after. cbn zeta. split; [exact Hnd|]. split; [exact Hdis|].
   split.
   + symmetry. apply filter_all__batch_entry. reflexivity.
   + split; [auto|]. split; [auto|]. intros x Hx. contradiction.
 - destruct (Hcons _ _ _ _ Hsteps) as [middle [desc [Htail [Hdesc [Hstat [Hmap [Hfirst [marked [delayafter [Hmark [Hun Hdelays]]]]]]]]]]].
   assert (Hnorm : forall x,
      option_map (fun a => set_task_desc_woken (set_task_desc_exstatus a (-1)))
        (task_desc_map (os_tasks middle) x) =
      option_map (fun a => set_task_desc_woken (set_task_desc_exstatus a (-1)))
        (task_desc_map (os_tasks before) x)).
   { rewrite Hmap. apply normalized_update__batch_entry, Hdesc. }
   assert (Hndm : NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays marked)))) by (rewrite Hmark; exact Hnd).
   assert (Hdism : forall x info, delay_inactive_map (os_delays marked) x = Some info ->
     ~ In (&(x # "Delay" ->ₛ "link")) (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays marked)))) by (rewrite Hmark; exact Hdis).
   pose proof (unset_summary__batch_entry _ marked delayafter Hndm Hdism Hun) as Hsingle.
   rewrite Hmark in Hsingle.
   rewrite <- Hdelays in Hsingle.
   destruct Hsingle as [Hndmid [Hdismid [Hactive [Hpres [Hnew Hpresent]]]]].
   pose proof (IH middle after Htail Hndmid Hdismid) as Hrest.
   cbn zeta in Hrest.
   rewrite (selected_normalized__batch_entry tail _ _ Hnorm) in Hrest.
   destruct Hrest as [Hndend [Hdisend [Hactiveend [Hpresend [Hnewend Hpresentend]]]]].
   cbn zeta. cbn [fold_right]. rewrite Hdesc.
   set (selected := fold_right (fun t delays => match task_desc_map (os_tasks before) t with
     | Some d => if Z.eq_dec (tdDelay d) 0 then delays else tdDelay d :: delays
     | None => delays end) [] tail) in *.
   assert (Hsub : forall node, In node (delay_active_nodes (os_delays middle)) ->
     In node (delay_active_nodes (os_delays before))).
   { intros node Hnode. rewrite Hactive in Hnode.
     destruct (Z.eq_dec (tdDelay desc) 0); [exact Hnode|].
     now apply filter_In in Hnode as [Hnode _]. }
   split; [exact Hndend|]. split; [exact Hdisend|].
   split.
   + rewrite Hactiveend, Hactive.
     destruct (Z.eq_dec (tdDelay desc) 0); [reflexivity|].
     apply filter_selected_cons__batch_entry.
   + split.
     * intros x info Hlookup. apply Hpresend, Hpres, Hlookup.
     * split.
       -- intro x. destruct (Hnewend x) as [Heq|[Hsel [node [Hnode [Hptr Hvalue]]]]].
          ++ rewrite Heq. destruct (Hnew x) as [Heq0|[Hx [Hnz [node [Hnode [Hptr Hvalue]]]]]].
             ** now left.
             ** right. subst x. split.
                --- destruct (Z.eq_dec (tdDelay desc) 0); [contradiction|now left].
                --- exists node. auto.
          ++ right. split.
             ** destruct (Z.eq_dec (tdDelay desc) 0); [exact Hsel|now right].
             ** exists node. split; [now apply Hsub|auto].
       -- intros x Hsel. destruct (Z.eq_dec (tdDelay desc) 0) as [Hz|Hnz].
          ++ now apply Hpresentend.
          ++ destruct Hsel as [<-|Hsel]; [|now apply Hpresentend].
             specialize (Hpresent Hnz).
             destruct (delay_inactive_map (os_delays middle) (tdDelay desc)) as [info|] eqn:Hlookup;
               [|contradiction].
             rewrite (Hpresend _ _ Hlookup). discriminate.
Qed.
Lemma steps_delays__batch_entry :  forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall task tail before after, R (task :: tail) before after ->
   exists middle desc,
     R tail middle after /\
     task_desc_map (os_tasks before) task = Some desc /\
     tsmStat (tdSchedMember desc) = TSK_SUSPEND /\
     task_desc_map (os_tasks middle) =
       update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus desc (-1)))
           (task_desc_map (os_tasks before)) /\
     assign_insert_step_ic (task_desc_map (os_tasks before)) task desc
         (assignReadyVector (os_assign before)) (assignReadyVector (os_assign middle)) /\
     (exists marked ds, marked.(os_delays) = before.(os_delays) /\
                 ktask_unset_delay_step desc.(tdDelay) marked ds /\
                 middle.(os_delays) = ds.(os_delays))) ->
 forall waiting before after,
 R waiting before after ->
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before))) ->
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
       (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before)))) ->
 os_delays after = resume_all_delays (task_desc_map (os_tasks before)) waiting (os_delays before).
Proof.
 intros R Hnil Hcons waiting before after Hsteps Hnd Hdis.
 pose proof (steps_delays_summary__batch_entry R Hnil Hcons _ _ _ Hsteps Hnd Hdis) as Hsum.
 cbn zeta in Hsum.
 destruct Hsum as [_ [_ [Hactive [Hpres [Hnew Hpresent]]]]].
 unfold resume_all_delays.
 set (selected := fold_right (fun t delays => match task_desc_map (os_tasks before) t with
   | Some d => if Z.eq_dec (tdDelay d) 0 then delays else tdDelay d :: delays
   | None => delays end) [] waiting) in *.
 destruct (os_delays after) as [ma la]. cbn in *. f_equal; [|exact Hactive].
 apply functional_extensionality. intro x.
 destruct (in_dec Z.eq_dec x selected) as [Hin|Hout].
 - destruct (find (fun n : DL_Node TaskDelayAbs => Z.eqb (getPtr n) (&(x # "Delay" ->ₛ "link")))
     (delay_active_nodes (os_delays before))) as [node|] eqn:Hfind.
   + apply find_some in Hfind as [Hnode Hptr]. apply Z.eqb_eq in Hptr.
     destruct (Hnew x) as [Heq|[_ [node' [Hnode' [Hptr' Hvalue]]]]].
     * specialize (Hpresent x Hin). rewrite Heq in Hpresent.
       destruct (delay_inactive_map (os_delays before) x) as [info|] eqn:Hold;
         [|contradiction].
       exfalso. apply (Hdis x info Hold). rewrite <- Hptr. now apply in_map.
     * assert (Hnodes : node'=node) by
         (eapply ptr_unique__batch_entry; eauto; congruence).
       subst node'. exact Hvalue.
   + destruct (Hnew x) as [Heq|[_ [node [Hnode [Hptr Hvalue]]]]]; [exact Heq|].
     pose proof (find_none _ _ Hfind node Hnode) as Hfalse.
     cbn in Hfalse. rewrite Hptr, Z.eqb_refl in Hfalse. discriminate.
 - destruct (Hnew x) as [Heq|[Hin _]]; [exact Heq|contradiction].
Qed.
Lemma marked_ready__batch_entry : forall task d b m,
 task_desc_map (os_tasks b) task = Some d ->
 assign_insert_step_ic
   (update_task_desc_map task (set_task_desc_exstatus d (-KERROR))
     (task_desc_map (os_tasks b))) task (set_task_desc_exstatus d (-KERROR))
   (assignReadyVector (os_assign b)) (assignReadyVector (os_assign m)) ->
 assign_insert_step_ic (task_desc_map (os_tasks b)) task d
   (assignReadyVector (os_assign b)) (assignReadyVector (os_assign m)).
Proof.
 intros task d b m Hd Hready.
 eapply assign_transfer__batch_entry; [|exact Hd| |exact Hready].
 - intro t. unfold update_task_desc_map. destruct (Z.eq_dec t task).
   + subst t. rewrite Hd. reflexivity.
   + reflexivity.
 - destruct d; reflexivity.
Qed.
Lemma core_wakeup__batch_entry : forall task d b m,
 task_desc_map (os_tasks b) task = Some d ->
 ktask_wakeup_step task (set_task_desc_exstatus d (-KERROR))
   (mutex_delete_set_exstatus task d b) m ->
 task_desc_map (os_tasks m) =
   update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus d (-1)))
     (task_desc_map (os_tasks b)) /\
 assign_insert_step_ic (task_desc_map (os_tasks b)) task d
   (assignReadyVector (os_assign b)) (assignReadyVector (os_assign m)) /\
 (exists marked ds, marked.(os_delays) = b.(os_delays) /\
   ktask_unset_delay_step d.(tdDelay) marked ds /\ m.(os_delays) = ds.(os_delays)).
Proof.
 intros task d b m Hd Hw. split.
 - rewrite (wakeup_task_map _ _ _ _ Hw).
   apply functional_extensionality. intro x. unfold mutex_delete_set_exstatus.
   cbn. unfold update_task_desc_map. destruct (Z.eq_dec x task); reflexivity.
 - split.
   + apply marked_ready__batch_entry; [exact Hd|exact (wakeup_ready _ _ _ _ Hw)].
   + destruct (wakeup_delays _ _ _ _ Hw) as [ds [Hs HE]].
     exists (mutex_delete_set_exstatus task d b), ds. repeat split; assumption.
Qed.
Lemma core_mutex_cons__batch_entry : forall p task tail b a,
 mutex_delete_resume_waiters p (task :: tail) b a ->
 exists m d, mutex_delete_resume_waiters p tail m a /\
 task_desc_map (os_tasks b) task = Some d /\ d.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
 task_desc_map (os_tasks m) =
   update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus d (-1)))
     (task_desc_map (os_tasks b)) /\
 assign_insert_step_ic (task_desc_map (os_tasks b)) task d
   (assignReadyVector (os_assign b)) (assignReadyVector (os_assign m)) /\
 (exists marked ds, marked.(os_delays) = b.(os_delays) /\
   ktask_unset_delay_step d.(tdDelay) marked ds /\ m.(os_delays) = ds.(os_delays)).
Proof.
 intros p task tail b a H. inversion H; subst.
 match goal with
 | Hs : mutex_delete_wakeup_head_step _ _ _ ?m,
   Ht : mutex_delete_resume_waiters _ tail ?m a |- _ =>
   destruct Hs as [obj [rest [d [marked [_ [_ [Hd [Hs [-> [Hw _]]]]]]]]]];
   exists m, d; split; [exact Ht|]; split; [exact Hd|]; split; [exact Hs|];
   exact (core_wakeup__batch_entry task d b m Hd Hw)
 end.
Qed.
Lemma core_event_cons__batch_entry : forall id p task tail b a,
 event_resume_all_steps id p (task :: tail) b a ->
 exists m d, event_resume_all_steps id p tail m a /\
 task_desc_map (os_tasks b) task = Some d /\ d.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
 task_desc_map (os_tasks m) =
   update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus d (-1)))
     (task_desc_map (os_tasks b)) /\
 assign_insert_step_ic (task_desc_map (os_tasks b)) task d
   (assignReadyVector (os_assign b)) (assignReadyVector (os_assign m)) /\
 (exists marked ds, marked.(os_delays) = b.(os_delays) /\
   ktask_unset_delay_step d.(tdDelay) marked ds /\ m.(os_delays) = ds.(os_delays)).
Proof.
 intros id p task tail b a [m [[_ [d [Hd [Hs Hw]]]] Htail]].
 exists m, d. split; [exact Htail|]. split; [exact Hd|]. split; [exact Hs|].
 exact (core_wakeup__batch_entry task d b m Hd Hw).
Qed.
Lemma core_sem_cons__batch_entry : forall p task tail b a,
 semaphore_resume_all_steps p (task :: tail) b a ->
 exists m d, semaphore_resume_all_steps p tail m a /\
 task_desc_map (os_tasks b) task = Some d /\ d.(tdSchedMember).(tsmStat) = TSK_SUSPEND /\
 task_desc_map (os_tasks m) =
   update_task_desc_map task (set_task_desc_woken (set_task_desc_exstatus d (-1)))
     (task_desc_map (os_tasks b)) /\
 assign_insert_step_ic (task_desc_map (os_tasks b)) task d
   (assignReadyVector (os_assign b)) (assignReadyVector (os_assign m)) /\
 (exists marked ds, marked.(os_delays) = b.(os_delays) /\
   ktask_unset_delay_step d.(tdDelay) marked ds /\ m.(os_delays) = ds.(os_delays)).
Proof.
 intros p task tail b a [m [[s [d [_ [_ [_ [Hd [Hs [Hw _]]]]]]]] Htail]].
 exists m, d. split; [exact Htail|]. split; [exact Hd|]. split; [exact Hs|]. split.
 - rewrite (pending_wakeup_task_map _ _ _ _ Hw).
   apply functional_extensionality. intro x. cbn.
   unfold update_task_desc_map. destruct (Z.eq_dec x task); reflexivity.
 - split.
   + apply marked_ready__batch_entry; [exact Hd|exact (pending_wakeup_ready _ _ _ _ Hw)].
   + destruct (pending_wakeup_delays _ _ _ _ Hw) as [ds [Hw' HE]].
     exists (mutex_delete_set_exstatus task d b), ds. repeat split; assumption.
Qed.
Lemma absent_filter__batch_entry : forall (waiting nodes : list addr),
 (forall task, In task waiting -> ~ In task nodes) ->
 filter (fun x => if in_dec Z.eq_dec x waiting then false else true) nodes = nodes.
Proof.
 intros W N H. apply filter_all__batch_entry. intros x Hx.
 destruct (in_dec Z.eq_dec x W) as [Hin|Hout]; [exfalso; exact (H x Hin Hx)|reflexivity].
Qed.
Lemma filter_all_taken__batch_entry : forall (waiting : list addr),
 filter (fun x => if in_dec Z.eq_dec x waiting then false else true) waiting = nil.
Proof.
 intro W. transitivity (filter (fun _ : addr => false) W).
 - apply filter_ext_in. intros x Hx. destruct (in_dec Z.eq_dec x W); tauto.
 - induction W; cbn; auto.
Qed.
Lemma map_filter_waiters__batch_entry :
 forall A (get : A -> list addr) (put : A -> list addr -> A),
 (forall a l, get (put a l) = l) ->
 (forall a, put a (get a) = a) ->
 forall t bs ms,
 Forall2 (fun b m => m = put b (get m) /\ remove_found_prop t (get b) (get m)) bs ms ->
 Forall (fun b => NoDup (get b)) bs ->
 ms = map (fun b => put b (remove Z.eq_dec t (get b))) bs /\
 Forall (fun b => NoDup (get b)) ms.
Proof.
 intros A get put Hget Hput t bs ms Hrel.
 induction Hrel as [|b m bs ms [Hsame Hrem] _ IH]; intro Hnd; [split; [reflexivity|constructor]|].
 inversion Hnd as [|? ? Hnb Htail]; subst.
 destruct (IH Htail) as [HE Hnd'].
 pose proof (remove_found_deterministic t _ _ _ Hnb Hrem
   (remove_found_remove Z.eq_dec t _ Hnb)) as Heq.
 split.
 - cbn. f_equal; [now rewrite <- Heq|exact HE].
 - constructor; [|exact Hnd'].
   destruct Hrem as [[_ <-]|[l [r [Hb Hm]]]]; [exact Hnb|].
   rewrite Hm. apply NoDup_remove_1 with (a:=t). now rewrite <- Hb.
Qed.
Lemma aggregate_waiters__batch_entry :
 forall A (get : A -> list addr) (put : A -> list addr -> A),
 (forall a l, get (put a l) = l) ->
 (forall a l l', put (put a l) l' = put a l') ->
 (forall a, put a (get a) = a) ->
 forall (R : list addr -> VarGlobalState -> VarGlobalState -> Prop) (objs : VarGlobalState -> list A),
 (forall b a, R nil b a -> a = b) ->
 (forall t tail b a, R (t::tail) b a -> exists m,
    R tail m a /\
    Forall2 (fun old new => new = put old (get new) /\
      remove_found_prop t (get old) (get new)) (objs b) (objs m)) ->
 forall waiting before after,
 R waiting before after ->
 Forall (fun obj => NoDup (get obj)) (objs before) ->
 objs after =
   map (fun obj => put obj
     (filter (fun x => if in_dec Z.eq_dec x waiting then false else true) (get obj))) (objs before).
Proof.
 intros A get put Hget Hput2 Hput R objs Hnil Hcons.
 induction waiting as [|t tl IH]; intros b a Hr Hnd.
 - apply Hnil in Hr. subst a. rewrite <- map_id at 1.
   apply map_ext. intro x. rewrite filter_all__batch_entry by reflexivity. now rewrite Hput.
 - destruct (Hcons _ _ _ _ Hr) as [m [Htl Hpair]].
   destruct (map_filter_waiters__batch_entry A get put Hget Hput t _ _ Hpair Hnd) as [Hm Hndm].
   rewrite (IH _ _ Htl Hndm), Hm, map_map.
   apply map_ext. intro obj. rewrite Hget, Hput2. f_equal.
   set (f := fun x : addr => if in_dec Z.eq_dec x tl then false else true).
   set (g := fun x : addr => if in_dec Z.eq_dec x (t::tl) then false else true).
   assert (HG : forall x, g x = if Z.eq_dec t x then false else f x).
   { intros x. unfold f, g.
     destruct (Z.eq_dec t x) as [He|Hne],
       (in_dec Z.eq_dec x tl) as [Ht|Ht],
       (in_dec Z.eq_dec x (t::tl)) as [Ha|Ha]; try reflexivity;
       exfalso; simpl in *; intuition congruence. }
   induction (get obj) as [|x xs I]; [reflexivity|].
   cbn [remove]. destruct (Z.eq_dec t x) as [He|Hne].
   + change (filter f (remove Z.eq_dec t xs) =
        (if g x then x :: filter g xs else filter g xs)).
     rewrite HG. destruct (Z.eq_dec t x); [exact I|contradiction].
   + change ((if f x then x :: filter f (remove Z.eq_dec t xs) else filter f (remove Z.eq_dec t xs)) =
        (if g x then x :: filter g xs else filter g xs)).
     rewrite HG. destruct (Z.eq_dec t x); [contradiction|]. destruct (f x); [f_equal; exact I|exact I].
Qed.
Lemma local_nodups__batch_entry : forall A (get : A -> list addr) (objs : list A),
 NoDup (List.concat (map get objs)) -> Forall (fun obj => NoDup (get obj)) objs.
Proof.
 intros A get objs. induction objs as [|o os IH]; intro H; constructor.
 - exact (NoDup_app_remove_r _ _ H).
 - apply IH. exact (NoDup_app_remove_l _ _ H).
Qed.
Lemma object_pending_in__batch_entry : forall A (get : A -> list addr) lst obj x,
 In obj lst -> In x (get obj) -> In x (List.concat (map get lst)).
Proof. intros A get lst obj x Ho Hx. apply in_concat. exists (get obj). auto using in_map. Qed.
Lemma disjoint_app__batch_entry : forall A (l r : list A),
 NoDup (l ++ r) -> forall x, In x l -> ~ In x r.
Proof.
 intros A l r H x Hx Hr. apply in_split in Hx as [p [s ->]].
 rewrite <- app_assoc in H; cbn in H.
 apply (NoDup_remove_2 _ _ _ H). apply in_or_app. right. now apply in_or_app; right.
Qed.
Lemma target_filter__batch_entry : forall A (get : A -> list addr)
 (key : A -> addr) (put : A -> list addr -> A) objs target waiting,
 (forall a, put a (get a) = a) ->
 In target objs -> get target = waiting ->
 NoDup (map key objs) -> NoDup (List.concat (map get objs)) ->
 map (fun obj => put obj
     (filter (fun x => if in_dec Z.eq_dec x waiting then false else true) (get obj))) objs =
 map (fun obj => if Z.eq_dec (key obj) (key target) then put obj nil else obj) objs.
Proof.
 intros A get key put objs target waiting Hput Hin <- Hkeys Hnd.
 apply in_split in Hin as [p [s ->]].
 rewrite !map_app in *. rewrite List.concat_app in Hnd. cbn [map List.concat] in *.
 pose proof (disjoint_app__batch_entry _ _ _ Hnd) as Hd1.
 apply NoDup_app_remove_l in Hnd.
 pose proof (disjoint_app__batch_entry _ _ _ Hnd) as Hd2.
 pose proof (NoDup_remove_2 _ _ _ Hkeys) as Hkeys'.
 assert (Hout : forall obj, In obj (p ++ s) ->
   key obj <> key target /\
   (forall x, In x (get target) -> ~ In x (get obj))).
 { intros obj Ho. split.
   - intro He. apply Hkeys'. rewrite <- He, <- map_app. now apply in_map.
   - intros x Hx Hobj. apply in_app_iff in Ho as [Ho|Ho].
     + apply (Hd1 x (object_pending_in__batch_entry _ get _ _ _ Ho Hobj)); apply in_app_iff; auto.
     + exact (Hd2 x Hx (object_pending_in__batch_entry _ get _ _ _ Ho Hobj)). }
 f_equal.
 - apply map_ext_in. intros obj Ho.
   destruct (Hout obj (in_or_app _ _ _ (or_introl Ho))) as [Hn Ho'].
   destruct (Z.eq_dec (key obj) (key target)); [contradiction|].
   now rewrite absent_filter__batch_entry, Hput.
 - f_equal.
   + destruct (Z.eq_dec (key target) (key target)); [now rewrite filter_all_taken__batch_entry|contradiction].
   + apply map_ext_in. intros obj Ho.
     destruct (Hout obj (in_or_app _ _ _ (or_intror Ho))) as [Hn Ho'].
     destruct (Z.eq_dec (key obj) (key target)); [contradiction|].
     now rewrite absent_filter__batch_entry, Hput.
Qed.
Lemma mutex_pairs__batch_entry : forall task before after,
 mutex_remove_waiter_step task before after ->
 Forall2 (fun (b m : MutexAbs) => m = mutex_delete_with_pending b (m.(mutex_pending_addrs)) /\
   remove_found_prop task b.(mutex_pending_addrs) m.(mutex_pending_addrs)) before after.
Proof.
 intros task before after H. induction H; constructor; [|exact IHForall2].
 destruct x, y; cbn in *. repeat match goal with Hc : _ /\ _ |- _ => destruct Hc end.
 split; [unfold mutex_delete_with_pending; cbn; f_equal; assumption|assumption].
Qed.
Lemma mutex_steps_absent__batch_entry : forall waiting before,
 (forall task, In task waiting -> ~ In task (mutex_waiters before)) ->
 map (fun obj => mutex_delete_with_pending obj
   (filter (fun x => if in_dec Z.eq_dec x waiting then false else true)
     obj.(mutex_pending_addrs))) before = before.
Proof.
 intros waiting before H. rewrite <- (map_id before) at 2. apply map_ext_in.
 intros o Ho. rewrite absent_filter__batch_entry.
 - destruct o; reflexivity.
 - intros t Ht Hmem. apply (H t Ht). eapply object_pending_in__batch_entry; eauto.
Qed.
Lemma mutex_addresses__batch_entry : forall sg st,
 os_inv sg st |-- “ NoDup (map mutex_addr (os_mutexes st)) ”.
Proof.
 intros sg st. unfold os_inv, mutex_inv. Intros.
 prop_apply_p (dll_nodup__batch_entry MutexAbs
   (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))))
   (mutex_list_head (os_mutex_stable sg))
   (map mutex_link_node (os_mutexes st))).
 Intros_p Hlinks. dump_pre_spatial. rewrite map_map in Hlinks.
 change (NoDup (map (fun o => let base := mutex_addr o in &(base # "Mutex" ->ₛ "link")) (os_mutexes st))) in Hlinks.
 assert (HE : map (fun o => let base := mutex_addr o in &(base # "Mutex" ->ₛ "link")) (os_mutexes st) =
   map (fun o : addr => &(o # "Mutex" ->ₛ "link")) (map mutex_addr (os_mutexes st))) by now rewrite map_map.
 rewrite HE in Hlinks. now apply NoDup_map_inv in Hlinks.
Qed.
Lemma semaphore_pairs__batch_entry : forall task before after,
 semaphore_remove_waiter_step task before after ->
 Forall2 (fun (b m : SemaphoreAbs) => m = (fun (s : SemaphoreAbs) l => Build_SemaphoreAbs s.(semaphore_addr) s.(semaphore_id) s.(semaphore_value) l) b (m.(semaphore_pending_addrs)) /\
   remove_found_prop task b.(semaphore_pending_addrs) m.(semaphore_pending_addrs)) before after.
Proof.
 intros task before after H. induction H; constructor; [|exact IHForall2].
 destruct x, y; cbn in *. repeat match goal with Hc : _ /\ _ |- _ => destruct Hc end.
 split; [congruence|assumption].
Qed.
Lemma semaphore_steps_absent__batch_entry : forall waiting before,
 (forall task, In task waiting -> ~ In task (semaphore_waiters before)) ->
 map (fun obj => (fun (s : SemaphoreAbs) l => Build_SemaphoreAbs s.(semaphore_addr) s.(semaphore_id) s.(semaphore_value) l) obj
   (filter (fun x => if in_dec Z.eq_dec x waiting then false else true)
     obj.(semaphore_pending_addrs))) before = before.
Proof.
 intros waiting before H. rewrite <- (map_id before) at 2. apply map_ext_in.
 intros o Ho. rewrite absent_filter__batch_entry.
 - destruct o; reflexivity.
 - intros t Ht Hmem. apply (H t Ht). eapply object_pending_in__batch_entry; eauto.
Qed.
Lemma semaphore_addresses__batch_entry : forall sg st,
 os_inv sg st |-- “ NoDup (map semaphore_addr (os_semaphores st)) ”.
Proof.
 intros sg st. unfold os_inv, semaphore_inv. Intros.
 prop_apply_p (dll_nodup__batch_entry SemaphoreAbs
   (store_semaphore (pure_suspend_sched_link (task_desc_map (os_tasks st))))
   (semaphore_list_head (os_semaphore_stable sg))
   (map semaphore_link_node (os_semaphores st))).
 Intros_p Hlinks. dump_pre_spatial. rewrite map_map in Hlinks.
 change (NoDup (map (fun o => let base := semaphore_addr o in &(base # "Semaphore" ->ₛ "link")) (os_semaphores st))) in Hlinks.
 assert (HE : map (fun o => let base := semaphore_addr o in &(base # "Semaphore" ->ₛ "link")) (os_semaphores st) =
   map (fun o : addr => &(o # "Semaphore" ->ₛ "link")) (map semaphore_addr (os_semaphores st))) by now rewrite map_map.
 rewrite HE in Hlinks. now apply NoDup_map_inv in Hlinks.
Qed.
Lemma event_pairs__batch_entry : forall task before after,
 event_remove_waiter_step task before after ->
 Forall2 (fun (b m : EventAbs) => m = (fun (e : EventAbs) l => Build_EventAbs e.(event_addr) e.(event_id) e.(event_options) e.(event_events) l) b (m.(event_pending_addrs)) /\
   remove_found_prop task b.(event_pending_addrs) m.(event_pending_addrs)) before after.
Proof.
 intros task before after H. induction H; constructor; [|exact IHForall2].
 destruct x, y; cbn in *. repeat match goal with Hc : _ /\ _ |- _ => destruct Hc end.
 split; [congruence|assumption].
Qed.
Lemma event_steps_absent__batch_entry : forall waiting before,
 (forall task, In task waiting -> ~ In task (event_waiters before)) ->
 map (fun obj => (fun (e : EventAbs) l => Build_EventAbs e.(event_addr) e.(event_id) e.(event_options) e.(event_events) l) obj
   (filter (fun x => if in_dec Z.eq_dec x waiting then false else true)
     obj.(event_pending_addrs))) before = before.
Proof.
 intros waiting before H. rewrite <- (map_id before) at 2. apply map_ext_in.
 intros o Ho. rewrite absent_filter__batch_entry.
 - destruct o; reflexivity.
 - intros t Ht Hmem. apply (H t Ht). eapply object_pending_in__batch_entry; eauto.
Qed.
Lemma event_addresses__batch_entry : forall sg st,
 os_inv sg st |-- “ NoDup (map event_addr (os_events st)) ”.
Proof.
 intros sg st. unfold os_inv, event_inv. Intros.
 prop_apply_p (dll_nodup__batch_entry EventAbs
   (store_event (pure_suspend_sched_link (task_desc_map (os_tasks st))))
   (event_list_head (os_event_stable sg))
   (map event_link_node (os_events st))).
 Intros_p Hlinks. dump_pre_spatial. rewrite map_map in Hlinks.
 change (NoDup (map (fun o => let base := event_addr o in &(base # "Event" ->ₛ "link")) (os_events st))) in Hlinks.
 assert (HE : map (fun o => let base := event_addr o in &(base # "Event" ->ₛ "link")) (os_events st) =
   map (fun o : addr => &(o # "Event" ->ₛ "link")) (map event_addr (os_events st))) by now rewrite map_map.
 rewrite HE in Hlinks. now apply NoDup_map_inv in Hlinks.
Qed.
Lemma trace_mutex_nil__batch_entry : forall p b a,
 mutex_delete_resume_waiters p nil b a -> a = b.
Proof. intros p b a H; now inversion H. Qed.
Lemma trace_mutex_cons__batch_entry : forall p t tail b a,
 mutex_delete_resume_waiters p (t :: tail) b a -> exists m d,
  mutex_delete_resume_waiters p tail m a /\
  ktask_wakeup_step t (set_task_desc_exstatus d (-KERROR))
    (mutex_delete_set_exstatus t d b) m.
Proof.
 intros p t tail b a H; inversion H; subst.
 match goal with
 | Hs : mutex_delete_wakeup_head_step _ _ _ ?m,
   Ht : mutex_delete_resume_waiters _ tail ?m a |- _ =>
   destruct Hs as [obj [rest [d [marked [_ [_ [_ [_ [-> [Hw _]]]]]]]]]];
   exists m, d; auto
 end.
Qed.
Lemma trace_event_cons__batch_entry : forall id p t tail b a,
 event_resume_all_steps id p (t :: tail) b a -> exists m d,
  event_resume_all_steps id p tail m a /\
  ktask_wakeup_step t (set_task_desc_exstatus d (-KERROR))
    (mutex_delete_set_exstatus t d b) m.
Proof.
 intros id p t tail b a [m [[_ [d [_ [_ Hw]]]] Htail]].
 exists m, d. split; assumption.
Qed.
Lemma generic_trace_frame__batch_entry :
 forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall t tail b a, R (t::tail) b a -> exists m d,
   R tail m a /\
   ktask_wakeup_step t (set_task_desc_exstatus d (-KERROR))
     (mutex_delete_set_exstatus t d b) m) ->
 forall waiting b a, R waiting b a ->
 (forall t, In t waiting -> ~ In t b.(os_tasks).(sched_owned_tasks)) ->
 (task_idmanager_abs (os_tasks a), task_ptr_list (os_tasks a),
 sched_owned_tasks (os_tasks a), os_tick a, os_dataqueues a,
 assignRunningTask (os_assign a), assignCurrentPriority (os_assign a),
 zombie_queue a, os_recycle a, os_idle a,
 os_isr a, os_exstatus a) = (task_idmanager_abs (os_tasks b), task_ptr_list (os_tasks b),
 sched_owned_tasks (os_tasks b), os_tick b, os_dataqueues b,
 assignRunningTask (os_assign b), assignCurrentPriority (os_assign b),
 zombie_queue b, os_recycle b, os_idle b,
 os_isr b, os_exstatus b).
Proof.
 intros R Hnil Hcons waiting. induction waiting as [|task tail IH]; intros b a H Hown.
 - apply Hnil in H. now subst.
 - destruct (Hcons _ _ _ _ H) as [m [d [Ht Hw]]].
   pose proof (wakeup_owned _ _ _ _ Hw) as Hrem. cbn in Hrem.
   assert (Hkept : sched_owned_tasks (os_tasks m) = sched_owned_tasks (os_tasks b)).
   { destruct Hrem as [[_ ->]|[p [q [Hp _]]]]; [reflexivity|].
     exfalso; apply (Hown task (or_introl eq_refl)).
     rewrite Hp; apply in_or_app; right; now left. }
   rewrite (IH m a Ht) by (intros t Hin; rewrite Hkept; apply Hown; now right).
   destruct Hw. cbn in *.
   repeat first [assumption|progress f_equal].
Qed.
Lemma generic_trace_state__batch_entry :
 forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall t tail b a, R (t::tail) b a -> exists m d,
   R tail m a /\
   ktask_wakeup_step t (set_task_desc_exstatus d (-KERROR))
     (mutex_delete_set_exstatus t d b) m) ->
 forall waiting b a, R waiting b a ->
 (forall t, In t waiting -> ~ In t b.(os_tasks).(sched_owned_tasks)) ->
 a = replace_events a.(os_events)
   (replace_mutexes a.(os_mutexes)
    (replace_semaphores a.(os_semaphores)
     (replace_global_ready_vector a.(os_assign).(assignReadyVector)
       (replace_global_delays a.(os_delays)
         (replace_task_desc_map a.(os_tasks).(task_desc_map) b))))).
Proof.
 intros R Hnil Hcons waiting b a H Hown.
 pose proof (generic_trace_frame__batch_entry R Hnil Hcons waiting b a H Hown) as HF.
 destruct a as [aq ae am ase atasks ak ad aa az ar ai aisr ax].
 destruct b as [bq be bm bse bt bk bd ba bz br bi bisr bx].
 destruct atasks, bt, aa, ba. cbn in HF. inversion HF. subst. reflexivity.
Qed.
Lemma generic_trace_mutexes__batch_entry :
 forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall t tail b a, R (t::tail) b a -> exists m d,
   R tail m a /\
   ktask_wakeup_step t (set_task_desc_exstatus d (-KERROR))
     (mutex_delete_set_exstatus t d b) m) ->
 forall waiting b a, R waiting b a ->
 NoDup (mutex_waiters b.(os_mutexes)) ->
 a.(os_mutexes) = map (fun obj => mutex_delete_with_pending obj
    (filter (fun x => if in_dec Z.eq_dec x waiting then false else true)
      obj.(mutex_pending_addrs))) b.(os_mutexes).
Proof.
 intros R Hnil Hcons waiting b a H Hnd.
 eapply aggregate_waiters__batch_entry with (R:=R) (objs:=os_mutexes);
   try (intros []; reflexivity); try exact Hnil; try exact H.
 - intros task tl b' a' Hs.
   destruct (Hcons _ _ _ _ Hs) as [m [d [Hm Hw]]].
   exists m. split; [exact Hm|].
   exact (mutex_pairs__batch_entry task _ _ (wakeup_mutexes _ _ _ _ Hw)).
 - apply local_nodups__batch_entry. exact Hnd.
Qed.
Lemma generic_trace_semaphores__batch_entry :
 forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall t tail b a, R (t::tail) b a -> exists m d,
   R tail m a /\
   ktask_wakeup_step t (set_task_desc_exstatus d (-KERROR))
     (mutex_delete_set_exstatus t d b) m) ->
 forall waiting b a, R waiting b a ->
 NoDup (semaphore_waiters b.(os_semaphores)) ->
 a.(os_semaphores) = map (fun obj => Build_SemaphoreAbs obj.(semaphore_addr)
   obj.(semaphore_id) obj.(semaphore_value)
    (filter (fun x => if in_dec Z.eq_dec x waiting then false else true)
      obj.(semaphore_pending_addrs))) b.(os_semaphores).
Proof.
 intros R Hnil Hcons waiting b a H Hnd.
 eapply (aggregate_waiters__batch_entry SemaphoreAbs semaphore_pending_addrs
   (fun obj l => Build_SemaphoreAbs obj.(semaphore_addr) obj.(semaphore_id) obj.(semaphore_value) l))
   with (R:=R) (objs:=os_semaphores);
   try (intros []; reflexivity); try exact Hnil; try exact H.
 - intros task tl b' a' Hs.
   destruct (Hcons _ _ _ _ Hs) as [m [d [Hm Hw]]].
   exists m. split; [exact Hm|].
   exact (semaphore_pairs__batch_entry task _ _ (wakeup_semaphores _ _ _ _ Hw)).
 - apply local_nodups__batch_entry. exact Hnd.
Qed.
Lemma generic_trace_events__batch_entry :
 forall R : list addr -> VarGlobalState -> VarGlobalState -> Prop,
 (forall b a, R nil b a -> a = b) ->
 (forall t tail b a, R (t::tail) b a -> exists m d,
   R tail m a /\
   ktask_wakeup_step t (set_task_desc_exstatus d (-KERROR))
     (mutex_delete_set_exstatus t d b) m) ->
 forall waiting b a, R waiting b a ->
 NoDup (event_waiters b.(os_events)) ->
 a.(os_events) = map (fun obj => Build_EventAbs obj.(event_addr)
   obj.(event_id) obj.(event_options) obj.(event_events)
    (filter (fun x => if in_dec Z.eq_dec x waiting then false else true)
      obj.(event_pending_addrs))) b.(os_events).
Proof.
 intros R Hnil Hcons waiting b a H Hnd.
 eapply (aggregate_waiters__batch_entry EventAbs event_pending_addrs
   (fun obj l => Build_EventAbs obj.(event_addr) obj.(event_id) obj.(event_options) obj.(event_events) l))
   with (R:=R) (objs:=os_events);
   try (intros []; reflexivity); try exact Hnil; try exact H.
 - intros task tl b' a' Hs.
   destruct (Hcons _ _ _ _ Hs) as [m [d [Hm Hw]]].
   exists m. split; [exact Hm|].
   exact (event_pairs__batch_entry task _ _ (wakeup_events _ _ _ _ Hw)).
 - apply local_nodups__batch_entry. exact Hnd.
Qed.
Lemma nodup_map_injective__batch_entry : forall A B (f : A -> B) l,
 NoDup (map f l) ->
 forall a b, In a l -> In b l -> f a = f b -> a = b.
Proof.
 intros A B f l. induction l as [|x l IH]; intros Hnd a b Ha Hb Heq; [contradiction|].
 inversion Hnd as [|? ? Hnot Htail]; subst.
 destruct Ha as [<-|Ha], Hb as [<-|Hb]; auto.
 - exfalso. apply Hnot. rewrite Heq. now apply in_map.
 - exfalso. apply Hnot. rewrite <- Heq. now apply in_map.
Qed.
Lemma semaphore_pending_addresses__batch_entry : forall p waiting sems,
 map semaphore_addr (semaphore_set_pending p waiting sems) = map semaphore_addr sems.
Proof.
 intros p waiting sems. unfold semaphore_set_pending. rewrite map_map.
 apply map_ext. intro sem. destruct (Z.eq_dec (semaphore_addr sem) p); reflexivity.
Qed.
Lemma semaphore_pending_twice__batch_entry : forall p a b sems,
 semaphore_set_pending p a (semaphore_set_pending p b sems) =
 semaphore_set_pending p a sems.
Proof.
 intros p a b sems. unfold semaphore_set_pending. rewrite map_map.
 apply map_ext. intro sem. destruct (Z.eq_dec (semaphore_addr sem) p) as [Heq|Hneq].
 - cbn. destruct (Z.eq_dec (semaphore_addr sem) p); [reflexivity|contradiction].
 - destruct (Z.eq_dec (semaphore_addr sem) p); [contradiction|reflexivity].
Qed.
Lemma step_semaphores__batch_entry : forall p task tail before after,
 NoDup (map semaphore_addr (os_semaphores before)) ->
 semaphore_resume_one p task tail before after ->
 os_semaphores after = semaphore_set_pending p tail (os_semaphores before).
Proof.
 intros p task tail before after Hnd
 [sem [desc [Hin [Haddr [Hpending [Hd [Hs [Hframe Hsem]]]]]]]].
 destruct Hsem as [old [rest [Hinold [HaddrOld [HpendingOld Hafter]]]]].
 cbn in Hinold, Hafter.
 assert (Heq : sem=old) by (eapply nodup_map_injective__batch_entry; eauto; congruence).
 subst old. rewrite Hpending in HpendingOld. injection HpendingOld as <-.
 exact Hafter.
Qed.
Lemma steps_semaphores__batch_entry : forall p waiting before after,
 waiting <> [] ->
 NoDup (map semaphore_addr (os_semaphores before)) ->
 semaphore_resume_all_steps p waiting before after ->
 os_semaphores after = semaphore_set_pending p [] (os_semaphores before).
Proof.
 intros p waiting. induction waiting as [|task tail IH]; intros before after Hnon Hnd Hsteps;
 [contradiction|].
 destruct Hsteps as [middle [Hone Htail]].
 pose proof (step_semaphores__batch_entry _ _ _ _ _ Hnd Hone) as Hsem.
 destruct tail as [|next rest].
 - cbn in Htail. subst after. exact Hsem.
 - rewrite (IH middle after ltac:(discriminate)).
   + rewrite Hsem. apply semaphore_pending_twice__batch_entry.
   + rewrite Hsem, semaphore_pending_addresses__batch_entry. exact Hnd.
   + exact Htail.
Qed.
Lemma steps_preserved__batch_entry : forall p waiting before after,
 semaphore_resume_all_steps p waiting before after ->
 (task_idmanager_abs (os_tasks after), task_ptr_list (os_tasks after),
 sched_owned_tasks (os_tasks after), os_tick after,
 assignRunningTask (os_assign after), assignCurrentPriority (os_assign after),
 zombie_queue after, os_recycle after, os_idle after,
 os_mutexes after, os_dataqueues after, os_events after, os_isr after, os_exstatus after) = (task_idmanager_abs (os_tasks before), task_ptr_list (os_tasks before),
 sched_owned_tasks (os_tasks before), os_tick before,
 assignRunningTask (os_assign before), assignCurrentPriority (os_assign before),
 zombie_queue before, os_recycle before, os_idle before,
 os_mutexes before, os_dataqueues before, os_events before, os_isr before, os_exstatus before).
Proof.
 intros p waiting. induction waiting as [|task tail IH]; intros before after Hsteps.
 - cbn in Hsteps. subst after. reflexivity.
 - destruct Hsteps as [middle [Hone Htail]].
   rewrite (IH _ _ Htail).
   destruct Hone as [sem [desc [Hin [Ha [Hp [Hd [Hs [Hframe Hsem]]]]]]]].
   destruct Hframe.
   cbn in *. repeat first [assumption | progress f_equal].
Qed.
Lemma steps_global_state__batch_entry : forall p waiting before after,
 semaphore_resume_all_steps p waiting before after ->
 after = replace_semaphores (os_semaphores after)
   (replace_global_ready_vector (assignReadyVector (os_assign after))
     (replace_global_delays (os_delays after)
       (replace_task_desc_map (task_desc_map (os_tasks after)) before))).
Proof.
 intros p waiting before after Hsteps.
 pose proof (steps_preserved__batch_entry _ _ _ _ Hsteps) as Hframe.
 destruct before as [bq be bm bs bt btk bd ba bz br bi bisr bex].
 destruct after as [aq ae am as_ ats atk ad aa az ar ai aisr aex].
 destruct bt, ats, ba, aa. cbn in Hframe. inversion Hframe. subst. reflexivity.
Qed.
Lemma delay_shapes__batch_entry : forall sg st,
 os_inv sg st |--
 “ (NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays st))) /\
    (forall delay info, delay_inactive_map (os_delays st) delay = Some info ->
      ~ In (&(delay # "Delay" ->ₛ "link"))
        (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays st))))) ”.
Proof.
 intros sg st. unfold os_inv, delay_inv. Intros.
 prop_apply_p (dll_nodup__batch_entry TaskDelayAbs store_delay_info
   (delay_head_ptr sg) (delay_active_nodes (os_delays st))).
 Intros_p Hnd.
 prop_apply_p (delay_disjoint__batch_entry
   (delay_inactive_map (os_delays st)) (delay_active_nodes (os_delays st)) (delay_head_ptr sg)).
 Intros_p Hdis. dump_pre_spatial. now split.
Qed.
Lemma owner_waiter_facts__batch_entry : forall sg st,
 os_world_wf sg st ->
 NoDup (semaphore_waiters st.(os_semaphores) ++
   mutex_waiters st.(os_mutexes) ++ event_waiters st.(os_events)) /\
 (forall t, In t (semaphore_waiters st.(os_semaphores) ++
   mutex_waiters st.(os_mutexes) ++ event_waiters st.(os_events)) ->
   ~ In t st.(os_tasks).(sched_owned_tasks)).
Proof.
 intros sg st H. pose proof (os_wf_sched_nodup _ _ H) as Hnd.
 unfold os_sched_owners in Hnd.
 pose proof (disjoint_app__batch_entry _ _ _ Hnd) as Hd.
 apply NoDup_app_remove_l in Hnd. apply NoDup_app_remove_l in Hnd.
 apply NoDup_app_remove_l in Hnd.
 split; [exact Hnd|].
 intros t Hm Ho. apply (Hd t Ho). apply in_or_app; right. apply in_or_app; right. exact Hm.
Qed.
Lemma mutex_find_in__batch_entry : forall p st m,
 mutex_delete_find_addr p st = Some m -> In m st /\ mutex_addr m = p.
Proof.
 intros p st. induction st as [|x st IH]; intros m H; [discriminate|].
 cbn in H. destruct (Z.eq_dec (mutex_addr x) p) as [He|Hne].
 - injection H as Hm. subst m. split; [now left|exact He].
 - destruct (IH _ H) as [Hin Ha]. split; [now right|exact Ha].
Qed.
Lemma mutex_set_map__batch_entry : forall p w st,
 NoDup (map mutex_addr st) ->
 mutex_delete_set_pending p w st =
 map (fun o => if Z.eq_dec (mutex_addr o) p then mutex_delete_with_pending o w else o) st.
Proof.
 intros p w st; induction st as [|o st IH]; intro Hnd; [reflexivity|].
 inversion Hnd as [|? ? Hnot Htail]; subst.
 cbn. destruct (Z.eq_dec (mutex_addr o) p) as [Ho|Hne].
 - f_equal. rewrite <- (map_id st) at 1. apply map_ext_in.
   intros m Hm. destruct (Z.eq_dec (mutex_addr m) p) as [He|Hn]; [|reflexivity].
   exfalso. apply Hnot. rewrite Ho, <- He. now apply in_map.
 - f_equal; auto.
Qed.
Lemma step_sem_effect__batch_entry : forall p waiting before after,
 NoDup (map semaphore_addr before.(os_semaphores)) ->
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before))) ->
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
        (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before)))) ->
 semaphore_resume_all_steps p waiting before after ->
 semaphore_resume_all_effect p waiting before after.
Proof.
 intros p waiting before after Hsem Hnd Hdis Hsteps.
 destruct waiting as [|task tail]; [exact Hsteps|].
 assert (Hnil : forall b a, semaphore_resume_all_steps p nil b a -> a = b) by (intros b a H; exact H).
 pose proof (steps_task_facts__batch_entry _ Hnil (core_sem_cons__batch_entry p) _ _ _ Hsteps)
   as [Htasks [Hsuspended Hmap]].
 cbn [semaphore_resume_all_effect]. split; [exact Htasks|].
 split; [exact Hsuspended|].
 exists (assignReadyVector (os_assign after)). split.
 - eapply steps_ready__batch_entry; [exact Hnil|exact (core_sem_cons__batch_entry p)|exact Hsteps].
 - pose proof (steps_global_state__batch_entry p (task::tail) before after Hsteps) as Hglobal.
   rewrite (steps_semaphores__batch_entry p (task::tail) before after ltac:(discriminate) Hsem Hsteps) in Hglobal.
   rewrite (steps_delays__batch_entry _ Hnil (core_sem_cons__batch_entry p) _ _ _ Hsteps Hnd Hdis) in Hglobal.
   rewrite Hmap in Hglobal. exact Hglobal.
Qed.
Lemma waiter_partitions__batch_entry : forall (s m e : list addr),
 NoDup (s ++ m ++ e) ->
 NoDup s /\ NoDup m /\ NoDup e /\
 (forall t, In t s -> ~ In t m) /\
 (forall t, In t s -> ~ In t e) /\
 (forall t, In t m -> ~ In t e).
Proof.
 intros s m e H.
 pose proof (NoDup_app_remove_l _ _ H) as Hme.
 pose proof (disjoint_app__batch_entry _ _ _ H) as Hd.
 repeat split.
 - exact (NoDup_app_remove_r _ _ H).
 - exact (NoDup_app_remove_r _ _ Hme).
 - exact (NoDup_app_remove_l _ _ Hme).
 - intros t Hs Hm. apply (Hd t Hs). apply in_or_app; auto.
 - intros t Hs He. apply (Hd t Hs). apply in_or_app; auto.
 - exact (disjoint_app__batch_entry _ _ _ Hme).
Qed.
Lemma step_mutex_effect__batch_entry : forall sg p waiting before after m,
 mutex_delete_find_addr p before.(os_mutexes) = Some m ->
 m.(mutex_pending_addrs) = waiting ->
 os_world_wf sg before ->
 NoDup (map mutex_addr before.(os_mutexes)) ->
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before))) ->
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
        (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before)))) ->
 mutex_delete_resume_waiters p waiting before after ->
 mutex_delete_resume_all_step p before after.
Proof.
 intros sg p waiting b a m Hfind Hwaiting Hwf Hkeys Hnd Hdis Hsteps.
 pose proof (owner_waiter_facts__batch_entry _ _ Hwf) as [Hpart Hown].
 destruct (waiter_partitions__batch_entry _ _ _ Hpart) as
   [Hns [Hnm [Hne [Hdsm [Hdse Hdme]]]]].
 destruct (mutex_find_in__batch_entry _ _ _ Hfind) as [Hm Haddr].
 assert (Hmem : forall t, In t waiting -> In t (mutex_waiters (os_mutexes b))).
 { intros t Hin. unfold mutex_waiters.
   eapply object_pending_in__batch_entry; [exact Hm|now rewrite Hwaiting]. }
 assert (Howned : forall t, In t waiting -> ~ In t (sched_owned_tasks (os_tasks b))).
 { intros t Hin; apply Hown. apply in_or_app; right. apply in_or_app; left. now apply Hmem. }
 pose proof (generic_trace_state__batch_entry _ (trace_mutex_nil__batch_entry p)
   (trace_mutex_cons__batch_entry p) _ _ _ Hsteps Howned) as HS.
 pose proof (generic_trace_mutexes__batch_entry _ (trace_mutex_nil__batch_entry p)
   (trace_mutex_cons__batch_entry p) _ _ _ Hsteps Hnm) as Hmu.
 pose proof (generic_trace_semaphores__batch_entry _ (trace_mutex_nil__batch_entry p)
   (trace_mutex_cons__batch_entry p) _ _ _ Hsteps Hns) as Hse.
 pose proof (generic_trace_events__batch_entry _ (trace_mutex_nil__batch_entry p)
   (trace_mutex_cons__batch_entry p) _ _ _ Hsteps Hne) as Hev.
 rewrite (target_filter__batch_entry _ mutex_pending_addrs mutex_addr
   mutex_delete_with_pending _ m waiting ltac:(intros []; reflexivity)
   Hm Hwaiting Hkeys Hnm), Haddr, <- (mutex_set_map__batch_entry p nil _ Hkeys) in Hmu.
 rewrite semaphore_steps_absent__batch_entry in Hse by
   (intros t Ht Hin; exact (Hdsm t Hin (Hmem t Ht))).
 rewrite event_steps_absent__batch_entry in Hev by
   (intros t Ht Hin; exact (Hdme t (Hmem t Ht) Hin)).
 pose proof (steps_task_facts__batch_entry _ (trace_mutex_nil__batch_entry p)
   (core_mutex_cons__batch_entry p) _ _ _ Hsteps) as [_ [_ Hmap]].
 pose proof (steps_delays__batch_entry _ (trace_mutex_nil__batch_entry p)
   (core_mutex_cons__batch_entry p) _ _ _ Hsteps Hnd Hdis) as Hdelay.
 pose proof (steps_ready__batch_entry _ (trace_mutex_nil__batch_entry p)
   (core_mutex_cons__batch_entry p) _ _ _ Hsteps) as Hready.
 exists m, a.(os_assign).(assignReadyVector). split; [exact Hfind|].
 cbn zeta. rewrite Hwaiting. split; [exact Hready|].
 rewrite Hmu, Hse, Hev, Hmap, Hdelay in HS.
 exact HS.
Qed.
Lemma step_event_effect__batch_entry : forall sg id p waiting before after e,
 In e before.(os_events) ->
 e.(event_addr) = p -> e.(event_pending_addrs) = waiting ->
 os_world_wf sg before ->
 NoDup (map event_addr before.(os_events)) ->
 NoDup (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before))) ->
 (forall x info, delay_inactive_map (os_delays before) x = Some info ->
   ~ In (&(x # "Delay" ->ₛ "link"))
        (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays before)))) ->
 event_resume_all_steps id p waiting before after ->
 event_resume_all_effect p waiting before after.
Proof.
 intros sg id p waiting b a e He Haddr Hwaiting Hwf Hkeys Hnd Hdis Hsteps.
 destruct waiting as [|t tl]; [exact Hsteps|].
 assert (Hnil : forall b a, event_resume_all_steps id p nil b a -> a = b) by (intros b' a' H; exact H).
 pose proof (owner_waiter_facts__batch_entry _ _ Hwf) as [Hpart Hown].
 destruct (waiter_partitions__batch_entry _ _ _ Hpart) as
   [Hns [Hnm [Hne [Hdsm [Hdse Hdme]]]]].
 assert (Hmem : forall q, In q (t::tl) -> In q (event_waiters (os_events b))).
 { intros q Hin. unfold event_waiters.
   eapply object_pending_in__batch_entry; [exact He|now rewrite Hwaiting]. }
 assert (Howned : forall q, In q (t::tl) -> ~ In q (sched_owned_tasks (os_tasks b))).
 { intros q Hin; apply Hown. apply in_or_app; right. apply in_or_app; right. now apply Hmem. }
 pose proof (generic_trace_state__batch_entry _ Hnil
   (trace_event_cons__batch_entry id p) _ _ _ Hsteps Howned) as HS.
 pose proof (generic_trace_mutexes__batch_entry _ Hnil
   (trace_event_cons__batch_entry id p) _ _ _ Hsteps Hnm) as Hmu.
 pose proof (generic_trace_semaphores__batch_entry _ Hnil
   (trace_event_cons__batch_entry id p) _ _ _ Hsteps Hns) as Hse.
 pose proof (generic_trace_events__batch_entry _ Hnil
   (trace_event_cons__batch_entry id p) _ _ _ Hsteps Hne) as Hev.
 rewrite (target_filter__batch_entry _ event_pending_addrs event_addr
   (fun e l => Build_EventAbs e.(event_addr) e.(event_id) e.(event_options) e.(event_events) l)
   _ e (t::tl) ltac:(intros []; reflexivity) He Hwaiting Hkeys Hne), Haddr in Hev.
 rewrite semaphore_steps_absent__batch_entry in Hse by
   (intros q Hq Hin; exact (Hdse q Hin (Hmem q Hq))).
 rewrite mutex_steps_absent__batch_entry in Hmu by
   (intros q Hq Hin; exact (Hdme q Hin (Hmem q Hq))).
 pose proof (steps_task_facts__batch_entry _ Hnil
   (core_event_cons__batch_entry id p) _ _ _ Hsteps) as [Hn [Hall Hmap]].
 pose proof (steps_delays__batch_entry _ Hnil
   (core_event_cons__batch_entry id p) _ _ _ Hsteps Hnd Hdis) as Hdelay.
 pose proof (steps_ready__batch_entry _ Hnil
   (core_event_cons__batch_entry id p) _ _ _ Hsteps) as Hready.
 split; [exact Hn|]. split; [exact Hall|].
 exists a.(os_assign).(assignReadyVector). split; [exact Hready|].
 rewrite Hmu, Hse, Hev, Hmap, Hdelay in HS.
 exact HS.
Qed.
Lemma complete_batch_effect__batch_entry : forall sg q st w,
 resume_queue_pending q st w ->
 os_inv sg st |-- “ resume_queue_progress q st st w ”.
Proof.
 intros sg q st w Hpending.
 prop_apply_p (delay_shapes__batch_entry sg st).
 Intros_p Hdelay. destruct Hdelay as [Hnd Hdis].
 unfold resume_queue_progress. destruct q as [p|p|p].
 - prop_apply_p (mutex_addresses__batch_entry sg st). Intros_p Haddr.
   unfold os_inv. Intros_p Hwf.
   dump_pre_spatial. intros final _ Hstep.
   destruct Hpending as [m [Hfind Hwaiting]].
   exact (step_mutex_effect__batch_entry sg p w st final m Hfind Hwaiting Hwf Haddr Hnd Hdis Hstep).
 - prop_apply_p (semaphore_addresses__batch_entry sg st). Intros_p Haddr.
   dump_pre_spatial. intros final _ Hstep. destruct Hpending as [s [Hin [Ha Hw]]].
   exists s. split; [exact Hin|]. split; [exact Ha|].
   rewrite Hw. exact (step_sem_effect__batch_entry p w st final Haddr Hnd Hdis Hstep).
 - prop_apply_p (event_addresses__batch_entry sg st). Intros_p Haddr.
   unfold os_inv. Intros_p Hwf.
   dump_pre_spatial. intros final _ [e [He [Ha [Hw Hstep]]]].
   exists e. split; [exact He|]. split; [exact Ha|].
   rewrite Hw. exact (step_event_effect__batch_entry sg (event_id e) p w st final e
     He Ha Hw Hwf Haddr Hnd Hdis Hstep).
Qed.
Lemma entry_queue__batch_entry : forall sg before q X current,
 monadesafe_lib.safeExec (LastSeen before) (abs_resume_all_queue sg q) X ->
 Crtos_RTrans before current -> current_task_running current ->
 os_inv sg current |-- “ exists waiting, resume_queue_pending q current waiting ”.
Proof.
 intros sg before q X current H Hrel Hrun.
 unfold abs_resume_all_queue in H.
 destruct H as [states [Hseen Hwp]].
 apply (proj1 (MonadErrHoare.wp_bind _ _ _ states)) in Hwp.
 apply (proj1 (MonadErrHoare.wp_assertS _ _ states)) in Hwp.
 destruct Hwp as [Hentry _].
 unfold LastSeen in Hseen.
 pose proof (Hentry current ((proj2 (Hseen current)) Hrel) Hrun) as Hpresent.
 prop_apply_p Hpresent. Intros_p Hp.
 dump_pre_spatial. destruct q; simpl in Hp |- *.
 - destruct Hp as [m Hm]. exists (mutex_pending_addrs m), m. auto.
 - destruct Hp as [s [Hs Ha]]. exists (semaphore_pending_addrs s), s. auto.
 - destruct Hp as [e [He Ha]]. exists (event_pending_addrs e), e. auto.
Qed.
Lemma dllseg_conflict__next_read : forall A (storeA : addr -> A -> Assertion)
 l x px y py q v,
 In q (map (@getPtr A) l) ->
 (&(q # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> v) **
 DLL.dllseg storeA x px y py l |-- “ False ”.
Proof.
 intros A storeA l. induction l as [|n tail IH]; intros x px y py q v Hin.
 - contradiction.
 - cbn in Hin. cbn [DLL.dllseg]. Intros z. subst x. fold (DLL.dllseg storeA z (getPtr n) y py tail).
   destruct Hin as [Heq|Hin].
   + subst q.
     prop_apply_p (dup_store_ptr
       (&(((getPtr n)) # "SysDoubleLinklistNode" ->ₛ "node_prev")) v px).
     Intros_p Hfalse. contradiction.
   + prop_apply_p (IH z (getPtr n) y py q v Hin).
     Intros_p Hfalse. contradiction.
Qed.
Lemma dllseg_nodup__next_read : forall A (storeA : addr -> A -> Assertion)
 l x px y py,
 DLL.dllseg storeA x px y py l |-- “ NoDup (map (@getPtr A) l) ”.
Proof.
 intros A storeA l. induction l as [|n tail IH]; intros x px y py.
 - cbn [DLL.dllseg]. Intros. dump_pre_spatial. constructor.
 - cbn [DLL.dllseg]. Intros z. fold (@DLL.dllseg A storeA). subst x.
   prop_apply_p (IH z (getPtr n) y py).
   Intros_p Hnd.
   destruct (in_dec Z.eq_dec (getPtr n) (map (@getPtr A) tail)) as [Hin|Hnot].
   + prop_apply_p (dllseg_conflict__next_read A storeA tail
       z (getPtr n) y py (getPtr n) px Hin).
     Intros_p Hfalse. contradiction.
   + dump_pre_spatial. constructor; assumption.
Qed.
Lemma dll_nodup__next_read : forall A (storeA : addr -> A -> Assertion) head l,
 DLL.store_dll storeA head l |-- “ NoDup (map (@getPtr A) l) ”.
Proof.
 intros. unfold DLL.store_dll. Intros h pt.
 prop_apply_p (dllseg_nodup__next_read A storeA l h head head pt).
 Intros_p Hnd. dump_pre_spatial. exact Hnd.
Qed.
Lemma dllseg_payload__next_read : forall {A} (P:addr -> A -> Assertion) l n x px y py,
 In n l -> DLL.dllseg P x px y py l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.dllseg P x px y py l).
Proof.
 intros A P l. induction l as [|a l IH]; intros n x px y py Hin; [contradiction|].
 simpl in Hin. simpl DLL.dllseg. Intros z. subst x.
 destruct Hin as [Heq|Hin].
 - subst a. cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
   Exists z. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; reflexivity].
 - sep_apply_l_atomic (IH n z (getPtr a) y py Hin).
   cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
   sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P z (getPtr a) y py l)).
   Exists z. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; reflexivity].
Qed.
Lemma dll_payload__next_read : forall {A} (P:addr -> A -> Assertion) l n head,
 In n l -> DLL.store_dll P head l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.store_dll P head l).
Proof.
 intros A P l n head Hin. unfold DLL.store_dll at 1. Intros h pt.
 sep_apply_l_atomic (dllseg_payload__next_read P l n h head head pt Hin).
 cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
 sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P h head head pt l)).
 unfold DLL.store_dll. Exists h pt. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; tauto].
Qed.
Lemma mutex_find_member__next_read : forall p ms m,
  mutex_delete_find_addr p ms = Some m -> In m ms /\ mutex_addr m = p.
Proof.
  intros p ms. induction ms as [|a ms IH]; intros m Hfind; simpl in Hfind; [discriminate|].
  destruct (Z.eq_dec (mutex_addr a) p); [inversion Hfind; subst; simpl; auto|].
  destruct (IH m Hfind); simpl; auto.
Qed.
Lemma wait_dll_focus__next_read : forall st head waiting,
  task_world_wf st ->
  DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
       head (map sched_link_node waiting) |--
  EX next, “ resume_next_select st head waiting next ” &&
  &(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next **
  ((&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next) -*
    DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
       head (map sched_link_node waiting)).
Proof.
  intros st head waiting Htask.
  unfold DLL.store_dll at 1. Intros h pt.
  destruct waiting as [|first tail].
  - cbn [map DLL.dllseg]. Intros.
    Exists h. split_pure_spatial.
    + cancel (&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> h).
      apply_sepcon_adjoint.
      unfold DLL.store_dll. Exists h pt.
      cbn [map DLL.dllseg]. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    + dump_pre_spatial. left; split; [reflexivity|tauto].
  - cbn [map DLL.dllseg sched_link_node getPtr getData]. Intros z. subst h.
    unfold pure_suspend_sched_link, pure_published_slink at 1. Intros desc.
    destruct (Z.eq_dec (sched_link_of first) head) as [Heq|Hneq].
    { subst head.
      prop_apply_p (dup_store_ptr (&(((sched_link_of first)) # "SysDoubleLinklistNode" ->ₛ "node_next"))
        (sched_link_of first) z).
      Intros_p Hfalse. contradiction. }
    Exists (sched_link_of first).
    split_pure_spatial.
    + cancel (&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first).
      apply_sepcon_adjoint.
      unfold DLL.store_dll. Exists (sched_link_of first) pt.
      split_pure_spatial.
      * cbn [map DLL.dllseg sched_link_node getPtr getData]. Exists z.
        unfold pure_suspend_sched_link, pure_published_slink at 2. Exists desc.
        split_pure_spatial; [sepcon_right_assoc; cancel | split_pures; dump_pre_spatial; tauto].
      * split_pures; dump_pre_spatial; tauto.
    + dump_pre_spatial. right. exists first, tail, desc.
      destruct H0 as [Hreg [_ Hstat]].
      repeat split; try assumption; try reflexivity.
      exact (task_wf_aligned st Htask first desc Hreg).
Qed.
Lemma payload_pending_mutex__next_read : forall wait link (m : MutexAbs),
  store_mutex wait link m |--
  DLL.store_dll wait (mutex_pending_head (mutex_addr m))
    (map sched_link_node (mutex_pending_addrs m)) **
  (DLL.store_dll wait (mutex_pending_head (mutex_addr m))
    (map sched_link_node (mutex_pending_addrs m)) -* store_mutex wait link m).
Proof.
 intros wait link m.
 unfold store_mutex at 1. Intros.
 change (map mutex_wait_node (mutex_pending_addrs m))
   with (map sched_link_node (mutex_pending_addrs m)).
 change (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")) with (mutex_pending_head (mutex_addr m)).
 cancel (DLL.store_dll wait (mutex_pending_head (mutex_addr m)) (map sched_link_node (mutex_pending_addrs m))).
 apply_sepcon_adjoint.
 unfold store_mutex.
 change (map mutex_wait_node (mutex_pending_addrs m))
   with (map sched_link_node (mutex_pending_addrs m)).
 change (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")) with (mutex_pending_head (mutex_addr m)).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma payload_pending_semaphore__next_read : forall wait link (s : SemaphoreAbs),
  store_semaphore wait link s |--
  DLL.store_dll wait (semaphore_pending_head (semaphore_addr s))
    (map sched_link_node (semaphore_pending_addrs s)) **
  (DLL.store_dll wait (semaphore_pending_head (semaphore_addr s))
    (map sched_link_node (semaphore_pending_addrs s)) -* store_semaphore wait link s).
Proof.
 intros wait link s.
 unfold store_semaphore at 1. Intros.
 change (map semaphore_wait_node (semaphore_pending_addrs s))
   with (map sched_link_node (semaphore_pending_addrs s)).
 change (&(((semaphore_addr s)) # "Semaphore" ->ₛ "pend_list")) with (semaphore_pending_head (semaphore_addr s)).
 cancel (DLL.store_dll wait (semaphore_pending_head (semaphore_addr s)) (map sched_link_node (semaphore_pending_addrs s))).
 apply_sepcon_adjoint.
 unfold store_semaphore.
 change (map semaphore_wait_node (semaphore_pending_addrs s))
   with (map sched_link_node (semaphore_pending_addrs s)).
 change (&(((semaphore_addr s)) # "Semaphore" ->ₛ "pend_list")) with (semaphore_pending_head (semaphore_addr s)).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma payload_pending_event__next_read : forall wait link (e : EventAbs),
  store_event wait link e |--
  DLL.store_dll wait (event_pending_head (event_addr e))
    (map sched_link_node (event_pending_addrs e)) **
  (DLL.store_dll wait (event_pending_head (event_addr e))
    (map sched_link_node (event_pending_addrs e)) -* store_event wait link e).
Proof.
 intros wait link e.
 unfold store_event at 1. Intros.
 change (map event_wait_node (event_pending_addrs e))
   with (map sched_link_node (event_pending_addrs e)).
 change (&(((event_addr e)) # "Event" ->ₛ "pend_list")) with (event_pending_head (event_addr e)).
 cancel (DLL.store_dll wait (event_pending_head (event_addr e)) (map sched_link_node (event_pending_addrs e))).
 apply_sepcon_adjoint.
 unfold store_event.
 change (map event_wait_node (event_pending_addrs e))
   with (map sched_link_node (event_pending_addrs e)).
 change (&(((event_addr e)) # "Event" ->ₛ "pend_list")) with (event_pending_head (event_addr e)).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma borrow_selected_next__next_read : forall sg st selected waiting,
 resume_queue_pending selected st waiting ->
 os_inv sg st |--
 EX next,
 “ os_world_wf sg st ” && “ resume_queue_unique selected st ” &&
 “ resume_next_select st (resume_all_queue_head selected) waiting next ” &&
 (&(((resume_all_queue_head selected)) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next) **
 mutex_resume_next_restore sg st (resume_all_queue_head selected) next.
Proof.
 intros sg st selected waiting Hp.
 destruct selected as [p|p|p].
  - destruct Hp as [m [Hfind Hwaiting]].
    destruct (mutex_find_member__next_read p _ m Hfind) as [Hmem Haddr].
    cbn [resume_all_queue_head].
    unfold os_inv at 1. Intros_p Hworld.
    unfold task_inv at 1. Intros_p Htask.
    unfold mutex_inv at 1. Intros_p Hctx.
    prop_apply_p (dll_nodup__next_read MutexAbs (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      sg.(os_mutex_stable).(mutex_list_head) (map mutex_link_node st.(os_mutexes))).
    Intros_p Hnd.
    assert (Hu : resume_queue_unique (ResumeMutex p) st).
    { cbn [resume_queue_unique].
       assert (Hnd' : NoDup (map (fun a => &(a # "Mutex" ->ₛ "link")) (map mutex_addr st.(os_mutexes)))).
       { rewrite !map_map in *. exact Hnd. }
       now apply NoDup_map_inv in Hnd'. }
    sep_apply_l_atomic (dll_payload__next_read
      (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      (map mutex_link_node st.(os_mutexes)) (mutex_link_node m) sg.(os_mutex_stable).(mutex_list_head)
      (in_map mutex_link_node _ _ Hmem)).
    sepcon_right_assoc.
    rewrite (payload_pending_mutex__next_read (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
      (getPtr (mutex_link_node m)) (getData (mutex_link_node m))) at 1.
    sepcon_right_assoc.
    rewrite (wait_dll_focus__next_read st (mutex_pending_head (mutex_addr m)) (mutex_pending_addrs m) Htask) at 1.
    sepcon_right_assoc. Intros next.
    match goal with Hs : resume_next_select _ _ _ _ |- _ => rename Hs into Hsel end.
    Exists next.
    split_pure_spatial.
    + rewrite <- Haddr. unfold mutex_resume_next_restore.
      cancel (&(((mutex_pending_head (mutex_addr m))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next).
      apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim1
        (&(((mutex_pending_head (mutex_addr m))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next)
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (mutex_pending_head (mutex_addr m)) (map sched_link_node (mutex_pending_addrs m)))).
      cbn [mutex_link_node getPtr getData].
      sep_apply_l_atomic (derivable1_wand_elim1
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (mutex_pending_head (mutex_addr m)) (map sched_link_node (mutex_pending_addrs m)))
        (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((mutex_addr m)) # "Mutex" ->ₛ "link")) m)).
      sep_apply_l_atomic (derivable1_wand_elim1
        (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((mutex_addr m)) # "Mutex" ->ₛ "link")) m)
        (DLL.store_dll (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
          sg.(os_mutex_stable).(mutex_list_head) (map mutex_link_node st.(os_mutexes)))).
      unfold os_inv, task_inv, mutex_inv.
      split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
    + split_pures; dump_pre_spatial; try assumption.
      now rewrite <- Haddr, <- Hwaiting.
  - destruct Hp as [s [Hmem [Haddr Hwaiting]]].
    cbn [resume_all_queue_head].
    unfold os_inv at 1. Intros_p Hworld.
    unfold task_inv at 1. Intros_p Htask.
    unfold semaphore_inv at 1. Intros_p Hctx.
    prop_apply_p (dll_nodup__next_read SemaphoreAbs (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      sg.(os_semaphore_stable).(semaphore_list_head) (map semaphore_link_node st.(os_semaphores))).
    Intros_p Hnd.
    assert (Hu : resume_queue_unique (ResumeSemaphore p) st).
    { cbn [resume_queue_unique].
       assert (Hnd' : NoDup (map (fun a => &(a # "Semaphore" ->ₛ "link")) (map semaphore_addr st.(os_semaphores)))).
       { rewrite !map_map in *. exact Hnd. }
       now apply NoDup_map_inv in Hnd'. }
    sep_apply_l_atomic (dll_payload__next_read
      (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      (map semaphore_link_node st.(os_semaphores)) (semaphore_link_node s) sg.(os_semaphore_stable).(semaphore_list_head)
      (in_map semaphore_link_node _ _ Hmem)).
    sepcon_right_assoc.
    rewrite (payload_pending_semaphore__next_read (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
      (getPtr (semaphore_link_node s)) (getData (semaphore_link_node s))) at 1.
    sepcon_right_assoc.
    rewrite (wait_dll_focus__next_read st (semaphore_pending_head (semaphore_addr s)) (semaphore_pending_addrs s) Htask) at 1.
    sepcon_right_assoc. Intros next.
    match goal with Hs : resume_next_select _ _ _ _ |- _ => rename Hs into Hsel end.
    Exists next.
    split_pure_spatial.
    + rewrite <- Haddr. unfold mutex_resume_next_restore.
      cancel (&(((semaphore_pending_head (semaphore_addr s))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next).
      apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim1
        (&(((semaphore_pending_head (semaphore_addr s))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next)
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (semaphore_pending_head (semaphore_addr s)) (map sched_link_node (semaphore_pending_addrs s)))).
      cbn [semaphore_link_node getPtr getData].
      sep_apply_l_atomic (derivable1_wand_elim1
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (semaphore_pending_head (semaphore_addr s)) (map sched_link_node (semaphore_pending_addrs s)))
        (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((semaphore_addr s)) # "Semaphore" ->ₛ "link")) s)).
      sep_apply_l_atomic (derivable1_wand_elim1
        (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((semaphore_addr s)) # "Semaphore" ->ₛ "link")) s)
        (DLL.store_dll (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
          sg.(os_semaphore_stable).(semaphore_list_head) (map semaphore_link_node st.(os_semaphores)))).
      unfold os_inv, task_inv, semaphore_inv.
      split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
    + split_pures; dump_pre_spatial; try assumption.
      now rewrite <- Haddr, <- Hwaiting.
  - destruct Hp as [e [Hmem [Haddr Hwaiting]]].
    cbn [resume_all_queue_head].
    unfold os_inv at 1. Intros_p Hworld.
    unfold task_inv at 1. Intros_p Htask.
    unfold event_inv at 1. Intros_p Hctx.
    prop_apply_p (dll_nodup__next_read EventAbs (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      sg.(os_event_stable).(event_list_head) (map event_link_node st.(os_events))).
    Intros_p Hnd.
    assert (Hu : resume_queue_unique (ResumeEvent p) st).
    { cbn [resume_queue_unique].
       assert (Hnd' : NoDup (map (fun a => &(a # "Event" ->ₛ "link")) (map event_addr st.(os_events)))).
       { rewrite !map_map in *. exact Hnd. }
       now apply NoDup_map_inv in Hnd'. }
    sep_apply_l_atomic (dll_payload__next_read
      (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      (map event_link_node st.(os_events)) (event_link_node e) sg.(os_event_stable).(event_list_head)
      (in_map event_link_node _ _ Hmem)).
    sepcon_right_assoc.
    rewrite (payload_pending_event__next_read (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
      (getPtr (event_link_node e)) (getData (event_link_node e))) at 1.
    sepcon_right_assoc.
    rewrite (wait_dll_focus__next_read st (event_pending_head (event_addr e)) (event_pending_addrs e) Htask) at 1.
    sepcon_right_assoc. Intros next.
    match goal with Hs : resume_next_select _ _ _ _ |- _ => rename Hs into Hsel end.
    Exists next.
    split_pure_spatial.
    + rewrite <- Haddr. unfold mutex_resume_next_restore.
      cancel (&(((event_pending_head (event_addr e))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next).
      apply_sepcon_adjoint.
      sep_apply_l_atomic (derivable1_wand_elim1
        (&(((event_pending_head (event_addr e))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next)
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (event_pending_head (event_addr e)) (map sched_link_node (event_pending_addrs e)))).
      cbn [event_link_node getPtr getData].
      sep_apply_l_atomic (derivable1_wand_elim1
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (event_pending_head (event_addr e)) (map sched_link_node (event_pending_addrs e)))
        (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((event_addr e)) # "Event" ->ₛ "link")) e)).
      sep_apply_l_atomic (derivable1_wand_elim1
        (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((event_addr e)) # "Event" ->ₛ "link")) e)
        (DLL.store_dll (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
          sg.(os_event_stable).(event_list_head) (map event_link_node st.(os_events)))).
      unfold os_inv, task_inv, event_inv.
      split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
    + split_pures; dump_pre_spatial; try assumption.
      now rewrite <- Haddr, <- Hwaiting.
Qed.
Lemma borrow_exstatus_for_error__exstatus : forall sg held p desc,
  task_desc_map (os_tasks held) p = Some desc ->
  os_inv sg held |--
  (&(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> tdExstatus desc) **
  mutex_resume_exstatus_restore sg (mutex_delete_set_exstatus p desc held) p (-KERROR).
Proof.
  intros global initial target0 descriptor Htarget.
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
    forall nodes x px y py, DLL.dllseg P x px y py nodes |-- DLL.dllseg Q x px y py nodes).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [DLL.dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [DLL.dllseg]. fold (@DLL.dllseg A P) (@DLL.dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change (DLL.dllseg Q z x y py rest |-- DLL.dllseg Q z x y py rest). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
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
        change (DLL.store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q (&(p # "Semaphore" ->ₛ "pend_list")) (map semaphore_wait_node (semaphore_pending_addrs v))). cancel.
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
        change (DLL.store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q (&(p # "Mutex" ->ₛ "pend_list")) (map mutex_wait_node (mutex_pending_addrs v))). cancel.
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
        change (DLL.store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q (&(p # "Event" ->ₛ "pend_list")) (map event_wait_node (event_pending_addrs v))). cancel.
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
  rename global into sg; rename initial into held; rename target0 into p; rename descriptor into desc; rename Htarget into Hlookup.
  unfold mutex_resume_exstatus_restore, mutex_delete_set_exstatus.
  fold (up p desc held).
  set (R :=
    “ os_world_wf sg held /\ task_world_wf held ” &&
    IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
      held.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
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
IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
    held.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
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
  sep_apply_l_atomic Hcut.
  cancel (&(p # "TaskDescriptor" ->ₛ "exstatus") # Int |-> tdExstatus desc).
  apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
Qed.
Lemma dll_focus__registered_id : forall {A} (P : addr -> A -> Assertion) l n x px y py,
 In n l ->
 DLL.dllseg P x px y py l |--
 P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.dllseg P x px y py l).
Proof.
 intros A P l. induction l as [|a l IH]; intros n x px y py H; simpl in H; [contradiction|].
 destruct H as [<-|H].
 - cbn [DLL.dllseg]. Intros z. subst x.
   cancel (P (getPtr a) (getData a)).
   apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
   Exists z. split_pure_spatial; [fold (DLL.dllseg P z (getPtr a) y py l); cancel (P (getPtr a) (getData a)); cancel (DLL.dllseg P z (getPtr a) y py l); cancel| split_pures; dump_pre_spatial; auto].
 - cbn [DLL.dllseg]. Intros z. subst x.
   sep_apply_l_atomic (IH n z (getPtr a) y py H).
   cancel (P (getPtr n) (getData n)).
   apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
   sep_apply_l_atomic (derivable1_wand_elim2 (P (getPtr n) (getData n)) (DLL.dllseg P z (getPtr a) y py l)).
   Exists z. split_pure_spatial; [fold (DLL.dllseg P z (getPtr a) y py l); cancel (P (getPtr a) (getData a)); cancel (DLL.dllseg P z (getPtr a) y py l); cancel| split_pures; dump_pre_spatial; auto].
Qed.
Lemma bucket_focus__registered_id : forall head nodes node,
 In node nodes ->
 IDNode.store_idbucket head nodes |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket head nodes).
Proof.
 intros head nodes node Hin. destruct nodes as [|a ns]; [contradiction|].
 unfold IDNode.store_idbucket, IDNode.store_idnodes, DLL.store_dll.
 Intros x y.
 sep_apply (dll_focus__registered_id IDNode.store_idnode (IDNode.idnodes_to_dll (a::ns))
   (IDNode.idnode_to_dll node) x head head y (in_map _ _ _ Hin)).
 cbn [getPtr getData IDNode.idnode_to_dll].
 cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
 apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
 sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
   (DLL.dllseg IDNode.store_idnode x head head y (IDNode.idnodes_to_dll (a::ns)))).
 Exists x y. split_pure_spatial.
 - cancel (DLL.dllseg IDNode.store_idnode x head head y (IDNode.idnodes_to_dll (a::ns))). cancel.
 - split_pures; dump_pre_spatial; auto.
Qed.
Lemma buckets_focus__registered_id : forall ht i bs node,
 In node (List.concat bs) ->
 IDNode.store_idbucket_list ht i bs |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket_list ht i bs).
Proof.
 intros ht i bs. revert i. induction bs as [|b bs IH]; intros i node H.
 - contradiction.
 - simpl in H. apply in_app_iff in H. unfold IDNode.store_idbucket_list at 1; fold IDNode.store_idbucket_list.
   destruct H as [H|H].
   + sep_apply (bucket_focus__registered_id (ht+i*sizeof("SysDoubleLinklistNode")) b node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket (ht+i*sizeof("SysDoubleLinklistNode")) b)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*sizeof("SysDoubleLinklistNode")) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
   + sep_apply (IH (i+1) node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket_list ht (i+1) bs)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*sizeof("SysDoubleLinklistNode")) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
Qed.
Lemma in_Znth__registered_id : forall {A} (l:list A) a d,
 In a l -> exists i, 0<=i<Zlength l /\ Znth i l d = a.
Proof.
 intros A l. induction l as [|b l IH]; intros a d H; [contradiction|].
 destruct H as [<-|H].
 - exists 0. split; [rewrite Zlength_cons; pose proof (Zlength_nonneg l); lia|reflexivity].
 - destruct (IH a d H) as [i [Hr He]]. exists (i+1).
   split; [rewrite Zlength_cons; lia|].
   rewrite Znth_cons by lia. replace (i+1-1) with i by lia. exact He.
Qed.
Lemma bucket_pure__registered_id : forall sm m n,
 IDNode.idbuckets_ok (idmax sm) (hoffset sm) (idlist m) (idbuckets m) ->
 In n (List.concat (idbuckets m)) ->
 0 <= idnode_id n < idmax sm /\
 IDNode.idmanager_query m (idnode_id n) = true /\
 In n (Znth (IDNode.idmanager_bucket_index sm (idnode_id n)) (idbuckets m) nil).
Proof.
 intros sm m n Hok Hin.
 destruct Hok as [Hoff [Hlen [Hids [Hnodes [Hidx Hperm]]]]].
 assert (HidIn : In (idnode_id n) (idlist m)).
 { eapply Permutation_in; [exact Hperm|]. apply in_map. exact Hin. }
 split.
 - destruct Hids as [Hb _]. apply (proj1 (Forall_forall _ _) Hb _ HidIn).
 - split.
   + unfold IDNode.idmanager_query. apply IDNode.id_in_ids_true_iff. exact HidIn.
   + apply in_concat in Hin. destruct Hin as [bucket [Hb Hn]].
     destruct (in_Znth__registered_id _ bucket nil Hb) as [i [Hi He]].
     pose proof (IDNode.idbuckets_index_ok_Znth (hoffset sm) 0 (idbuckets m) i Hi Hidx) as Hfor.
     rewrite He in Hfor. apply (proj1 (Forall_forall _ _) Hfor) in Hn as Heq.
     unfold IDNode.idmanager_bucket_index. rewrite Heq. replace (0+i) with i by lia. rewrite He. exact Hn.
Qed.
Lemma id_addr__registered_id : forall t, &((( &(t # "TaskDescriptor" ->ₛ "id"))) # "IdNode" ->ₛ "id") = &(t # "TaskDescriptor" ->ₛ "id" .ₛ "id").
Proof. intros. csimpl. reflexivity. Qed.
Lemma node_close__registered_id : forall node,
 idnode_addr node <> 0 ->
 (&(((idnode_addr node)) # "IdNode" ->ₛ "id") # UShort |-> idnode_id node) |--
 IDNode.store_idnode (IDNode.idnode_link node) node.
Proof. intros. unfold IDNode.store_idnode. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; auto]. Qed.
Lemma borrow_registered_task_id__registered_id : forall sg st task d,
  task_desc_map (os_tasks st) task = Some d ->
  os_inv sg st |--
  EX task_id : Z,
    “ 0 <= task_id ” && “ task_id < 65536 ” &&
    “ get_task_with_idnode_success sg st task_id task ” &&
    ((&(task # "TaskDescriptor" ->ₛ "id" .ₛ "id") # UShort |-> task_id) **
     mutex_resume_id_restore sg st task task_id).
Proof.
  intros sg st target desc Hlookup.
  unfold os_inv at 1. Intros.
  unfold task_inv at 1. Intros.
  pose proof (task_wf_map_present st H0 target desc Hlookup) as Ht.
  assert (Haddr : In (&(target # "TaskDescriptor" ->ₛ "id")) (map idnode_addr (task_id_nodes st))).
  { eapply Permutation.Permutation_in; [apply Permutation.Permutation_sym; exact (task_wf_id_nodes st H0)|].
    apply in_map_iff. exists target. split; [reflexivity|exact Ht]. }
  apply in_map_iff in Haddr. destruct Haddr as [node [Haddr Hnode]].
  unfold IDNode.store_idmanager at 1. Intros.
  pose proof (bucket_pure__registered_id _ _ node H1 Hnode) as [Hbounds [Hquery Hbucket]].
  unfold IDNode.store_idbuckets at 1.
  sep_apply_l_atomic (buckets_focus__registered_id (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st))) node Hnode).
  unfold IDNode.store_idnode at 1. Intros.
  prop_apply_p (store_ushort_range (&(((idnode_addr node)) # "IdNode" ->ₛ "id")) (idnode_id node)).
  Intros.
  Exists (idnode_id node).
  split_pure_spatial.
  - rewrite Haddr, id_addr__registered_id.
    cancel (&(target # "TaskDescriptor" ->ₛ "id" .ₛ "id") # UShort |-> idnode_id node).
    unfold mutex_resume_id_restore.
    apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
    rewrite <- id_addr__registered_id, <- Haddr.
    sep_apply_l_atomic (node_close__registered_id node (proj1 H2)).
    sep_apply_l_atomic (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
      (IDNode.store_idbucket_list (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st))))).
    unfold os_inv, task_inv, IDNode.store_idmanager, IDNode.store_idbuckets.
    split_pure_spatial.
    + cancel (IDNode.store_idbucket_list (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st)))). cancel.
    + split_pures; dump_pre_spatial; auto.
  - split_pures; dump_pre_spatial; try assumption; try lia.
    unfold get_task_with_idnode_success.
    split; [exact Hbounds|]. split; [exact Hquery|].
    exists (idnode_addr node). split; [exact Haddr|].
    split; [destruct node; exact Hbucket|exact Ht].
Qed.
Lemma nodup_app_parts__wakeup_step {A : Type} (xs ys : list A) :
  NoDup (xs ++ ys) ->
  NoDup xs /\ NoDup ys /\ (forall a, In a xs -> ~ In a ys).
Proof.
  induction xs as [|x xs IH]; cbn; intro H.
  - repeat split; auto. constructor.
  - inversion H as [|? ? Hnot Hnd]; subst.
    destruct (IH Hnd) as [Hxs [Hys Hdis]].
    repeat split; auto.
    + constructor; auto. intro Hin. apply Hnot. apply in_or_app. auto.
    + intros a [<-|Hin] Hy.
      * apply Hnot. apply in_or_app. auto.
      * exact (Hdis a Hin Hy).
Qed.
Lemma absent_remove__wakeup_step (t : addr) xs ys :
  ~ In t xs -> remove_found_prop t xs ys -> ys = xs.
Proof.
  intros Hnot [[_ <-]|[p [s [-> _]]]]; auto.
  exfalso. apply Hnot. apply in_or_app. right. now left.
Qed.
Lemma waiter_list_absent__wakeup_step {A : Type}
    (get : A -> list addr) (upd : A -> list addr -> A) (R : A -> A -> Prop)
    (t : addr) (xs ys : list A)
    (Hself : forall x, upd x (get x) = x)
    (Hrel : forall x y, R x y -> y = upd x (get y) /\ remove_found_prop t (get x) (get y)) :
  Forall2 R xs ys -> ~ In t (List.concat (map get xs)) -> ys = xs.
Proof.
  induction 1 as [|x y xs ys Hxy Hpair IH]; simpl; intro Habs; auto.
  destruct (Hrel x y Hxy) as [Hdata Hrm].
  assert (Hget : get y = get x).
  { eapply absent_remove__wakeup_step; [|exact Hrm].
    intro Hin. apply Habs. apply in_or_app. auto. }
  rewrite Hget, Hself in Hdata.
  rewrite Hdata, IH; auto.
  intro Hin. apply Habs. apply in_or_app. auto.
Qed.
Lemma waiter_list_head__wakeup_step {A : Type}
    (get : A -> list addr) (upd : A -> list addr -> A) (R : A -> A -> Prop)
    (t : addr) (rest : list addr) (chosen : A) (xs ys : list A)
    (Hself : forall x, upd x (get x) = x)
    (Hrel : forall x y, R x y -> y = upd x (get y) /\ remove_found_prop t (get x) (get y)) :
  Forall2 R xs ys -> NoDup (List.concat (map get xs)) ->
  In chosen xs -> get chosen = t :: rest ->
  exists pre post, xs = (pre ++ chosen :: post)%list /\ ys = (pre ++ upd chosen rest :: post)%list.
Proof.
  induction 1 as [|x y xs ys Hxy Hpair IH]; simpl; intros Hnd Hin Hhead.
  - contradiction.
  - destruct (nodup_app_parts__wakeup_step _ _ Hnd) as [Hleft [Hright Hdis]].
    destruct (Hrel x y Hxy) as [Hdata Hrm].
    destruct Hin as [<-|Hin].
    + assert (Hget : get y = rest).
      { eapply remove_found_deterministic; [exact Hleft|exact Hrm|].
        rewrite Hhead. exact (remove_found_at_split t nil rest). }
      assert (Habs : ~ In t (List.concat (map get xs))).
      { apply Hdis. rewrite Hhead. now left. }
      pose proof (waiter_list_absent__wakeup_step get upd R t xs ys Hself Hrel Hpair Habs) as ->.
      exists nil, xs. simpl. split; [reflexivity|]. rewrite Hget in Hdata. now rewrite Hdata.
    + assert (Hrightin : In t (List.concat (map get xs))).
      { apply in_concat. exists (get chosen). split.
        - apply in_map. exact Hin.
        - rewrite Hhead. now left. }
      assert (Hget : get y = get x).
      { eapply absent_remove__wakeup_step; [|exact Hrm].
        intro Hxin. exact (Hdis t Hxin Hrightin). }
      rewrite Hget, Hself in Hdata.
      destruct (IH Hright Hin Hhead) as [pre [post [Hxs Hys]]].
      exists (x :: pre), post. simpl. now rewrite Hxs, Hys, Hdata.
Qed.
Lemma waiter_class_nodup__wakeup_step sg st :
  os_world_wf sg st ->
  let own := st.(os_tasks).(sched_owned_tasks) in
  let sem := semaphore_waiters st.(os_semaphores) in
  let mut := mutex_waiters st.(os_mutexes) in
  let evt := event_waiters st.(os_events) in
  NoDup sem /\ NoDup mut /\ NoDup evt /\
  (forall t, In t sem -> ~ In t own /\ ~ In t mut /\ ~ In t evt) /\
  (forall t, In t mut -> ~ In t own /\ ~ In t sem /\ ~ In t evt) /\
  (forall t, In t evt -> ~ In t own /\ ~ In t sem /\ ~ In t mut).
Proof.
  intro H. pose proof (os_wf_sched_nodup sg st H) as N.
  unfold os_sched_owners in N.
  destruct (nodup_app_parts__wakeup_step _ _ N) as [_ [N1 D1]].
  destruct (nodup_app_parts__wakeup_step _ _ N1) as [_ [N2 _]].
  destruct (nodup_app_parts__wakeup_step _ _ N2) as [_ [N3 _]].
  destruct (nodup_app_parts__wakeup_step _ _ N3) as [NS [N4 DS]].
  destruct (nodup_app_parts__wakeup_step _ _ N4) as [NM [NE DM]].
  cbv zeta.
  split; [exact NS|]. split; [exact NM|]. split; [exact NE|].
  split.
  - intros t Hin. split; [|split]; intro Hb.
    + apply (D1 t Hb).
      apply in_or_app; right. apply in_or_app; right. apply in_or_app; now left.
    + apply (DS t Hin). apply in_or_app; now left.
    + apply (DS t Hin). apply in_or_app; now right.
  - split.
    + intros t Hin. split; [|split]; intro Hb.
      * apply (D1 t Hb). apply in_or_app; right. apply in_or_app; right.
        apply in_or_app; right. apply in_or_app; now left.
      * apply (DS t Hb). apply in_or_app; now left.
      * exact (DM t Hin Hb).
    + intros t Hin. split; [|split]; intro Hb.
      * apply (D1 t Hb). apply in_or_app; right. apply in_or_app; right.
        apply in_or_app; right. apply in_or_app; now right.
      * apply (DS t Hb). apply in_or_app; now right.
      * exact (DM t Hb Hin).
Qed.
Lemma mutex_remove_step_view__wakeup_step t xs ys :
  mutex_remove_waiter_step t xs ys ->
  (~ In t (mutex_waiters xs) -> ys = xs) /\
  (forall chosen rest, NoDup (mutex_waiters xs) ->
    In chosen xs -> chosen.(mutex_pending_addrs) = t :: rest ->
    exists pre post, xs = (pre ++ chosen :: post)%list /\
      ys = (pre ++ mutex_delete_with_pending chosen rest :: post)%list).
Proof.
  intro H.
  assert (Hself : forall x : MutexAbs, mutex_delete_with_pending x x.(mutex_pending_addrs) = x).
  { now destruct x. }
  assert (Hrel : forall x y, (fun old new => new.(mutex_addr) = old.(mutex_addr) /\ new.(mutex_id) = old.(mutex_id) /\ new.(mutex_value) = old.(mutex_value) /\ new.(mutex_recursive_count) = old.(mutex_recursive_count) /\ new.(mutex_original_priority) = old.(mutex_original_priority) /\ new.(mutex_holder) = old.(mutex_holder) /\ remove_found_prop t old.(mutex_pending_addrs) new.(mutex_pending_addrs)) x y ->
    y = mutex_delete_with_pending x y.(mutex_pending_addrs) /\
    remove_found_prop t x.(mutex_pending_addrs) y.(mutex_pending_addrs)).
  { destruct x, y; cbn; intros (Haddr & Hid & Hvalue & Hrecursive_count & Horiginal_priority & Hholder & Hrm).
    subst. split; [reflexivity|exact Hrm]. }
  split.
  - exact (waiter_list_absent__wakeup_step mutex_pending_addrs mutex_delete_with_pending _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__wakeup_step mutex_pending_addrs mutex_delete_with_pending
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma semaphore_remove_step_view__wakeup_step t xs ys :
  semaphore_remove_waiter_step t xs ys ->
  (~ In t (semaphore_waiters xs) -> ys = xs) /\
  (forall chosen rest, NoDup (semaphore_waiters xs) ->
    In chosen xs -> chosen.(semaphore_pending_addrs) = t :: rest ->
    exists pre post, xs = (pre ++ chosen :: post)%list /\
      ys = (pre ++ (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) chosen rest :: post)%list).
Proof.
  intro H.
  assert (Hself : forall x : SemaphoreAbs, (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) x x.(semaphore_pending_addrs) = x).
  { now destruct x. }
  assert (Hrel : forall x y, (fun old new => new.(semaphore_addr) = old.(semaphore_addr) /\ new.(semaphore_id) = old.(semaphore_id) /\ new.(semaphore_value) = old.(semaphore_value) /\ remove_found_prop t old.(semaphore_pending_addrs) new.(semaphore_pending_addrs)) x y ->
    y = (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) x y.(semaphore_pending_addrs) /\
    remove_found_prop t x.(semaphore_pending_addrs) y.(semaphore_pending_addrs)).
  { destruct x, y; cbn; intros (Haddr & Hid & Hvalue & Hrm).
    subst. split; [reflexivity|exact Hrm]. }
  split.
  - exact (waiter_list_absent__wakeup_step semaphore_pending_addrs (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__wakeup_step semaphore_pending_addrs (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma event_remove_step_view__wakeup_step t xs ys :
  event_remove_waiter_step t xs ys ->
  (~ In t (event_waiters xs) -> ys = xs) /\
  (forall chosen rest, NoDup (event_waiters xs) ->
    In chosen xs -> chosen.(event_pending_addrs) = t :: rest ->
    exists pre post, xs = (pre ++ chosen :: post)%list /\
      ys = (pre ++ (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) chosen rest :: post)%list).
Proof.
  intro H.
  assert (Hself : forall x : EventAbs, (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) x x.(event_pending_addrs) = x).
  { now destruct x. }
  assert (Hrel : forall x y, (fun old new => new.(event_addr) = old.(event_addr) /\ new.(event_id) = old.(event_id) /\ new.(event_options) = old.(event_options) /\ new.(event_events) = old.(event_events) /\ remove_found_prop t old.(event_pending_addrs) new.(event_pending_addrs)) x y ->
    y = (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) x y.(event_pending_addrs) /\
    remove_found_prop t x.(event_pending_addrs) y.(event_pending_addrs)).
  { destruct x, y; cbn; intros (Haddr & Hid & Hoptions & Hevents & Hrm).
    subst. split; [reflexivity|exact Hrm]. }
  split.
  - exact (waiter_list_absent__wakeup_step event_pending_addrs (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__wakeup_step event_pending_addrs (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma mutex_find_member__wakeup_step p xs m :
  mutex_delete_find_addr p xs = Some m -> In m xs /\ m.(mutex_addr) = p.
Proof.
  induction xs as [|x xs IH]; simpl; try discriminate.
  destruct (Z.eq_dec (mutex_addr x) p) as [E|N].
  - intro H. inversion H; subst. auto.
  - intro H. destruct (IH H) as [? ?]. auto.
Qed.
Lemma mutex_update_split__wakeup_step p rest pre chosen post :
  chosen.(mutex_addr) = p -> ~ In p (map mutex_addr pre) ->
  mutex_delete_set_pending p rest (pre ++ chosen :: post)%list =
    (pre ++ mutex_delete_with_pending chosen rest :: post)%list.
Proof.
  intros E. induction pre as [|x pre IH]; simpl; intro N.
  - destruct (Z.eq_dec chosen.(mutex_addr) p); congruence.
  - destruct (Z.eq_dec x.(mutex_addr) p) as [B|B].
    + exfalso. apply N. now left.
    + f_equal. apply IH. auto.
Qed.
Lemma mutex_find_split__wakeup_step p pre (chosen : MutexAbs) post :
  chosen.(mutex_addr) = p -> ~ In p (map mutex_addr pre) ->
  mutex_delete_find_addr p (pre ++ chosen :: post)%list = Some chosen.
Proof.
  intros E. induction pre as [|x pre IH]; simpl; intro N.
  - destruct (Z.eq_dec chosen.(mutex_addr) p); congruence.
  - destruct (Z.eq_dec x.(mutex_addr) p) as [B|B].
    + exfalso. apply N. now left.
    + apply IH. auto.
Qed.
Lemma key_unique__wakeup_step {A : Type} (key : A -> addr) xs x y :
  NoDup (map key xs) -> In x xs -> In y xs -> key x = key y -> x = y.
Proof.
  revert x y. induction xs as [|z xs IH]; cbn; intros x y Hnd Hx Hy E;
    [contradiction|].
  inversion Hnd as [|? ? Hnot Htail]; subst.
  destruct Hx as [<-|Hx], Hy as [<-|Hy]; auto.
  - exfalso. apply Hnot. rewrite E. now apply in_map.
  - exfalso. apply Hnot. rewrite <- E. now apply in_map.
Qed.
Lemma map_update_absent__wakeup_step {A : Type} (key : A -> addr)
    (upd : A -> A) p xs :
  ~ In p (map key xs) ->
  map (fun x => if Z.eq_dec (key x) p then upd x else x) xs = xs.
Proof.
  induction xs as [|x xs IH]; simpl; intro N; [reflexivity|].
  destruct (Z.eq_dec (key x) p) as [B|B].
  - exfalso. apply N. now left.
  - f_equal. apply IH. auto.
Qed.
Lemma map_update_split__wakeup_step {A : Type} (key : A -> addr)
    (upd : A -> A) p pre (chosen : A) post :
  key chosen = p -> ~ In p (map key pre) -> ~ In p (map key post) ->
  map (fun x => if Z.eq_dec (key x) p then upd x else x) (pre ++ chosen :: post)%list =
    (pre ++ upd chosen :: post)%list.
Proof.
  intros E Npre Npost. rewrite map_app.
  rewrite (map_update_absent__wakeup_step key upd p pre Npre). cbn.
  destruct (Z.eq_dec (key chosen) p); [|congruence].
  now rewrite (map_update_absent__wakeup_step key upd p post Npost).
Qed.
Lemma wakeup_pending_frame__wakeup_step task desc marked after :
  ktask_wakeup_step task desc marked after ->
  after.(os_tasks).(sched_owned_tasks) = marked.(os_tasks).(sched_owned_tasks) ->
  after.(os_events) = marked.(os_events) ->
  after.(os_mutexes) = marked.(os_mutexes) ->
  ktask_wakeup_pending_frame task desc marked after.
Proof.
  intros W Howned Hevent Hmutex. destruct W. constructor; assumption.
Qed.
Lemma wakeup_refines_selected_queue__wakeup_step sg q held current desc task rest after :
  os_world_wf sg current ->
  resume_queue_unique q current ->
  resume_queue_pending q current (task :: rest) ->
  resume_queue_progress q held current (task :: rest) ->
  current.(os_tasks).(task_desc_map) task = Some desc ->
  desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
  ktask_wakeup_step task (set_task_desc_exstatus desc (-KERROR))
    (mutex_delete_set_exstatus task desc current) after ->
  resume_queue_pending q after rest /\ resume_queue_progress q held after rest.
Proof.
  intros Hwf Hunique Hpending Hprogress Hlookup Hstat Hstep.
  destruct (waiter_class_nodup__wakeup_step sg current Hwf)
    as [NS [NM [NE [DS [DM DE]]]]].
  pose proof (@wakeup_mutexes _ _ _ _ Hstep) as WM.
  pose proof (@wakeup_semaphores _ _ _ _ Hstep) as WS.
  pose proof (@wakeup_events _ _ _ _ Hstep) as WE.
  change (mutex_remove_waiter_step task current.(os_mutexes) after.(os_mutexes)) in WM.
  change (semaphore_remove_waiter_step task current.(os_semaphores) after.(os_semaphores)) in WS.
  change (event_remove_waiter_step task current.(os_events) after.(os_events)) in WE.
  destruct (mutex_remove_step_view__wakeup_step _ _ _ WM) as [Mabs Mhead].
  destruct (semaphore_remove_step_view__wakeup_step _ _ _ WS) as [Sabs Shead].
  destruct (event_remove_step_view__wakeup_step _ _ _ WE) as [Eabs Ehead].
  destruct q as [p|p|p]; cbn [resume_queue_pending resume_queue_unique] in Hpending, Hunique.
  - destruct Hpending as [m [Hfind Hhead]].
    destruct (mutex_find_member__wakeup_step _ _ _ Hfind) as [Hin HA].
    destruct (Mhead m rest NM Hin Hhead) as [pre [post [Hbefore Hafter]]].
    assert (Npre : ~ In p (map mutex_addr pre)).
    { rewrite Hbefore, map_app in Hunique. cbn in Hunique.
      rewrite HA in Hunique. intro Hin'. apply (NoDup_remove_2 _ _ _ Hunique).
      apply in_or_app. auto. }
    split.
    + exists (mutex_delete_with_pending m rest). split; [|reflexivity].
      rewrite Hafter. apply mutex_find_split__wakeup_step; assumption.
    + intros final Hfinal Htail. apply (Hprogress final Hfinal).
      eapply mutex_delete_resume_cons; [|exact Htail].
      exists m, rest, desc, (mutex_delete_set_exstatus task desc current).
      split; [exact Hfind|]. split; [exact Hhead|]. split; [exact Hlookup|].
      split; [exact Hstat|]. split; [reflexivity|]. split; [exact Hstep|].
      rewrite Hafter, Hbefore. symmetry. apply mutex_update_split__wakeup_step; assumption.
  - destruct Hpending as [s [Hin [HA Hhead]]].
    assert (Hwait : In task (semaphore_waiters current.(os_semaphores))).
    { unfold semaphore_waiters. apply in_concat.
      exists s.(semaphore_pending_addrs). split; [now apply in_map|].
      rewrite Hhead. now left. }
    destruct (DS task Hwait) as [Nown [Nmut Nevt]].
    assert (Hown : after.(os_tasks).(sched_owned_tasks) =
      (mutex_delete_set_exstatus task desc current).(os_tasks).(sched_owned_tasks)).
    { eapply absent_remove__wakeup_step; [exact Nown|exact (@wakeup_owned _ _ _ _ Hstep)]. }
    destruct (Shead s rest NS Hin Hhead) as [pre [post [Hbefore Hafter]]].
    assert (Nkeys : ~ In p (map semaphore_addr pre ++ map semaphore_addr post)%list).
    { rewrite Hbefore, map_app in Hunique. cbn in Hunique.
      rewrite HA in Hunique. exact (NoDup_remove_2 _ _ _ Hunique). }
    set (snew := {| semaphore_addr := s.(semaphore_addr); semaphore_id := s.(semaphore_id);
      semaphore_value := s.(semaphore_value); semaphore_pending_addrs := rest |}).
    assert (Hset : after.(os_semaphores) = semaphore_set_pending p rest current.(os_semaphores)).
    { unfold semaphore_set_pending. rewrite Hafter, Hbefore. symmetry.
      apply (map_update_split__wakeup_step semaphore_addr
        (fun obj => {| semaphore_addr := obj.(semaphore_addr);
           semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value);
           semaphore_pending_addrs := rest |}) p pre s post); [exact HA| |];
      intro Hbad; apply Nkeys; apply in_or_app; auto. }
    split.
    + exists snew. split.
      * rewrite Hafter. apply in_or_app. right. now left.
      * simpl. auto.
    + intros final Hfinal Htail. apply (Hprogress final Hfinal).
      cbn [semaphore_resume_all_steps]. exists after. split; [|exact Htail].
      exists s, desc. split; [exact Hin|]. split; [exact HA|]. split; [exact Hhead|].
      split; [exact Hlookup|]. split; [exact Hstat|].
      change (wakeup_semaphore_head p task (set_task_desc_exstatus desc (-KERROR))
        (mutex_delete_set_exstatus task desc current) after).
      split.
      * eapply wakeup_pending_frame__wakeup_step; [exact Hstep|exact Hown|exact (Eabs Nevt)|exact (Mabs Nmut)].
      * exists s, rest. repeat split; assumption.
  - destruct Hpending as [e [Hin [HA Hhead]]].
    destruct (Ehead e rest NE Hin Hhead) as [pre [post [Hbefore Hafter]]].
    set (enew := {| event_addr := e.(event_addr); event_id := e.(event_id);
      event_options := e.(event_options); event_events := e.(event_events);
      event_pending_addrs := rest |}).
    assert (Hmem : In enew after.(os_events)).
    { rewrite Hafter. apply in_or_app. right. now left. }
    assert (HafterUnique : NoDup (map event_addr after.(os_events))).
    { rewrite Hafter, map_app. cbn.
      rewrite Hbefore, map_app in Hunique. exact Hunique. }
    split.
    + exists enew. simpl. auto.
    + intros final Hfinal Htail. apply (Hprogress final Hfinal).
      destruct Htail as [selected [Hselected [Haddr [Hrest Hsteps]]]].
      assert (Hsame : enew = selected).
      { eapply key_unique__wakeup_step with (key := event_addr); eauto.
        simpl. congruence. }
      subst selected. exists e. split; [exact Hin|]. split; [exact HA|]. split; [exact Hhead|].
      cbn [event_resume_all_steps]. exists after. split; [|exact Hsteps].
      split.
      * exists e. repeat split; assumption.
      * exists desc. split; [exact Hlookup|]. split; [exact Hstat|exact Hstep].
Qed.
Lemma resume_empty_effect__batch_exit :
  forall selected held current remaining,
    resume_queue_pending selected current remaining ->
    resume_queue_progress selected held current remaining ->
    resume_next_select current (resume_all_queue_head selected)
      remaining (resume_all_queue_head selected) ->
    resume_all_queue_effect selected held current.
Proof.
  intros selected held current remaining Hpending Hprogress Hnext.
  unfold resume_next_select in Hnext.
  destruct Hnext as [[-> _]|[first [tail [d [_ [_ [Hneq _]]]]]]].
  2: contradiction Hneq; reflexivity.
  specialize (Hprogress current Hpending).
  apply Hprogress.
  destruct selected as [p|p|p]; simpl in *.
  - destruct Hpending as [m [Hfind Hempty]].
    eapply mutex_delete_resume_nil; eauto.
  - reflexivity.
  - destruct Hpending as [e [Hin [Haddr Hempty]]].
    exists e. repeat split; assumption || reflexivity.
Qed.
Lemma resume_empty_exec__batch_exit :
  forall sg selected before held current X,
    Crtos_RTrans before held ->
    current_task_running held ->
    resume_all_queue_effect selected held current ->
    monadesafe_lib.safeExec (LastSeen before) (abs_resume_all_queue sg selected) X ->
    monadesafe_lib.safeExec (LastSeen current) (MonadErr.ret KOK) X.
Proof.
  intros sg selected before held current X HR Hrun Heffect Hsafe.
  unfold abs_resume_all_queue in Hsafe.
  apply monadesafe_lib.safeExec_assertS_seq in Hsafe.
  eapply (monadesafe_lib.highstependret_derive _ _ KOK
            (fun _ => LastSeen current)); [|exact Hsafe].
  unfold monadesafe_lib.hs_eval.
  intros states [_ Hseen].
  exists (Crtos_RTrans current). split; [|unfold LastSeen; intro z; split; intro H; exact H].
  eapply task_atomic_cmd_intro.
  - apply (proj2 (Hseen held)). exact HR.
  - exact Hrun.
  - split; [reflexivity|exact Heffect].
Qed.
