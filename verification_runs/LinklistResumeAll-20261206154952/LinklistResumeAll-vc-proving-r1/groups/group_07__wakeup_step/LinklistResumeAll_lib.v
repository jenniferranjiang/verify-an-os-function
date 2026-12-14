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

