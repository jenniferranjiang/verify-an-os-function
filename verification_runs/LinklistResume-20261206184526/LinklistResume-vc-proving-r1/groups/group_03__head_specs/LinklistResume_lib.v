From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.

From Coq Require Import Strings.String.
From SimpleC.SL Require Import Mem SeparationLogic CNotation.
Require Import Logic.LogicGenerator.demo932.Interface.
Require Import CRTOS_Verify.lib.pendlist.LinklistResume.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreAbandon.
Import IDNode DLL KTaskCNotation.
Local Open Scope string_scope.
Local Open Scope sac.

From Coq Require Import Lia.
Lemma dllseg_payload__head_specs : forall {A} (P:addr -> A -> Assertion) l n x px y py,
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
Lemma dll_payload__head_specs : forall {A} (P:addr -> A -> Assertion) l n head,
 In n l -> DLL.store_dll P head l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.store_dll P head l).
Proof.
 intros A P l n head Hin. unfold DLL.store_dll at 1. Intros h pt.
 sep_apply_l_atomic (dllseg_payload__head_specs P l n h head head pt Hin).
 cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
 sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P h head head pt l)).
 unfold DLL.store_dll. Exists h pt. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; tauto].
Qed.
Lemma payload_pending_mutex__head_specs : forall wait link (m : MutexAbs),
  store_mutex wait link m |--
  DLL.store_dll wait (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list"))
    (map sched_link_node (mutex_pending_addrs m)) **
  (DLL.store_dll wait (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list"))
    (map sched_link_node (mutex_pending_addrs m)) -* store_mutex wait link m).
Proof.
 intros wait link m.
 unfold store_mutex at 1. Intros.
 change (map mutex_wait_node (mutex_pending_addrs m))
   with (map sched_link_node (mutex_pending_addrs m)).
 change (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")) with (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")).
 cancel (DLL.store_dll wait (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")) (map sched_link_node (mutex_pending_addrs m))).
 apply_sepcon_adjoint.
 unfold store_mutex.
 change (map mutex_wait_node (mutex_pending_addrs m))
   with (map sched_link_node (mutex_pending_addrs m)).
 change (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")) with (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma payload_pending_semaphore__head_specs : forall wait link (s : SemaphoreAbs),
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
Lemma payload_pending_event__head_specs : forall wait link (e : EventAbs),
  store_event wait link e |--
  DLL.store_dll wait (&(((event_addr e)) # "Event" ->ₛ "pend_list"))
    (map sched_link_node (event_pending_addrs e)) **
  (DLL.store_dll wait (&(((event_addr e)) # "Event" ->ₛ "pend_list"))
    (map sched_link_node (event_pending_addrs e)) -* store_event wait link e).
Proof.
 intros wait link e.
 unfold store_event at 1. Intros.
 change (map event_wait_node (event_pending_addrs e))
   with (map sched_link_node (event_pending_addrs e)).
 change (&(((event_addr e)) # "Event" ->ₛ "pend_list")) with (&(((event_addr e)) # "Event" ->ₛ "pend_list")).
 cancel (DLL.store_dll wait (&(((event_addr e)) # "Event" ->ₛ "pend_list")) (map sched_link_node (event_pending_addrs e))).
 apply_sepcon_adjoint.
 unfold store_event.
 change (map event_wait_node (event_pending_addrs e))
   with (map sched_link_node (event_pending_addrs e)).
 change (&(((event_addr e)) # "Event" ->ₛ "pend_list")) with (&(((event_addr e)) # "Event" ->ₛ "pend_list")).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma nodup_map_injective__head_specs : forall A B (f : A -> B) l,
 NoDup (map f l) ->
 forall a b, In a l -> In b l -> f a = f b -> a = b.
Proof.
 intros A B f l. induction l as [|x l IH]; intros Hnd a b Ha Hb Heq; [contradiction|].
 inversion Hnd as [|? ? Hnot Htail]; subst.
 destruct Ha as [<-|Ha], Hb as [<-|Hb]; auto.
 - exfalso. apply Hnot. rewrite Heq. now apply in_map.
 - exfalso. apply Hnot. rewrite <- Heq. now apply in_map.
Qed.
Lemma nodup_app_parts__head_specs {A : Type} (xs ys : list A) :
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
Lemma absent_remove__head_specs (t : addr) xs ys :
  ~ In t xs -> remove_found_prop t xs ys -> ys = xs.
Proof.
  intros Hnot [[_ <-]|[p [s [-> _]]]]; auto.
  exfalso. apply Hnot. apply in_or_app. right. now left.
Qed.
Lemma waiter_list_absent__head_specs {A : Type}
    (get : A -> list addr) (upd : A -> list addr -> A) (R : A -> A -> Prop)
    (t : addr) (xs ys : list A)
    (Hself : forall x, upd x (get x) = x)
    (Hrel : forall x y, R x y -> y = upd x (get y) /\ remove_found_prop t (get x) (get y)) :
  Forall2 R xs ys -> ~ In t (List.concat (map get xs)) -> ys = xs.
Proof.
  induction 1 as [|x y xs ys Hxy Hpair IH]; simpl; intro Habs; auto.
  destruct (Hrel x y Hxy) as [Hdata Hrm].
  assert (Hget : get y = get x).
  { eapply absent_remove__head_specs; [|exact Hrm].
    intro Hin. apply Habs. apply in_or_app. auto. }
  rewrite Hget, Hself in Hdata.
  rewrite Hdata, IH; auto.
  intro Hin. apply Habs. apply in_or_app. auto.
Qed.
Lemma waiter_list_head__head_specs {A : Type}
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
  - destruct (nodup_app_parts__head_specs _ _ Hnd) as [Hleft [Hright Hdis]].
    destruct (Hrel x y Hxy) as [Hdata Hrm].
    destruct Hin as [<-|Hin].
    + assert (Hget : get y = rest).
      { eapply remove_found_deterministic; [exact Hleft|exact Hrm|].
        rewrite Hhead. exact (remove_found_at_split t nil rest). }
      assert (Habs : ~ In t (List.concat (map get xs))).
      { apply Hdis. rewrite Hhead. now left. }
      pose proof (waiter_list_absent__head_specs get upd R t xs ys Hself Hrel Hpair Habs) as ->.
      exists nil, xs. simpl. split; [reflexivity|]. rewrite Hget in Hdata. now rewrite Hdata.
    + assert (Hrightin : In t (List.concat (map get xs))).
      { apply in_concat. exists (get chosen). split.
        - apply in_map. exact Hin.
        - rewrite Hhead. now left. }
      assert (Hget : get y = get x).
      { eapply absent_remove__head_specs; [|exact Hrm].
        intro Hxin. exact (Hdis t Hxin Hrightin). }
      rewrite Hget, Hself in Hdata.
      destruct (IH Hright Hin Hhead) as [pre [post [Hxs Hys]]].
      exists (x :: pre), post. simpl. now rewrite Hxs, Hys, Hdata.
Qed.
Lemma waiter_class_nodup__head_specs sg st :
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
  destruct (nodup_app_parts__head_specs _ _ N) as [_ [N1 D1]].
  destruct (nodup_app_parts__head_specs _ _ N1) as [_ [N2 _]].
  destruct (nodup_app_parts__head_specs _ _ N2) as [_ [N3 _]].
  destruct (nodup_app_parts__head_specs _ _ N3) as [NS [N4 DS]].
  destruct (nodup_app_parts__head_specs _ _ N4) as [NM [NE DM]].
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
Lemma mutex_remove_step_view__head_specs t xs ys :
  mutex_remove_waiter_step t xs ys ->
  (~ In t (mutex_waiters xs) -> ys = xs) /\
  (forall chosen rest, NoDup (mutex_waiters xs) ->
    In chosen xs -> chosen.(mutex_pending_addrs) = t :: rest ->
    exists pre post, xs = (pre ++ chosen :: post)%list /\
      ys = (pre ++ (fun obj pending => {| mutex_addr := obj.(mutex_addr); mutex_id := obj.(mutex_id); mutex_value := obj.(mutex_value); mutex_recursive_count := obj.(mutex_recursive_count); mutex_original_priority := obj.(mutex_original_priority); mutex_holder := obj.(mutex_holder); mutex_pending_addrs := pending |}) chosen rest :: post)%list).
Proof.
  intro H.
  assert (Hself : forall x : MutexAbs, (fun obj pending => {| mutex_addr := obj.(mutex_addr); mutex_id := obj.(mutex_id); mutex_value := obj.(mutex_value); mutex_recursive_count := obj.(mutex_recursive_count); mutex_original_priority := obj.(mutex_original_priority); mutex_holder := obj.(mutex_holder); mutex_pending_addrs := pending |}) x x.(mutex_pending_addrs) = x).
  { now destruct x. }
  assert (Hrel : forall x y, (fun old new => new.(mutex_addr) = old.(mutex_addr) /\ new.(mutex_id) = old.(mutex_id) /\ new.(mutex_value) = old.(mutex_value) /\ new.(mutex_recursive_count) = old.(mutex_recursive_count) /\ new.(mutex_original_priority) = old.(mutex_original_priority) /\ new.(mutex_holder) = old.(mutex_holder) /\ remove_found_prop t old.(mutex_pending_addrs) new.(mutex_pending_addrs)) x y ->
    y = (fun obj pending => {| mutex_addr := obj.(mutex_addr); mutex_id := obj.(mutex_id); mutex_value := obj.(mutex_value); mutex_recursive_count := obj.(mutex_recursive_count); mutex_original_priority := obj.(mutex_original_priority); mutex_holder := obj.(mutex_holder); mutex_pending_addrs := pending |}) x y.(mutex_pending_addrs) /\
    remove_found_prop t x.(mutex_pending_addrs) y.(mutex_pending_addrs)).
  { destruct x, y; cbn; intros (Haddr & Hid & Hvalue & Hrecursive_count & Horiginal_priority & Hholder & Hrm).
    subst. split; [reflexivity|exact Hrm]. }
  split.
  - exact (waiter_list_absent__head_specs mutex_pending_addrs (fun obj pending => {| mutex_addr := obj.(mutex_addr); mutex_id := obj.(mutex_id); mutex_value := obj.(mutex_value); mutex_recursive_count := obj.(mutex_recursive_count); mutex_original_priority := obj.(mutex_original_priority); mutex_holder := obj.(mutex_holder); mutex_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__head_specs mutex_pending_addrs (fun obj pending => {| mutex_addr := obj.(mutex_addr); mutex_id := obj.(mutex_id); mutex_value := obj.(mutex_value); mutex_recursive_count := obj.(mutex_recursive_count); mutex_original_priority := obj.(mutex_original_priority); mutex_holder := obj.(mutex_holder); mutex_pending_addrs := pending |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma semaphore_remove_step_view__head_specs t xs ys :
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
  - exact (waiter_list_absent__head_specs semaphore_pending_addrs (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__head_specs semaphore_pending_addrs (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma event_remove_step_view__head_specs t xs ys :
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
  - exact (waiter_list_absent__head_specs event_pending_addrs (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__head_specs event_pending_addrs (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma map_update_absent__head_specs {A : Type} (key : A -> addr)
    (upd : A -> A) p xs :
  ~ In p (map key xs) ->
  map (fun x => if Z.eq_dec (key x) p then upd x else x) xs = xs.
Proof.
  induction xs as [|x xs IH]; simpl; intro N; [reflexivity|].
  destruct (Z.eq_dec (key x) p) as [B|B].
  - exfalso. apply N. now left.
  - f_equal. apply IH. auto.
Qed.
Lemma map_update_split__head_specs {A : Type} (key : A -> addr)
    (upd : A -> A) p pre (chosen : A) post :
  key chosen = p -> ~ In p (map key pre) -> ~ In p (map key post) ->
  map (fun x => if Z.eq_dec (key x) p then upd x else x) (pre ++ chosen :: post)%list =
    (pre ++ upd chosen :: post)%list.
Proof.
  intros E Npre Npost. rewrite map_app.
  rewrite (map_update_absent__head_specs key upd p pre Npre). cbn.
  destruct (Z.eq_dec (key chosen) p); [|congruence].
  now rewrite (map_update_absent__head_specs key upd p post Npost).
Qed.
Lemma wakeup_pending_frame__head_specs task desc marked after :
  ktask_wakeup_step task desc marked after ->
  after.(os_tasks).(sched_owned_tasks) = marked.(os_tasks).(sched_owned_tasks) ->
  after.(os_events) = marked.(os_events) ->
  after.(os_mutexes) = marked.(os_mutexes) ->
  ktask_wakeup_pending_frame task desc marked after.
Proof.
  intros W Howned Hevent Hmutex. destruct W. constructor; assumption.
Qed.

Lemma pending_head_conflict__head_specs : forall wait head left right,
  DLL.store_dll wait head (map sched_link_node left) **
  DLL.store_dll wait head (map sched_link_node right) |-- “ False ”.
Proof.
  intros. unfold DLL.store_dll. Intros h1 pt1 h2 pt2.
  prop_apply_p (dup_store_ptr (&(head # "SysDoubleLinklistNode" ->ₛ "node_prev")) pt1 pt2).
  Intros_p Hfalse. contradiction.
Qed.

Lemma sem_payload_conflict__head_specs : forall wait l1 l2 s1 s2,
  semaphore_pending_head (semaphore_addr s1) =
  semaphore_pending_head (semaphore_addr s2) ->
  store_semaphore wait l1 s1 ** store_semaphore wait l2 s2 |-- “ False ”.
Proof.
  intros wait l1 l2 s1 s2 H.
  sep_apply_l_atomic (payload_pending_semaphore__head_specs wait l1 s1).
  sep_apply_l_atomic (payload_pending_semaphore__head_specs wait l2 s2).
  rewrite <- H. prop_apply_p (pending_head_conflict__head_specs wait
    (semaphore_pending_head (semaphore_addr s1)) (semaphore_pending_addrs s1)
    (semaphore_pending_addrs s2)).
  Intros_p Hfalse. contradiction.
Qed.

Lemma sem_seg_head_conflict__head_specs : forall wait ss x px y py link s,
  In (semaphore_pending_head (semaphore_addr s))
    (map (fun obj => semaphore_pending_head (semaphore_addr obj)) ss) ->
  store_semaphore wait link s **
  DLL.dllseg (store_semaphore wait) x px y py (map semaphore_link_node ss)
  |-- “ False ”.
Proof.
  intros wait ss x px y py link s Hin.
  apply in_map_iff in Hin. destruct Hin as [other [Hhead Hin]].
  sep_apply_l_atomic (dllseg_payload__head_specs (store_semaphore wait)
    (map semaphore_link_node ss) (semaphore_link_node other) x px y py
    (in_map semaphore_link_node _ _ Hin)).
  prop_apply_p (sem_payload_conflict__head_specs wait link
    (getPtr (semaphore_link_node other)) s other (eq_sym Hhead)).
  Intros_p Hfalse. contradiction.
Qed.

Lemma sem_seg_heads_nodup__head_specs : forall wait ss x px y py,
  DLL.dllseg (store_semaphore wait) x px y py (map semaphore_link_node ss) |--
  “ NoDup (map (fun obj => semaphore_pending_head (semaphore_addr obj)) ss) ”.
Proof.
  intros wait ss. induction ss as [|a ss IH]; intros x px y py.
  - cbn [map DLL.dllseg]. Intros. dump_pre_spatial. constructor.
  - cbn [map DLL.dllseg]. Intros z. subst x.
    fold (DLL.dllseg (store_semaphore wait) z
      (getPtr (semaphore_link_node a)) y py (map semaphore_link_node ss)).
    change (getData (semaphore_link_node a)) with a.
    prop_apply_p (IH z (getPtr (semaphore_link_node a)) y py).
    Intros_p Hnd.
    destruct (in_dec Z.eq_dec (semaphore_pending_head (semaphore_addr a))
      (map (fun obj => semaphore_pending_head (semaphore_addr obj)) ss)) as [Hin|Hnot].
    + prop_apply_p (sem_seg_head_conflict__head_specs wait ss z
        (getPtr (semaphore_link_node a)) y py (getPtr (semaphore_link_node a)) a Hin).
      Intros_p Hfalse. contradiction.
    + dump_pre_spatial. constructor; assumption.
Qed.

Lemma sem_heads_nodup__head_specs : forall sg st,
  os_inv sg st |-- “ NoDup (map
    (fun obj => semaphore_pending_head (semaphore_addr obj)) st.(os_semaphores)) ”.
Proof.
  intros sg st. unfold os_inv, semaphore_inv. Intros.
  unfold DLL.store_dll at 1. Intros h pt.
  prop_apply_p (sem_seg_heads_nodup__head_specs
    (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
    st.(os_semaphores) h sg.(os_semaphore_stable).(semaphore_list_head)
    sg.(os_semaphore_stable).(semaphore_list_head) pt).
  Intros_p Hnd. dump_pre_spatial. exact Hnd.
Qed.

Lemma pending_head_same_conflict__head_specs : forall wait head1 head2 left right,
  head1 = head2 ->
  DLL.store_dll wait head1 (map sched_link_node left) **
  DLL.store_dll wait head2 (map sched_link_node right) |-- “ False ”.
Proof. intros wait h1 h2 left right <-. apply pending_head_conflict__head_specs. Qed.

Lemma sem_mutex_head_distinct__head_specs : forall sg st s m,
  In s st.(os_semaphores) -> In m st.(os_mutexes) ->
  semaphore_pending_head s.(semaphore_addr) =
    &(((mutex_addr m)) # "Mutex" ->ₛ "pend_list") ->
  os_inv sg st |-- “ False ”.
Proof.
  intros sg st s m HS HM Haddr.
  set (wait := pure_suspend_sched_link st.(os_tasks).(task_desc_map)).
  unfold os_inv, semaphore_inv, mutex_inv. fold wait. Intros.
  sep_apply_l_atomic (dll_payload__head_specs (store_semaphore wait)
    (map semaphore_link_node st.(os_semaphores)) (semaphore_link_node s)
    sg.(os_semaphore_stable).(semaphore_list_head) (in_map semaphore_link_node _ _ HS)).
  sep_apply_l_atomic (dll_payload__head_specs (store_mutex wait)
    (map mutex_link_node st.(os_mutexes)) (mutex_link_node m)
    sg.(os_mutex_stable).(mutex_list_head) (in_map mutex_link_node _ _ HM)).
  change (getData (semaphore_link_node s)) with s.
  sepcon_right_assoc.
  rewrite (payload_pending_semaphore__head_specs wait
    (getPtr (semaphore_link_node s)) s) at 1.
  change (getData (mutex_link_node m)) with m.
  sepcon_right_assoc.
  rewrite (payload_pending_mutex__head_specs wait
    (getPtr (mutex_link_node m)) m) at 1.
  prop_apply_p (pending_head_same_conflict__head_specs wait (semaphore_pending_head s.(semaphore_addr))
    (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list"))
    s.(semaphore_pending_addrs) m.(mutex_pending_addrs) Haddr).
  Intros_p Hfalse. contradiction.
Qed.

Lemma sem_event_head_distinct__head_specs : forall sg st s e,
  In s st.(os_semaphores) -> In e st.(os_events) ->
  semaphore_pending_head s.(semaphore_addr) =
    &(((event_addr e)) # "Event" ->ₛ "pend_list") ->
  os_inv sg st |-- “ False ”.
Proof.
  intros sg st s e HS HE Haddr.
  set (wait := pure_suspend_sched_link st.(os_tasks).(task_desc_map)).
  unfold os_inv, semaphore_inv, event_inv. fold wait. Intros.
  sep_apply_l_atomic (dll_payload__head_specs (store_semaphore wait)
    (map semaphore_link_node st.(os_semaphores)) (semaphore_link_node s)
    sg.(os_semaphore_stable).(semaphore_list_head) (in_map semaphore_link_node _ _ HS)).
  sep_apply_l_atomic (dll_payload__head_specs (store_event wait)
    (map event_link_node st.(os_events)) (event_link_node e)
    sg.(os_event_stable).(event_list_head) (in_map event_link_node _ _ HE)).
  change (getData (semaphore_link_node s)) with s.
  sepcon_right_assoc.
  rewrite (payload_pending_semaphore__head_specs wait
    (getPtr (semaphore_link_node s)) s) at 1.
  change (getData (event_link_node e)) with e.
  sepcon_right_assoc.
  rewrite (payload_pending_event__head_specs wait
    (getPtr (event_link_node e)) e) at 1.
  prop_apply_p (pending_head_same_conflict__head_specs wait (semaphore_pending_head s.(semaphore_addr))
    (&(((event_addr e)) # "Event" ->ₛ "pend_list"))
    s.(semaphore_pending_addrs) e.(event_pending_addrs) Haddr).
  Intros_p Hfalse. contradiction.
Qed.

Lemma sem_head_owner__head_specs : forall sg st s,
  In s st.(os_semaphores) ->
  os_inv sg st |--
    “ forall waiting, linklist_pending_nodes
         (semaphore_pending_head s.(semaphore_addr)) st waiting ->
         waiting = s.(semaphore_pending_addrs) ”.
Proof.
  intros sg st s HS.
  unfold derivable1. intros h Hh.
  change (forall waiting, linklist_pending_nodes
    (semaphore_pending_head (semaphore_addr s)) st waiting ->
    waiting = semaphore_pending_addrs s).
  intros waiting H.
  destruct H as [[s' [HS' [HA Hw]]]|[[m [HM [HA Hw]]]|[e [HE [HA Hw]]]]].
  - pose proof (sem_heads_nodup__head_specs sg st h Hh) as Hnd.
    change (NoDup (map (fun obj => semaphore_pending_head (semaphore_addr obj))
      (os_semaphores st))) in Hnd.
    assert (s' = s).
    { eapply (nodup_map_injective__head_specs _ _
        (fun obj => semaphore_pending_head (semaphore_addr obj))); eauto. }
    now subst s'.
  - exfalso. exact (sem_mutex_head_distinct__head_specs sg st s m HS HM HA h Hh).
  - exfalso. exact (sem_event_head_distinct__head_specs sg st s e HS HE HA h Hh).
Qed.

Lemma os_world_extract__head_specs : forall sg st, os_inv sg st |-- “ os_world_wf sg st ”.
Proof. intros. unfold os_inv. Intros_p H. dump_pre_spatial. exact H. Qed.

Lemma same_pending_values__head_specs left right :
  map sched_link_node left = map sched_link_node right -> left = right.
Proof.
  intro H. apply (f_equal (map (@getData addr))) in H. rewrite !map_map in H.
  change (map (fun x : addr => x) left = map (fun x : addr => x) right) in H.
  now rewrite !map_id in H.
Qed.

Lemma generic_semaphore_effect__head_specs sg before after s :
  In s before.(os_semaphores) ->
  NoDup (map (fun o => semaphore_pending_head (semaphore_addr o)) before.(os_semaphores)) ->
  os_world_wf sg before ->
  (forall waiting, linklist_pending_nodes (semaphore_pending_head (semaphore_addr s)) before waiting ->
     waiting = semaphore_pending_addrs s) ->
  linklist_resume_head_effect (semaphore_pending_head (semaphore_addr s)) before after ->
  semaphore_resume_head_effect (semaphore_addr s) before after.
Proof.
  intros Hin Hkeys Hwf Howner [task [rest [desc [Hhead [Hlookup [Hstat [Hstep Hafter]]]]]]].
  pose proof (Howner _ Hhead) as Hpending. symmetry in Hpending.
  destruct (waiter_class_nodup__head_specs sg before Hwf) as [NS [NM [NE [DS [DM DE]]]]].
  assert (Hmem : In task (semaphore_waiters (os_semaphores before))).
  { unfold semaphore_waiters. apply in_concat. exists (semaphore_pending_addrs s).
    split; [apply in_map; exact Hin|rewrite Hpending; now left]. }
  destruct (DS _ Hmem) as [Nown [Nmut Nevt]].
  destruct (mutex_remove_step_view__head_specs _ _ _ (@wakeup_mutexes _ _ _ _ Hstep)) as [Mabs Mhead].
  destruct (event_remove_step_view__head_specs _ _ _ (@wakeup_events _ _ _ _ Hstep)) as [Eabs Ehead].
  destruct (semaphore_remove_step_view__head_specs _ _ _ (@wakeup_semaphores _ _ _ _ Hstep)) as [Sabs Shead].
  destruct (Shead s rest NS Hin Hpending) as [pre [post [Ebefore Eafter]]].
  assert (Nkeys : ~ In (semaphore_addr s) (map semaphore_addr pre ++ map semaphore_addr post)%list).
  { assert (N : NoDup (map semaphore_addr before.(os_semaphores))).
    { apply (@NoDup_map_inv _ _ semaphore_pending_head). now rewrite map_map. }
    rewrite Ebefore, map_app in N. cbn in N.
    exact (NoDup_remove_2 _ _ _ N). }
  assert (Hset : after.(os_semaphores) = semaphore_set_pending (semaphore_addr s) rest before.(os_semaphores)).
  { unfold semaphore_set_pending. rewrite Eafter, Ebefore. symmetry.
    apply (map_update_split__head_specs semaphore_addr
      (fun obj => {| semaphore_addr := obj.(semaphore_addr);
        semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value);
        semaphore_pending_addrs := rest |}) (semaphore_addr s) pre s post);
      [reflexivity| |]; intro Hbad; apply Nkeys; apply in_or_app; auto. }
  exists s, task, rest, desc. split; [exact Hin|]. split; [reflexivity|].
  split; [exact Hpending|]. split; [exact Hlookup|].
  split.
  - eapply wakeup_pending_frame__head_specs; [exact Hstep| |exact (Eabs Nevt)|exact (Mabs Nmut)].
    eapply absent_remove__head_specs; [exact Nown|exact (@wakeup_owned _ _ _ _ Hstep)].
  - exists s, rest. repeat split; assumption.
Qed.
