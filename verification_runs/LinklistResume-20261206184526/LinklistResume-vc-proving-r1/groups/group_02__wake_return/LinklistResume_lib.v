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

Lemma nodup_app_parts__wake_return {A : Type} (xs ys : list A) :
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
Lemma absent_remove__wake_return (t : addr) xs ys :
  ~ In t xs -> remove_found_prop t xs ys -> ys = xs.
Proof.
  intros Hnot [[_ <-]|[p [s [-> _]]]]; auto.
  exfalso. apply Hnot. apply in_or_app. right. now left.
Qed.
Lemma waiter_list_absent__wake_return {A : Type}
    (get : A -> list addr) (upd : A -> list addr -> A) (R : A -> A -> Prop)
    (t : addr) (xs ys : list A)
    (Hself : forall x, upd x (get x) = x)
    (Hrel : forall x y, R x y -> y = upd x (get y) /\ remove_found_prop t (get x) (get y)) :
  Forall2 R xs ys -> ~ In t (List.concat (map get xs)) -> ys = xs.
Proof.
  induction 1 as [|x y xs ys Hxy Hpair IH]; simpl; intro Habs; auto.
  destruct (Hrel x y Hxy) as [Hdata Hrm].
  assert (Hget : get y = get x).
  { eapply absent_remove__wake_return; [|exact Hrm].
    intro Hin. apply Habs. apply in_or_app. auto. }
  rewrite Hget, Hself in Hdata.
  rewrite Hdata, IH; auto.
  intro Hin. apply Habs. apply in_or_app. auto.
Qed.
Lemma waiter_list_head__wake_return {A : Type}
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
  - destruct (nodup_app_parts__wake_return _ _ Hnd) as [Hleft [Hright Hdis]].
    destruct (Hrel x y Hxy) as [Hdata Hrm].
    destruct Hin as [<-|Hin].
    + assert (Hget : get y = rest).
      { eapply remove_found_deterministic; [exact Hleft|exact Hrm|].
        rewrite Hhead. exact (remove_found_at_split t nil rest). }
      assert (Habs : ~ In t (List.concat (map get xs))).
      { apply Hdis. rewrite Hhead. now left. }
      pose proof (waiter_list_absent__wake_return get upd R t xs ys Hself Hrel Hpair Habs) as ->.
      exists nil, xs. simpl. split; [reflexivity|]. rewrite Hget in Hdata. now rewrite Hdata.
    + assert (Hrightin : In t (List.concat (map get xs))).
      { apply in_concat. exists (get chosen). split.
        - apply in_map. exact Hin.
        - rewrite Hhead. now left. }
      assert (Hget : get y = get x).
      { eapply absent_remove__wake_return; [|exact Hrm].
        intro Hxin. exact (Hdis t Hxin Hrightin). }
      rewrite Hget, Hself in Hdata.
      destruct (IH Hright Hin Hhead) as [pre [post [Hxs Hys]]].
      exists (x :: pre), post. simpl. now rewrite Hxs, Hys, Hdata.
Qed.
Lemma waiter_class_nodup__wake_return sg st :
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
  destruct (nodup_app_parts__wake_return _ _ N) as [_ [N1 D1]].
  destruct (nodup_app_parts__wake_return _ _ N1) as [_ [N2 _]].
  destruct (nodup_app_parts__wake_return _ _ N2) as [_ [N3 _]].
  destruct (nodup_app_parts__wake_return _ _ N3) as [NS [N4 DS]].
  destruct (nodup_app_parts__wake_return _ _ N4) as [NM [NE DM]].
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
Lemma mutex_remove_step_view__wake_return t xs ys :
  mutex_remove_waiter_step t xs ys ->
  (~ In t (mutex_waiters xs) -> ys = xs) /\
  (forall chosen rest, NoDup (mutex_waiters xs) ->
    In chosen xs -> chosen.(mutex_pending_addrs) = t :: rest ->
    exists pre post, xs = (pre ++ chosen :: post)%list /\
      ys = (pre ++ (fun (x : MutexAbs) (w : list addr) => {| mutex_addr := x.(mutex_addr); mutex_id := x.(mutex_id); mutex_value := x.(mutex_value); mutex_recursive_count := x.(mutex_recursive_count); mutex_original_priority := x.(mutex_original_priority); mutex_holder := x.(mutex_holder); mutex_pending_addrs := w |}) chosen rest :: post)%list).
Proof.
  intro H.
  assert (Hself : forall x : MutexAbs, (fun (x : MutexAbs) (w : list addr) => {| mutex_addr := x.(mutex_addr); mutex_id := x.(mutex_id); mutex_value := x.(mutex_value); mutex_recursive_count := x.(mutex_recursive_count); mutex_original_priority := x.(mutex_original_priority); mutex_holder := x.(mutex_holder); mutex_pending_addrs := w |}) x x.(mutex_pending_addrs) = x).
  { now destruct x. }
  assert (Hrel : forall x y, (fun old new => new.(mutex_addr) = old.(mutex_addr) /\ new.(mutex_id) = old.(mutex_id) /\ new.(mutex_value) = old.(mutex_value) /\ new.(mutex_recursive_count) = old.(mutex_recursive_count) /\ new.(mutex_original_priority) = old.(mutex_original_priority) /\ new.(mutex_holder) = old.(mutex_holder) /\ remove_found_prop t old.(mutex_pending_addrs) new.(mutex_pending_addrs)) x y ->
    y = (fun (x : MutexAbs) (w : list addr) => {| mutex_addr := x.(mutex_addr); mutex_id := x.(mutex_id); mutex_value := x.(mutex_value); mutex_recursive_count := x.(mutex_recursive_count); mutex_original_priority := x.(mutex_original_priority); mutex_holder := x.(mutex_holder); mutex_pending_addrs := w |}) x y.(mutex_pending_addrs) /\
    remove_found_prop t x.(mutex_pending_addrs) y.(mutex_pending_addrs)).
  { destruct x, y; cbn; intros (Haddr & Hid & Hvalue & Hrecursive_count & Horiginal_priority & Hholder & Hrm).
    subst. split; [reflexivity|exact Hrm]. }
  split.
  - exact (waiter_list_absent__wake_return mutex_pending_addrs (fun (x : MutexAbs) (w : list addr) => {| mutex_addr := x.(mutex_addr); mutex_id := x.(mutex_id); mutex_value := x.(mutex_value); mutex_recursive_count := x.(mutex_recursive_count); mutex_original_priority := x.(mutex_original_priority); mutex_holder := x.(mutex_holder); mutex_pending_addrs := w |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__wake_return mutex_pending_addrs (fun (x : MutexAbs) (w : list addr) => {| mutex_addr := x.(mutex_addr); mutex_id := x.(mutex_id); mutex_value := x.(mutex_value); mutex_recursive_count := x.(mutex_recursive_count); mutex_original_priority := x.(mutex_original_priority); mutex_holder := x.(mutex_holder); mutex_pending_addrs := w |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma semaphore_remove_step_view__wake_return t xs ys :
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
  - exact (waiter_list_absent__wake_return semaphore_pending_addrs (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__wake_return semaphore_pending_addrs (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma event_remove_step_view__wake_return t xs ys :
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
  - exact (waiter_list_absent__wake_return event_pending_addrs (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
  - intros chosen rest. exact (waiter_list_head__wake_return event_pending_addrs (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |})
      _ t rest chosen xs ys Hself Hrel H).
Qed.
Lemma map_update_absent__wake_return {A : Type} (key : A -> addr)
    (upd : A -> A) p xs :
  ~ In p (map key xs) ->
  map (fun x => if Z.eq_dec (key x) p then upd x else x) xs = xs.
Proof.
  induction xs as [|x xs IH]; simpl; intro N; [reflexivity|].
  destruct (Z.eq_dec (key x) p) as [B|B].
  - exfalso. apply N. now left.
  - f_equal. apply IH. auto.
Qed.
Lemma map_update_split__wake_return {A : Type} (key : A -> addr)
    (upd : A -> A) p pre (chosen : A) post :
  key chosen = p -> ~ In p (map key pre) -> ~ In p (map key post) ->
  map (fun x => if Z.eq_dec (key x) p then upd x else x) (pre ++ chosen :: post)%list =
    (pre ++ upd chosen :: post)%list.
Proof.
  intros E Npre Npost. rewrite map_app.
  rewrite (map_update_absent__wake_return key upd p pre Npre). cbn.
  destruct (Z.eq_dec (key chosen) p); [|congruence].
  now rewrite (map_update_absent__wake_return key upd p post Npost).
Qed.
Lemma wakeup_pending_frame__wake_return task desc marked after :
  ktask_wakeup_step task desc marked after ->
  after.(os_tasks).(sched_owned_tasks) = marked.(os_tasks).(sched_owned_tasks) ->
  after.(os_events) = marked.(os_events) ->
  after.(os_mutexes) = marked.(os_mutexes) ->
  ktask_wakeup_pending_frame task desc marked after.
Proof.
  intros W Howned Hevent Hmutex. destruct W. constructor; assumption.
Qed.
Lemma dllseg_conflict__wake_return : forall A (storeA : addr -> A -> Assertion)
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
Lemma dllseg_nodup__wake_return : forall A (storeA : addr -> A -> Assertion)
 l x px y py,
 DLL.dllseg storeA x px y py l |-- “ NoDup (map (@getPtr A) l) ”.
Proof.
 intros A storeA l. induction l as [|n tail IH]; intros x px y py.
 - cbn [DLL.dllseg]. Intros. dump_pre_spatial. constructor.
 - cbn [DLL.dllseg]. Intros z. fold (@DLL.dllseg A storeA). subst x.
   prop_apply_p (IH z (getPtr n) y py).
   Intros_p Hnd.
   destruct (in_dec Z.eq_dec (getPtr n) (map (@getPtr A) tail)) as [Hin|Hnot].
   + prop_apply_p (dllseg_conflict__wake_return A storeA tail
       z (getPtr n) y py (getPtr n) px Hin).
     Intros_p Hfalse. contradiction.
   + dump_pre_spatial. constructor; assumption.
Qed.
Lemma dll_nodup__wake_return : forall A (storeA : addr -> A -> Assertion) head l,
 DLL.store_dll storeA head l |-- “ NoDup (map (@getPtr A) l) ”.
Proof.
 intros. unfold DLL.store_dll. Intros h pt.
 prop_apply_p (dllseg_nodup__wake_return A storeA l h head head pt).
 Intros_p Hnd. dump_pre_spatial. exact Hnd.
Qed.
Lemma semaphore_addresses__wake_return : forall sg st,
 os_inv sg st |-- “ NoDup (map semaphore_addr (os_semaphores st)) ”.
Proof.
 intros sg st. unfold os_inv, semaphore_inv. Intros.
 prop_apply_p (dll_nodup__wake_return SemaphoreAbs
   (store_semaphore (pure_suspend_sched_link (task_desc_map (os_tasks st))))
   (semaphore_list_head (os_semaphore_stable sg))
   (map semaphore_link_node (os_semaphores st))).
 Intros_p Hlinks. dump_pre_spatial. rewrite map_map in Hlinks.
 change (NoDup (map (fun o => let base := semaphore_addr o in &(base # "Semaphore" ->ₛ "link")) (os_semaphores st))) in Hlinks.
 assert (HE : map (fun o => let base := semaphore_addr o in &(base # "Semaphore" ->ₛ "link")) (os_semaphores st) =
   map (fun o : addr => &(o # "Semaphore" ->ₛ "link")) (map semaphore_addr (os_semaphores st))) by now rewrite map_map.
 rewrite HE in Hlinks. now apply NoDup_map_inv in Hlinks.
Qed.

Lemma selected_tail__wake_return sg head before after task rest desc :
  os_world_wf sg before ->
  linklist_pending_nodes head before (task :: rest) ->
  ktask_wakeup_step task desc before after ->
  linklist_pending_nodes head after rest.
Proof.
  intros W H S.
  destruct (waiter_class_nodup__wake_return sg before W)
    as [NS [NM [NE _]]].
  destruct (semaphore_remove_step_view__wake_return _ _ _ (@wakeup_semaphores _ _ _ _ S)) as [_ SS].
  destruct (mutex_remove_step_view__wake_return _ _ _ (@wakeup_mutexes _ _ _ _ S)) as [_ SM].
  destruct (event_remove_step_view__wake_return _ _ _ (@wakeup_events _ _ _ _ S)) as [_ SE].
  destruct H as [[s [I [E V]]] | [[m [I [E V]]] | [e [I [E V]]]]].
  - destruct (SS s rest NS I (eq_sym V)) as [pre [post [_ A]]].
    left. eexists. split.
    + rewrite A. apply in_or_app. right. left. reflexivity.
    + cbn. auto.
  - destruct (SM m rest NM I (eq_sym V)) as [pre [post [_ A]]].
    right. left. exists ((fun (x : MutexAbs) (w : list addr) => {| mutex_addr := x.(mutex_addr); mutex_id := x.(mutex_id); mutex_value := x.(mutex_value); mutex_recursive_count := x.(mutex_recursive_count); mutex_original_priority := x.(mutex_original_priority); mutex_holder := x.(mutex_holder); mutex_pending_addrs := w |}) m rest). split.
    + rewrite A. apply in_or_app. right. now left.
    + cbn. auto.
  - destruct (SE e rest NE I (eq_sym V)) as [pre [post [_ A]]].
    right. right. eexists. split.
    + rewrite A. apply in_or_app. right. left. reflexivity.
    + cbn. auto.
Qed.

Lemma generic_effect__wake_return sg head before after task rest desc :
  os_world_wf sg before ->
  linklist_pending_nodes head before (task :: rest) ->
  before.(os_tasks).(task_desc_map) task = Some desc ->
  desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
  ktask_wakeup_step task desc before after ->
  linklist_resume_head_effect head before after.
Proof.
 intros W H L ST S. exists task, rest, desc.
 split; [exact H|]. split; [exact L|]. split; [exact ST|]. split; [exact S|].
 eapply selected_tail__wake_return; eauto.
Qed.

Lemma sched_link_map_inj__wake_return (a b : list addr) :
  map sched_link_node a = map sched_link_node b -> a = b.
Proof.
 revert b. induction a as [|a ar IH]; destruct b as [|b br]; cbn; intro H;
   try discriminate; auto.
 injection H; intros. f_equal; [congruence|apply IH; assumption].
Qed.

Lemma step_semaphore_head__wake_return sg sem before after task rest desc :
  os_world_wf sg before ->
  NoDup (map semaphore_addr after.(os_semaphores)) ->
  semaphore_pending_nodes sem before (map sched_link_node (task :: rest)) ->
  ktask_wakeup_step task desc before after ->
  wakeup_semaphore_head sem task desc before after.
Proof.
  intros W Nafter [s [Hin [HA Hmap]]] Hstep.
  pose proof (sched_link_map_inj__wake_return _ _ Hmap) as Hhead.
  destruct (waiter_class_nodup__wake_return sg before W)
    as [NS [NM [NE [DS _]]]].
  destruct (semaphore_remove_step_view__wake_return _ _ _ (@wakeup_semaphores _ _ _ _ Hstep))
    as [_ Shead].
  destruct (mutex_remove_step_view__wake_return _ _ _ (@wakeup_mutexes _ _ _ _ Hstep))
    as [Mabs _].
  destruct (event_remove_step_view__wake_return _ _ _ (@wakeup_events _ _ _ _ Hstep))
    as [Eabs _].
  assert (Hwait : In task (semaphore_waiters before.(os_semaphores))).
  { unfold semaphore_waiters. apply in_concat.
    exists s.(semaphore_pending_addrs). split; [now apply in_map|].
    rewrite Hhead. now left. }
  destruct (DS task Hwait) as [Nown [Nmut Nevt]].
  destruct (Shead s rest NS Hin Hhead) as [pre [post [Hbefore Hafter]]].
  assert (Nkeys : ~ In sem (map semaphore_addr pre ++ map semaphore_addr post)%list).
  { rewrite Hafter, map_app in Nafter. cbn in Nafter.
    rewrite HA in Nafter. exact (NoDup_remove_2 _ _ _ Nafter). }
  split.
  - eapply wakeup_pending_frame__wake_return; [exact Hstep| |exact (Eabs Nevt)|exact (Mabs Nmut)].
    eapply absent_remove__wake_return; [exact Nown|exact (@wakeup_owned _ _ _ _ Hstep)].
  - exists s, rest. repeat split; try assumption.
    unfold semaphore_set_pending. rewrite Hafter, Hbefore. symmetry.
    apply (map_update_split__wake_return semaphore_addr
      (fun obj => {| semaphore_addr := obj.(semaphore_addr);
         semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value);
         semaphore_pending_addrs := rest |}) sem pre s post); [exact HA| |];
    intro Hbad; apply Nkeys; apply in_or_app; auto.
Qed.
