From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.

From SimpleC.Verification Require Import VCPrelude.
From SimpleC.SL Require Import Mem SeparationLogic IntLib CNotation.
Require Import Logic.LogicGenerator.demo932.Interface.
Require Import CRTOS_Verify.lib.mutex.KMutexReleaseAllByHolder.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Import DLL KTaskCNotation.
Local Open Scope sac.


From Coq Require Import Logic.Classical_Prop Logic.Classical_Pred_Type Logic.FunctionalExtensionality.
From Coq Require Import Logic.FunctionalExtensionality.
From Coq Require Import micromega.Lia Strings.String.
Lemma release_empty_snoc__prefix_commit (task : addr) (before released : VarGlobalState)
    (prefix : list MutexAbs) (original : MutexAbs) :
    task <> 0 ->
    mutex_holder original = task ->
    mutex_pending_addrs original = [] ->
    mutex_release_all_by_holder_effect task (replace_mutexes prefix before) released ->
    mutex_release_all_by_holder_effect task (replace_mutexes (prefix ++ [original]) before)
      (replace_mutexes (released.(os_mutexes) ++
        [mutex_runtime_fields original (unsigned_last_nbits (mutex_value original + 1) 16) 0 0 255]) released).
Proof.
  intros Hnn Howner Hnil [ready [Hready Hrelease]].
  unfold mutex_release_all_by_holder_effect.
  cbn [replace_mutexes os_mutexes os_tasks os_delays os_assign] in *.
  unfold mutex_release_waiters in *.
  destruct (Z.eq_dec task NULL_PTR) as [Hnull|Hnon]; [change (task = 0) in Hnull; contradiction|].
  rewrite flat_map_app.
  assert (Hflat : flat_map (fun m => if Z.eq_dec (mutex_holder m) task then
            match mutex_pending_addrs m with [] => [] | t :: _ => [t] end else []) [original] = []).
  { cbn [flat_map]. rewrite Howner, Hnil. destruct (Z.eq_dec task task); reflexivity. }
  rewrite Hflat, app_nil_r.
  exists ready. split; [exact Hready|].
  rewrite map_app, Hrelease. cbn [replace_mutexes].
  replace (map (mutex_release_object task (task_desc_map (os_tasks before))) [original])
    with [mutex_runtime_fields original (unsigned_last_nbits (mutex_value original + 1) 16) 0 0 255].
  - destruct before; reflexivity.
  - cbn [map]. unfold mutex_release_object, mutex_runtime_fields.
    rewrite Howner, Hnil. destruct (Z.eq_dec task NULL_PTR), (Z.eq_dec task task); try contradiction.
    destruct original; cbn in *; subst; reflexivity.
Qed.
Lemma nodup_app_parts__prefix_commit {A : Type} (xs ys : list A) :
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
Lemma absent_remove__prefix_commit (t : addr) xs ys :
  ~ In t xs -> remove_found_prop t xs ys -> ys = xs.
Proof.
  intros Hnot [[_ <-]|[p [s [-> _]]]]; auto.
  exfalso. apply Hnot. apply in_or_app. right. now left.
Qed.
Lemma waiter_list_absent__prefix_commit {A : Type}
    (get : A -> list addr) (upd : A -> list addr -> A) (R : A -> A -> Prop)
    (t : addr) (xs ys : list A)
    (Hself : forall x, upd x (get x) = x)
    (Hrel : forall x y, R x y -> y = upd x (get y) /\ remove_found_prop t (get x) (get y)) :
  Forall2 R xs ys -> ~ In t (List.concat (map get xs)) -> ys = xs.
Proof.
  induction 1 as [|x y xs ys Hxy Hpair IH]; simpl; intro Habs; auto.
  destruct (Hrel x y Hxy) as [Hdata Hrm].
  assert (Hget : get y = get x).
  { eapply absent_remove__prefix_commit; [|exact Hrm].
    intro Hin. apply Habs. apply in_or_app. auto. }
  rewrite Hget, Hself in Hdata.
  rewrite Hdata, IH; auto.
  intro Hin. apply Habs. apply in_or_app. auto.
Qed.
Lemma waiter_class_nodup__prefix_commit sg st :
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
  destruct (nodup_app_parts__prefix_commit _ _ N) as [_ [N1 D1]].
  destruct (nodup_app_parts__prefix_commit _ _ N1) as [_ [N2 _]].
  destruct (nodup_app_parts__prefix_commit _ _ N2) as [_ [N3 _]].
  destruct (nodup_app_parts__prefix_commit _ _ N3) as [NS [N4 DS]].
  destruct (nodup_app_parts__prefix_commit _ _ N4) as [NM [NE DM]].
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
Lemma semaphore_remove_step_view__prefix_commit t xs ys :
  semaphore_remove_waiter_step t xs ys ->
  ~ In t (semaphore_waiters xs) -> ys = xs.
Proof.
  intro H.
  assert (Hself : forall x : SemaphoreAbs, (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) x x.(semaphore_pending_addrs) = x).
  { now destruct x. }
  assert (Hrel : forall x y, (fun old new => new.(semaphore_addr) = old.(semaphore_addr) /\ new.(semaphore_id) = old.(semaphore_id) /\ new.(semaphore_value) = old.(semaphore_value) /\ remove_found_prop t old.(semaphore_pending_addrs) new.(semaphore_pending_addrs)) x y ->
    y = (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) x y.(semaphore_pending_addrs) /\
    remove_found_prop t x.(semaphore_pending_addrs) y.(semaphore_pending_addrs)).
  { destruct x, y; cbn; intros (Haddr & Hid & Hvalue & Hrm).
    subst. split; [reflexivity|exact Hrm]. }
  exact (waiter_list_absent__prefix_commit semaphore_pending_addrs (fun obj pending => {| semaphore_addr := obj.(semaphore_addr); semaphore_id := obj.(semaphore_id); semaphore_value := obj.(semaphore_value); semaphore_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
Qed.
Lemma event_remove_step_view__prefix_commit t xs ys :
  event_remove_waiter_step t xs ys ->
  ~ In t (event_waiters xs) -> ys = xs.
Proof.
  intro H.
  assert (Hself : forall x : EventAbs, (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) x x.(event_pending_addrs) = x).
  { now destruct x. }
  assert (Hrel : forall x y, (fun old new => new.(event_addr) = old.(event_addr) /\ new.(event_id) = old.(event_id) /\ new.(event_options) = old.(event_options) /\ new.(event_events) = old.(event_events) /\ remove_found_prop t old.(event_pending_addrs) new.(event_pending_addrs)) x y ->
    y = (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) x y.(event_pending_addrs) /\
    remove_found_prop t x.(event_pending_addrs) y.(event_pending_addrs)).
  { destruct x, y; cbn; intros (Haddr & Hid & Hoptions & Hevents & Hrm).
    subst. split; [reflexivity|exact Hrm]. }
  exact (waiter_list_absent__prefix_commit event_pending_addrs (fun obj pending => {| event_addr := obj.(event_addr); event_id := obj.(event_id); event_options := obj.(event_options); event_events := obj.(event_events); event_pending_addrs := pending |}) _ t xs ys Hself Hrel H).
Qed.
Lemma rest_transfer__prefix_commit : forall (T U : Z -> option TaskDescriptorAbs),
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
Lemma rrr_transfer__prefix_commit : forall (T U : Z -> option TaskDescriptorAbs),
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
     exists ticks. split; [eapply rest_transfer__prefix_commit; eauto|exact Hle].
   + destruct suffix as [|first suffix]; [exact I|].
     destruct Hsuf as [ticks [Hr Hgt]]. exists ticks.
     split; [eapply rest_transfer__prefix_commit; eauto|exact Hgt].
 - right. auto.
Qed.
Lemma assign_transfer__prefix_commit : forall T U task d e before after,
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
     exists ticks. split; [eapply rest_transfer__prefix_commit; eauto|exact Hle].
   + destruct suffix as [|first suffix]; [exact I|].
     destruct Hsuf as [ticks [HR0 Hgt]]. exists ticks.
     split; [eapply rest_transfer__prefix_commit; eauto|exact Hgt].
 - unfold assign_insert_ready_vector_after, assign_policy_insert_ready_vector,
     assign_policy_highest_after in *.
   cbn in Hafter |- *. now rewrite <- Hprioeq, <- Hbit.
Qed.
Lemma waiter_selected_exact__prefix_commit {A : Type}
    (get : A -> list addr) (upd : A -> list addr -> A)
    (R : A -> A -> Prop) t rest pre (chosen : A) post out
    (Hself : forall x, upd x (get x) = x)
    (Hrel : forall x y, R x y -> y = upd x (get y) /\ remove_found_prop t (get x) (get y)) :
  Forall2 R (pre ++ chosen :: post) out ->
  NoDup (List.concat (map get (pre ++ chosen :: post))) ->
  get chosen = t :: rest ->
  out = pre ++ upd chosen rest :: post.
Proof.
  revert out; induction pre as [|x pre IH]; intros out Hpair Hnd Hhead; cbn in Hpair, Hnd |- *.
  - inversion Hpair as [|? y ? ys Hxy Hys]; subst.
    destruct (nodup_app_parts__prefix_commit _ _ Hnd) as [Hx [_ HD]].
    destruct (Hrel chosen y Hxy) as [Heq Hr].
    assert (Hg : get y = rest).
    { eapply remove_found_deterministic; [exact Hx|exact Hr|].
      rewrite Hhead. exact (remove_found_at_split t [] rest). }
    assert (Habs : ~ In t (List.concat (map get post))).
    { apply HD. now rewrite Hhead; left. }
    pose proof (waiter_list_absent__prefix_commit get upd R t post ys Hself Hrel Hys Habs) as ->.
    now rewrite Heq, Hg.
  - inversion Hpair as [|? y ? ys Hxy Hys]; subst.
    destruct (nodup_app_parts__prefix_commit _ _ Hnd) as [_ [Htail Hd]].
    assert (Hin : In t (List.concat (map get (pre ++ chosen::post)))).
    { apply in_concat. exists (get chosen). split.
      - apply in_map, in_or_app. right. now left.
      - rewrite Hhead. now left. }
    destruct (Hrel x y Hxy) as [Heq Hr].
    assert (Hg : get y = get x).
    { eapply absent_remove__prefix_commit; [|exact Hr].
      intro Hx. exact (Hd t Hx Hin). }
    now rewrite Heq, Hg, Hself, (IH ys Hys Htail Hhead).
Qed.
Lemma mutex_selected_exact__prefix_commit t rest pre chosen post out :
  mutex_remove_waiter_step t (pre ++ chosen :: post) out ->
  NoDup (mutex_waiters (pre ++ chosen :: post)) ->
  chosen.(mutex_pending_addrs) = t :: rest ->
  out = pre ++ mutex_delete_with_pending chosen rest :: post.
Proof.
  apply (waiter_selected_exact__prefix_commit mutex_pending_addrs mutex_delete_with_pending).
  - now destruct x.
  - destruct x, y. cbn. intros (Ha & Hi & Hv & Hc & Hp & Hh & Hr).
    subst. auto.
Qed.
Lemma mutex_waiter_mem__prefix_commit t (m : MutexAbs) xs :
   In m xs -> In t (mutex_pending_addrs m) -> In t (mutex_waiters xs).
Proof.
  intros Hm Ht. unfold mutex_waiters. apply in_concat.
  exists (mutex_pending_addrs m). split; [now apply in_map|exact Ht].
Qed.
Lemma release_waiters_in__prefix_commit holder xs t :
  In t (mutex_release_waiters holder xs) -> In t (mutex_waiters xs).
Proof.
  unfold mutex_release_waiters. destruct (Z.eq_dec holder NULL_PTR); [contradiction|].
  rewrite in_flat_map. intros [m [Hm Hin]].
  eapply mutex_waiter_mem__prefix_commit; [exact Hm|].
  destruct (Z.eq_dec (mutex_holder m) holder); [|contradiction].
  destruct (mutex_pending_addrs m) as [|x rest]; cbn in *; intuition congruence.
Qed.
Lemma release_waiters_snoc__prefix_commit holder pre m t rest :
  holder <> 0 -> mutex_holder m = holder -> mutex_pending_addrs m = t :: rest ->
  mutex_release_waiters holder (pre ++ [m]) = mutex_release_waiters holder pre ++ [t].
Proof.
  intros Hnz Ho Hpend. unfold mutex_release_waiters.
  destruct (Z.eq_dec holder NULL_PTR) as [Hz|Hnn]; [change (holder = 0) in Hz; contradiction|].
  rewrite flat_map_app. cbn [flat_map]. rewrite Ho, Hpend.
  destruct (Z.eq_dec holder holder); [reflexivity|contradiction].
Qed.
Lemma release_ready_snoc__prefix_commit T waiting x d before mid after :
  resume_all_ready T waiting before mid ->
  T x = Some d ->
  assign_insert_step_ic T x d mid after ->
  resume_all_ready T (waiting ++ [x]) before after.
Proof. intros Hm Hd Ha. unfold resume_all_ready in *. rewrite fold_left_app.
  cbn [fold_left]. exists mid,d. auto. Qed.
Lemma release_tasks_snoc__prefix_commit T waiting x d :
  ~ In x waiting -> T x = Some d ->
  update_task_desc_map x (set_task_desc_woken d) (mutex_release_task_map T waiting) =
  mutex_release_task_map T (waiting ++ [x]).
Proof.
  intros Hx Hd. apply FunctionalExtensionality.functional_extensionality. intro y.
  unfold update_task_desc_map, mutex_release_task_map.
  destruct (Z.eq_dec y x) as [->|Hne].
  - rewrite Hd. destruct (in_dec Z.eq_dec x (waiting ++ [x])); auto.
    exfalso. apply n, in_or_app. right. now left.
  - destruct (T y); [|reflexivity].
    destruct (in_dec Z.eq_dec y waiting) as [Hp|Hp],
      (in_dec Z.eq_dec y (waiting ++ [x])) as [Ha|Ha]; try reflexivity.
    + exfalso. apply Ha,in_or_app. auto.
    + exfalso. apply in_app_or in Ha. cbn in Ha. intuition congruence.
Qed.
Lemma release_rest_frame__prefix_commit T waiting x :
  option_map (fun d => tsmRestTimeslice (tdSchedMember d))
    (mutex_release_task_map T waiting x) =
  option_map (fun d => tsmRestTimeslice (tdSchedMember d)) (T x).
Proof.
 unfold mutex_release_task_map. destruct (T x) as [d|]; [|reflexivity].
 destruct (in_dec Z.eq_dec x waiting); reflexivity.
Qed.
Lemma release_selected_absent__prefix_commit sg before pre m tail t rest holder :
  os_world_wf sg before ->
  before.(os_mutexes) = pre ++ m :: tail ->
  m.(mutex_pending_addrs) = t :: rest ->
  ~ In t (mutex_release_waiters holder pre).
Proof.
  intros Hwf Hmu Hp Hin.
  destruct (waiter_class_nodup__prefix_commit _ _ Hwf) as [_ [Hnd _]].
  apply release_waiters_in__prefix_commit in Hin.
  rewrite Hmu in Hnd. unfold mutex_waiters in Hnd. rewrite map_app, concat_app in Hnd.
  destruct (nodup_app_parts__prefix_commit _ _ Hnd) as [_ [_ D]].
  unfold mutex_waiters in Hin. apply (D t Hin). cbn. rewrite Hp. apply in_or_app. left. now left.
Qed.
Lemma dllseg_conflict__prefix_commit : forall A (storeA : addr -> A -> Assertion)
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
Lemma dll_conflict__prefix_commit : forall A (storeA : addr -> A -> Assertion)
 l head q v,
 In q (map (@getPtr A) l) ->
 (&(q # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> v) **
 DLL.store_dll storeA head l |-- “ False ”.
Proof.
 intros. unfold DLL.store_dll. Intros h pt.
 prop_apply_p (dllseg_conflict__prefix_commit A storeA l h head head pt q v H).
 Intros_p Hfalse. contradiction.
Qed.
Lemma delay_disjoint__prefix_commit : forall inactive active head,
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
   prop_apply_p (dll_conflict__prefix_commit TaskDelayAbs store_delay_info active head
      (&(delay # "Delay" ->ₛ "link")) (&(delay # "Delay" ->ₛ "link")) Hin).
   Intros_p Hfalse. contradiction.
Qed.
Lemma final_delay_disjoint__prefix_commit sg st :
 os_inv sg st |--
 “ (forall delay info, delay_inactive_map (os_delays st) delay = Some info ->
      ~ In (&(delay # "Delay" ->ₛ "link"))
        (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays st)))) ”.
Proof.
 unfold os_inv, delay_inv. Intros.
 prop_apply_p (delay_disjoint__prefix_commit
   (delay_inactive_map (os_delays st)) (delay_active_nodes (os_delays st)) (delay_head_ptr sg)).
 Intros_p Hdis. dump_pre_spatial. exact Hdis.
Qed.
Lemma delay_ptr_inj__prefix_commit p q :
  &(p # "Delay" ->ₛ "link") = &(q # "Delay" ->ₛ "link") -> p = q.
Proof.
 intro E. apply CNotation.addr_of_arrow_field_inv in E.
 assert (Hconst : forall a,
    CNotation.eval_addr_expr (CNotation.RE_const a (CNotation.FET_alias "Delay")) = a).
 { intro a.
   pose proof (proj1 (assign_field_offset_axiom a)) as Hrep.
   lazymatch type of Hrep with
   | CNotation.eval_addr_expr ?R = _ =>
       pose proof (StructFieldOffsetAxiom.KTaskCNotation.eval_addr R
          (CNotation.FET_alias "Delay")) as Hcast
   end.
   rewrite Hrep in Hcast. apply CNotation.eval_addr_expr_congr in Hcast.
   now rewrite Hrep in Hcast. }
 now rewrite !Hconst in E.
Qed.
Lemma delay_fold_snoc__prefix_commit (T : addr -> option TaskDescriptorAbs) (waiting : list addr) t d :
 T t = Some d ->
 fold_right
   (fun k acc => match T k with
   | Some e => if Z.eq_dec (tdDelay e) 0 then acc else tdDelay e :: acc
   | None => acc end) [] (waiting ++ [t]) =
 (fold_right
   (fun k acc => match T k with
   | Some e => if Z.eq_dec (tdDelay e) 0 then acc else tdDelay e :: acc
   | None => acc end) [] waiting) ++
   (if Z.eq_dec (tdDelay d) 0 then [] else [tdDelay d]).
Proof.
 intro Ht. induction waiting as [|k ks IH]; cbn [app fold_right].
 - now rewrite Ht; destruct (Z.eq_dec (tdDelay d) 0).
 - rewrite IH. destruct (T k) as [e|]; [destruct (Z.eq_dec (tdDelay e) 0)|]; reflexivity.
Qed.
Lemma filter_none__prefix_commit {A : Type} (f : A -> bool) l :
  (forall x, In x l -> f x = false) -> filter (fun x => negb (f x)) l = l.
Proof.
 induction l as [|x xs IH]; cbn; intro H; [reflexivity|].
 rewrite H by auto. cbn. f_equal. apply IH. auto.
Qed.
Lemma release_filter_snoc__prefix_commit {A : Type} (f g : A -> bool) l :
 filter (fun x => negb (orb (f x) (g x))) l =
 filter (fun x => negb (g x)) (filter (fun x => negb (f x)) l).
Proof.
 induction l as [|x xs IH]; simpl; auto.
 destruct (f x) eqn:Hf, (g x) eqn:Hg; simpl; rewrite ?Hg, IH; reflexivity.
Qed.
Lemma find_filter_kept__prefix_commit {A : Type} (f g : A -> bool) l :
 (forall x, g x = true -> f x = true) ->
 find g (filter f l) = find g l.
Proof.
 intros Hkeep. induction l as [|x xs IH]; [reflexivity|].
 cbn [filter find]. destruct (f x) eqn:Hf.
 - cbn [find]. destruct (g x); auto.
 - destruct (g x) eqn:Hg; [rewrite (Hkeep _ Hg) in Hf; discriminate|exact IH].
Qed.
Lemma find_from_remove__prefix_commit {A : Type} (f : A -> bool) n old new :
 In n old -> remove_found_prop n old new -> f n = true ->
 (forall x, In x new -> f x = false) ->
 find f old = Some n /\ filter (fun x => negb (f x)) old = new.
Proof.
 intros Hin [[Ha ->]|[pre [post [-> ->]]]] Hn Hnone; [contradiction|].
 - assert (Hpre : forall x, In x pre -> f x = false)
     by (intros x Hx; apply Hnone, in_or_app; auto).
   assert (Hpost : forall x, In x post -> f x = false)
     by (intros x Hx; apply Hnone, in_or_app; auto).
   split.
   + clear Hnone Hin Hpost. induction pre as [|x xs IH]; cbn [find app]; [now rewrite Hn|].
     rewrite (Hpre x (or_introl eq_refl)). apply IH. intros y Hy. apply Hpre. now right.
   + rewrite filter_app. cbn [filter]. rewrite Hn. cbn.
     now rewrite (filter_none__prefix_commit f pre Hpre), (filter_none__prefix_commit f post Hpost).
Qed.
Lemma delay_extend__prefix_commit
    (T : addr -> option TaskDescriptorAbs) waiting task desc initial st after :
  T task = Some desc ->
  os_delays st = resume_all_delays T waiting initial ->
  ktask_unset_delay_step desc.(tdDelay) st after ->
  (forall p data, delay_inactive_map (os_delays after) p = Some data ->
      ~ In (&(p # "Delay" ->ₛ "link")) (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays after)))) ->
  os_delays after = resume_all_delays T (waiting ++ [task]) initial.
Proof.
 intros Hd Hst Hstep Hdis.
 unfold resume_all_delays in Hst |- *.
 rewrite (delay_fold_snoc__prefix_commit T waiting task desc Hd).
 set (selected := fold_right
   (fun k acc => match T k with
    | Some e => if Z.eq_dec (tdDelay e) 0 then acc else tdDelay e :: acc
    | None => acc end) [] waiting) in *.
 set (p := tdDelay desc) in *.
 destruct (Z.eq_dec p 0) as [Hp|Hp].
 - destruct Hstep as [[_ ->]|[[Hnz _]|[Hnz _]]]; [now rewrite app_nil_r|contradiction|contradiction].
 - set (hit := fun (node : DL_Node TaskDelayAbs) =>
     Z.eqb (getPtr node) (&(p # "Delay" ->ₛ "link"))).
   set (old_hit := fun (node : DL_Node TaskDelayAbs) =>
      existsb (fun q => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) selected).
   assert (Hsel : forall node,
     existsb (fun q => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) (selected ++ [p]) =
     orb (old_hit node) (hit node)).
   { intro node. rewrite existsb_app. cbn. now rewrite Bool.orb_false_r. }
   assert (Hfresh : ~ In p selected -> forall node, hit node = true -> old_hit node = false).
   { intros Hn node Hhit. unfold hit in Hhit. apply Z.eqb_eq in Hhit.
     unfold old_hit. apply Bool.not_true_iff_false. intro H.
     apply existsb_exists in H as [q [Hq Heq]]. apply Z.eqb_eq in Heq.
     apply Hn. assert (E : p = q) by (apply delay_ptr_inj__prefix_commit; congruence).
     congruence. }
   assert (Hrepeat : In p selected -> forall node, hit node = true -> old_hit node = true).
   { intros Hin node H. unfold old_hit. apply existsb_exists. now exists p. }
   assert (Hactive : delay_active_nodes (os_delays st) =
      filter (fun node => negb (old_hit node)) (delay_active_nodes initial))
     by now rewrite Hst.
   assert (Hinact : forall q,
      delay_inactive_map (os_delays st) q =
      if in_dec Z.eq_dec q selected then
        match find (fun node => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) (delay_active_nodes initial) with
        | Some node => Some (delay_mark_inactive (getData node))
        | None => delay_inactive_map initial q
        end
      else delay_inactive_map initial q) by (intro q; now rewrite Hst).
   assert (Hactive_target :
      filter (fun node => negb (existsb (fun q => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) (selected ++ [p])))
        (delay_active_nodes initial) =
      filter (fun node => negb (hit node)) (delay_active_nodes (os_delays st))).
   { rewrite Hactive.
     rewrite <- release_filter_snoc__prefix_commit.
     apply filter_ext. intro node. now rewrite Hsel. }
   assert (Hinact_other : forall q, q <> p ->
      delay_inactive_map (os_delays st) q =
      if in_dec Z.eq_dec q (selected ++ [p]) then
        match find (fun node => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) (delay_active_nodes initial) with
        | Some node => Some (delay_mark_inactive (getData node))
        | None => delay_inactive_map initial q
        end
      else delay_inactive_map initial q).
   { intros q N. rewrite Hinact.
     destruct (in_dec Z.eq_dec q selected) as [I|I],
              (in_dec Z.eq_dec q (selected ++ [p])) as [J|J]; try reflexivity.
     - exfalso. apply J, in_or_app. auto.
     - apply in_app_or in J. cbn in J. intuition congruence. }
   assert (Hhit_none : forall s, delay_active_nodes (os_delays s) = delay_active_nodes (os_delays after) ->
     forall info, delay_inactive_map (os_delays after) p = Some info ->
     forall node, In node (delay_active_nodes (os_delays s)) -> hit node = false).
   { intros s E info Hlookup node Hnode. unfold hit.
     apply Z.eqb_neq. intro H. apply (Hdis p info Hlookup).
     apply in_map_iff. exists node. split; [exact H|now rewrite <- E]. }
   assert (Hfind_kept : ~ In p selected ->
     find hit (delay_active_nodes (os_delays st)) = find hit (delay_active_nodes initial)).
   { intros HN. rewrite Hactive. apply find_filter_kept__prefix_commit.
     intros n H. rewrite (Hfresh HN n H). reflexivity. }
   assert (Hassemble : delay_active_nodes (os_delays after) =
     filter (fun node => negb (hit node)) (delay_active_nodes (os_delays st)) ->
     (forall q, delay_inactive_map (os_delays after) q =
       if in_dec Z.eq_dec q (selected ++ [p]) then
        match find (fun node => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) (delay_active_nodes initial) with
        | Some node => Some (delay_mark_inactive (getData node))
        | None => delay_inactive_map initial q
        end
       else delay_inactive_map initial q) ->
     os_delays after =
       {| delay_active_nodes := filter
          (fun node => negb (existsb (fun q => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) (selected ++ [p])))
           (delay_active_nodes initial);
          delay_inactive_map := fun q =>
          if in_dec Z.eq_dec q (selected ++ [p]) then
           match find (fun node => Z.eqb (getPtr node) (&(q # "Delay" ->ₛ "link"))) (delay_active_nodes initial) with
           | Some node => Some (delay_mark_inactive (getData node))
           | None => delay_inactive_map initial q
           end
          else delay_inactive_map initial q |}).
   { intros Ha Hm. rewrite Hactive_target, <- Ha.
     destruct (os_delays after); cbn in Hm |- *. f_equal.
     apply FunctionalExtensionality.functional_extensionality. exact Hm. }
   apply Hassemble.
   + destruct Hstep as [[H0 _]|[[Hnz [data [Hin ->]]]|[Hnz [data [Hin Hu]]]]]; [contradiction| |].
     * symmetry. apply filter_none__prefix_commit.
       eapply (Hhit_none st eq_refl data Hin).
     * pose proof (unset_delay_inactive_map _ _ _ _ Hu) as Hmap.
       assert (Hdata : delay_inactive_map (os_delays after) p = Some (delay_mark_inactive data)).
       { rewrite Hmap, Mapping.partial_mapping_update_eq. reflexivity. }
       pose proof (unset_delay_active_nodes _ _ _ _ Hu) as Hrm.
       destruct (find_from_remove__prefix_commit hit _ _ _ Hin Hrm ltac:(unfold hit; cbn; apply Z.eqb_refl)
          (Hhit_none after eq_refl _ Hdata)) as [_ Hf]. symmetry. exact Hf.
   + intro q.
     destruct Hstep as [[H0 _]|[[Hnz [data [Hin ->]]]|[Hnz [data [Hin Hu]]]]]; [contradiction| |].
     * destruct (Z.eq_dec q p) as [->|Hneq]; [|exact (Hinact_other _ Hneq)].
       destruct (in_dec Z.eq_dec p (selected ++ [p])) as [I|I]; [|exfalso; apply I,in_or_app; right; now left].
       change (delay_inactive_map (os_delays st) p =
           match find hit (delay_active_nodes initial) with
           | Some n => Some (delay_mark_inactive (getData n))
           | None => delay_inactive_map initial p end).
       destruct (in_dec Z.eq_dec p selected) as [J|J].
       -- rewrite Hinact. destruct (in_dec Z.eq_dec p selected); [reflexivity|contradiction].
       -- rewrite <- (Hfind_kept J).
          assert (Hnone : find hit (delay_active_nodes (os_delays st)) = None).
          { destruct (find hit _) as [n|] eqn:Hf; [|reflexivity].
            apply find_some in Hf as [Hn He].
            rewrite (Hhit_none st eq_refl data Hin n Hn) in He. discriminate. }
          rewrite Hnone,Hinact. destruct (in_dec Z.eq_dec p selected); [contradiction|reflexivity].
     * pose proof (unset_delay_inactive_map _ _ _ _ Hu) as Hmap.
       rewrite Hmap. unfold Mapping.partial_mapping_update.
       destruct (Z.eq_dec p q) as [<-|Hneq]; [|apply Hinact_other; congruence].
       destruct (in_dec Z.eq_dec p (selected ++ [p])) as [I|I]; [|exfalso; apply I,in_or_app; right; now left].
       assert (HN : ~ In p selected).
       { intro Hp'. rewrite Hactive in Hin. apply filter_In in Hin as [_ Htest].
         assert (Hh : hit (Build_DL_Node data (&(p # "Delay" ->ₛ "link"))) = true)
           by (unfold hit; cbn; apply Z.eqb_refl).
         rewrite (Hrepeat Hp' _ Hh) in Htest. discriminate. }
       assert (Hval : delay_inactive_map (os_delays after) p = Some (delay_mark_inactive data)).
       { rewrite Hmap, Mapping.partial_mapping_update_eq. reflexivity. }
       pose proof (unset_delay_active_nodes _ _ _ _ Hu) as Hrm.
       destruct (find_from_remove__prefix_commit hit _ _ _ Hin Hrm ltac:(unfold hit; cbn; apply Z.eqb_refl)
          (Hhit_none after eq_refl _ Hval)) as [Hfind _].
       change (Some (delay_mark_inactive data) =
           match find hit (delay_active_nodes initial) with
           | Some n => Some (delay_mark_inactive (getData n))
           | None => delay_inactive_map initial p end).
       now rewrite <- (Hfind_kept HN), Hfind.
Qed.
Lemma release_snoc_step__prefix_commit sg before released after handover holder pre m post t rest desc chosen :
 holder <> 0 ->
 os_world_wf sg before ->
 before.(os_mutexes) = pre ++ m :: post ->
 m.(mutex_holder) = holder ->
 m.(mutex_pending_addrs) = t :: rest ->
 mutex_release_all_by_holder_effect holder (replace_mutexes pre before) released ->
 chosen = mutex_runtime_fields m m.(mutex_value) 1 t desc.(tdSchedMember).(tsmCurPrio) ->
 handover = replace_mutexes (released.(os_mutexes) ++ chosen :: post) released ->
 os_world_wf sg handover ->
 handover.(os_tasks).(task_desc_map) t = Some desc ->
 ktask_wakeup_step t desc handover after ->
 (forall p data, delay_inactive_map (os_delays after) p = Some data ->
      ~ In (&(p # "Delay" ->ₛ "link")) (map (@getPtr TaskDelayAbs) (delay_active_nodes (os_delays after)))) ->
 let finished := mutex_delete_with_pending chosen rest in
 let committed := replace_mutexes (released.(os_mutexes) ++ [finished]) after in
 mutex_release_all_by_holder_effect holder (replace_mutexes (pre ++ [m]) before) committed /\
 after = replace_mutexes (committed.(os_mutexes) ++ post) committed.
Proof.
 intros Hholder Hbefore Hml Ho Hp Hrel Hchosen Hhand Hworld Htd Hstep HD.
 cbv zeta.
 set (finished := mutex_delete_with_pending chosen rest).
 set (committed := replace_mutexes (os_mutexes released ++ [finished]) after).
 set (T := task_desc_map (os_tasks before)).
 set (waiting := mutex_release_waiters holder pre).
 destruct Hrel as [r [Hr Hrel]].
 change (resume_all_ready T waiting (assignReadyVector (os_assign before)) r) in Hr.
 change (released = replace_mutexes (map (mutex_release_object holder T) pre)
   (replace_global_ready_vector r
     (replace_global_delays (resume_all_delays T waiting (os_delays before))
       (replace_task_desc_map (mutex_release_task_map T waiting) before)))) in Hrel.
 assert (Hmap : task_desc_map (os_tasks handover) = mutex_release_task_map T waiting).
 { rewrite Hhand, Hrel. reflexivity. }
 assert (Hnot : ~ In t waiting).
 { unfold waiting. exact (release_selected_absent__prefix_commit sg before pre m post t rest holder Hbefore Hml Hp). }
 assert (Ht : T t = Some desc).
 { rewrite Hmap in Htd. unfold mutex_release_task_map in Htd.
   destruct (T t) as [e|] eqn:Hr'; [|discriminate].
   destruct (in_dec Z.eq_dec t waiting) as [I|I]; [contradiction|exact Htd]. }
 assert (Hready : resume_all_ready T (waiting ++ [t]) (assignReadyVector (os_assign before))
                       (assignReadyVector (os_assign after))).
 { apply (release_ready_snoc__prefix_commit T waiting t desc _ r _ Hr Ht).
   eapply (assign_transfer__prefix_commit (task_desc_map (os_tasks handover)) T t desc desc).
   - rewrite Hmap. apply release_rest_frame__prefix_commit.
   - exact Ht.
   - reflexivity.
   - pose proof (@wakeup_ready _ _ _ _ Hstep) as HH.
     assert (He : assignReadyVector (os_assign handover) = r) by (rewrite Hhand, Hrel; reflexivity).
     now rewrite He in HH. }
 assert (Hmut : os_mutexes after = os_mutexes released ++ finished :: post).
 { destruct (waiter_class_nodup__prefix_commit _ _ Hworld) as [_ [Hnd _]].
   pose proof (@wakeup_mutexes _ _ _ _ Hstep) as H.
   assert (Hq : os_mutexes handover = os_mutexes released ++ chosen :: post)
     by now rewrite Hhand.
   rewrite Hq in H, Hnd. unfold finished.
   apply (mutex_selected_exact__prefix_commit _ _ _ _ _ _ H Hnd).
   now rewrite Hchosen. }
 assert (Hwait : In t (mutex_waiters (os_mutexes handover))).
 { eapply mutex_waiter_mem__prefix_commit with (m := chosen).
   - rewrite Hhand. cbn [replace_mutexes]. apply in_or_app. right. now left.
   - rewrite Hchosen. change (In t (mutex_pending_addrs m)). rewrite Hp. now left. }
 destruct (waiter_class_nodup__prefix_commit _ _ Hworld) as [_ [_ [_ [_ [HX _]]]]].
 destruct (HX t Hwait) as [Hown [Hsem Hevt]].
 pose proof (semaphore_remove_step_view__prefix_commit _ _ _ (@wakeup_semaphores _ _ _ _ Hstep) Hsem) as Hsem0.
 pose proof (event_remove_step_view__prefix_commit _ _ _ (@wakeup_events _ _ _ _ Hstep) Hevt) as Hevt0.
 pose proof (absent_remove__prefix_commit _ _ _ Hown (@wakeup_owned _ _ _ _ Hstep)) as Hown0.
 assert (Htm : task_desc_map (os_tasks after) = mutex_release_task_map T (waiting ++ [t])).
 { rewrite (@wakeup_task_map _ _ _ _ Hstep), Hmap.
   now apply release_tasks_snoc__prefix_commit. }
 assert (Hdelay : os_delays after = resume_all_delays T (waiting ++ [t]) (os_delays before)).
 { destruct (@wakeup_delays _ _ _ _ Hstep) as [dmid [Hstepd Heq]].
   rewrite Heq. eapply delay_extend__prefix_commit; [exact Ht| |exact Hstepd|].
   - now rewrite Hhand, Hrel.
   - now rewrite <- Heq. }
 assert (Hfinish : mutex_release_object holder T m = finished).
 { unfold mutex_release_object, finished.
   destruct (Z.eq_dec holder NULL_PTR) as [Hbad|_]; [change (holder = 0) in Hbad; contradiction|].
   rewrite Ho. destruct (Z.eq_dec holder holder) as [_|Hbad]; [|contradiction].
   rewrite Hp,Ht,Hchosen. destruct m. reflexivity. }
 assert (HF :
 (task_idmanager_abs (os_tasks after), task_ptr_list (os_tasks after),
  sched_owned_tasks (os_tasks after), os_tick after, os_dataqueues after,
  assignRunningTask (os_assign after), assignCurrentPriority (os_assign after),
  zombie_queue after, os_recycle after, os_idle after, os_isr after, os_exstatus after,
  os_semaphores after, os_events after) =
 (task_idmanager_abs (os_tasks before), task_ptr_list (os_tasks before),
  sched_owned_tasks (os_tasks before), os_tick before, os_dataqueues before,
  assignRunningTask (os_assign before), assignCurrentPriority (os_assign before),
  zombie_queue before, os_recycle before, os_idle before, os_isr before, os_exstatus before,
  os_semaphores before, os_events before)).
 { destruct Hstep.
   rewrite Hhand, Hrel in *.
   cbn [replace_mutexes replace_global_ready_vector replace_global_delays replace_task_desc_map] in *.
   repeat first [assumption|progress f_equal]. }
 split.
 - unfold mutex_release_all_by_holder_effect. change (exists rnew,
     resume_all_ready T (mutex_release_waiters holder (pre ++ [m])) (assignReadyVector (os_assign before)) rnew /\
     committed = replace_mutexes (map (mutex_release_object holder T) (pre ++ [m]))
       (replace_global_ready_vector rnew
          (replace_global_delays (resume_all_delays T (mutex_release_waiters holder (pre ++ [m])) (os_delays before))
             (replace_task_desc_map (mutex_release_task_map T (mutex_release_waiters holder (pre ++ [m]))) before)))).
   rewrite (release_waiters_snoc__prefix_commit holder pre m t rest Hholder Ho Hp), map_app.
   cbn [map]. rewrite Hfinish. exists (assignReadyVector (os_assign after)). split; [exact Hready|].
   unfold committed. fold waiting. rewrite <- Hdelay, <- Htm.
   assert (Hm : os_mutexes released = map (mutex_release_object holder T) pre) by (rewrite Hrel at 1; reflexivity).
   rewrite Hm.
   destruct after as [aq ae am ase atasks ak ad aa az ar ai aisr ax].
   destruct before as [bq be bm bse bt bk bd ba bz br bi bisr bx].
   destruct atasks, bt, aa, ba. cbn in HF. inversion HF. subst. reflexivity.
 - unfold committed. destruct after. cbn in Hmut. subst os_mutexes.
   assert (E : (os_mutexes released ++ [finished]) ++ post = os_mutexes released ++ finished :: post).
   { now rewrite <- app_assoc. }
   unfold replace_mutexes. cbn.
   rewrite E. reflexivity.
Qed.
Lemma release_replace_same__entry_and_exit : forall s,
  replace_mutexes (os_mutexes s) s = s.
Proof. intros []; reflexivity. Qed.
Lemma release_replace_twice__entry_and_exit : forall xs ys s,
  replace_mutexes xs (replace_mutexes ys s) = replace_mutexes xs s.
Proof. reflexivity. Qed.
Lemma release_empty_identity__entry_and_exit : forall holder s,
  mutex_release_all_by_holder_effect holder
    (replace_mutexes nil s) (replace_mutexes nil s).
Proof.
  intros holder s.
  unfold mutex_release_all_by_holder_effect.
  cbn [replace_mutexes os_mutexes os_tasks os_assign os_delays].
  assert (Hw : mutex_release_waiters holder nil = nil).
  { unfold mutex_release_waiters. destruct (Z.eq_dec holder NULL_PTR); reflexivity. }
  rewrite Hw. exists (assignReadyVector (os_assign s)).
  split.
  - reflexivity.
  - assert (Hmap : mutex_release_task_map (task_desc_map (os_tasks s)) nil =
                  task_desc_map (os_tasks s)).
    { apply functional_extensionality. intro p.
      unfold mutex_release_task_map. destruct (task_desc_map (os_tasks s) p); reflexivity. }
    assert (Hd : resume_all_delays (task_desc_map (os_tasks s)) nil (os_delays s) = os_delays s).
    { destruct (os_delays s) as [inactive active].
      unfold resume_all_delays. cbn.
      replace (filter (fun _ : DL_Node TaskDelayAbs => true) active) with active.
      - reflexivity.
      - induction active as [|x xs IH]; simpl; congruence. }
    rewrite Hmap, Hd.
    destruct s as [qs ev ms sem ts tick ds av zb rc idle isr ex].
    destruct ts, av; reflexivity.
Qed.
Lemma release_snoc_nonholder__advancing_loop task before released prefix original :
  mutex_holder original <> task ->
  mutex_release_all_by_holder_effect task (replace_mutexes prefix before) released ->
  mutex_release_all_by_holder_effect task
    (replace_mutexes (prefix ++ [original]) before)
    (replace_mutexes (os_mutexes released ++ [original]) released).
Proof.
  intros Hholder Hrel.
  unfold mutex_release_all_by_holder_effect in *.
  cbn [replace_mutexes os_tasks os_mutexes os_assign os_delays] in *.
  assert (Hw : mutex_release_waiters task (prefix ++ [original]) =
    mutex_release_waiters task prefix).
  { unfold mutex_release_waiters.
    destruct (Z.eq_dec task NULL_PTR); [reflexivity|].
    rewrite flat_map_app. cbn [flat_map].
    destruct (Z.eq_dec (mutex_holder original) task); [contradiction|].
    cbn [app]. now rewrite app_nil_r. }
  assert (Hm : forall tasks, mutex_release_object task tasks original = original).
  { intros. unfold mutex_release_object.
    destruct (Z.eq_dec task NULL_PTR); [reflexivity|].
    destruct (Z.eq_dec (mutex_holder original) task); [contradiction|reflexivity]. }
  rewrite Hw, map_app. cbn [map]. rewrite Hm.
  destruct Hrel as [ready [Hr ->]].
  exists ready. split; [exact Hr|reflexivity].
Qed.
Lemma release_reappend_nonholder__advancing_loop (released : VarGlobalState) original tail :
  replace_mutexes
    (os_mutexes (replace_mutexes (os_mutexes released ++ [original]) released) ++ tail)
    (replace_mutexes (os_mutexes released ++ [original]) released) =
  replace_mutexes (os_mutexes released ++ original :: tail) released.
Proof.
  cbn [replace_mutexes os_mutexes].
  repeat rewrite <- app_assoc. reflexivity.
Qed.
Lemma release_next_tail__advancing_loop {A : Type} (P : addr -> A -> Assertion)
  next mid hd hn pt (tail : list (DL_Node A)) :
  (&(hd # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> hn)
    ** dllseg P next mid hd pt tail |--
  “ next = match tail with [] => hd | front :: _ => getPtr front end /\
    (tail <> [] -> next <> hd) ”.
Proof.
  destruct tail as [|[front fp] rest].
  - simpl dllseg. Intros_p Heq. destruct Heq.
    dump_pre_spatial. split; [assumption | tauto].
  - simpl dllseg. Intros z.
    assert (Hfp : next = fp) by assumption.
    destruct (Z.eq_dec next hd) as [He|Hne].
    + subst next. subst fp.
      sep_apply_l_atomic (dup_store_ptr
        (&(hd # "SysDoubleLinklistNode" ->ₛ "node_next")) hn z).
      Intros_p Hfalse. contradiction.
    + dump_pre_spatial. split; [exact Hfp | tauto].
Qed.
Lemma release_next_segment__advancing_loop {A : Type} (P : addr -> A -> Assertion)
  hd (prefix : list (DL_Node A)) payload mid tail :
  store_dll P hd (prefix ++ Build_DL_Node payload mid :: tail) |--
  EX next,
    “ next = match tail with [] => hd | front :: _ => getPtr front end /\
      (tail <> [] -> next <> hd) ” &&
    (&(mid # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next) **
    wand (store_ptr (&(mid # "SysDoubleLinklistNode" ->ₛ "node_next")) next)
      (store_dll P hd (prefix ++ Build_DL_Node payload mid :: tail)).
Proof.
  unfold store_dll at 1. Intros hn pt.
  assert (Hvalid : hd <> 0 /\ pt <> 0 /\ hn <> 0 /\
    dll_nodes_nonzero (prefix ++ Build_DL_Node payload mid :: tail)) by assumption.
  sep_apply_l_atomic (dllseg_split P hn hd hd pt prefix
    (Build_DL_Node payload mid :: tail)).
  Intros m mp.
  change (dllseg P m mp hd pt (Build_DL_Node payload mid :: tail)) with
    (EX next : addr, “ m = mid ” &&
       P m payload **
       (&(m # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> mp) **
       (&(m # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next) **
       dllseg P next m hd pt tail).
  Intros next. subst m.
  prop_apply_p (release_next_tail__advancing_loop P next mid hd hn pt tail).
  Intros_p Hnext. Exists next.
  split_pure_spatial.
  - cancel ((&(mid # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr |-> next).
    apply_sepcon_adjoint.
    sep_apply_l_atomic (dllseg_head_insert A P mp mid next hd pt payload tail).
    sep_apply_l_atomic (dllseg_concat P hn hd mid mp hd pt prefix
       (Build_DL_Node payload mid :: tail)).
    unfold store_dll. Exists hn pt.
    split_pure_spatial; [cancel|dump_pre_spatial; exact Hvalid].
  - dump_pre_spatial. exact Hnext.
Qed.
Lemma release_borrow_inv_next__advancing_loop
  (sg : StableGlobalState) (st : VarGlobalState) prefix middle tail node :
  node = &(((mutex_addr middle)) # "Mutex" ->ₛ "link") ->
  os_mutexes st = prefix ++ middle :: tail ->
  os_inv sg st |--
  EX next,
    “ next = (match tail with
               | [] => &("k_mutex_list")
               | front :: _ => &(((mutex_addr front)) # "Mutex" ->ₛ "link")
               end) /\
       (tail <> [] -> next <> &("k_mutex_list")) ” &&
    (store_ptr (&(node # "SysDoubleLinklistNode" ->ₛ "node_next")) next) **
    wand (store_ptr (&(node # "SysDoubleLinklistNode" ->ₛ "node_next")) next)
      (os_inv sg st).
Proof.
  intros Hnode Hlist.
  unfold os_inv at 1.
  Intros_p Hwf.
  unfold mutex_inv at 1.
  Intros_p Hctx.
  assert (Hhead : mutex_list_head (os_mutex_stable sg) = &("k_mutex_list"))
    by (unfold mutex_context in Hctx; tauto).
  rewrite Hhead at 1.
  rewrite Hlist, map_app. cbn [map].
  change (mutex_link_node middle) with
    (Build_DL_Node middle (&(((mutex_addr middle)) # "Mutex" ->ₛ "link"))).
  rewrite <- Hnode.
  sep_apply_l_atomic (release_next_segment__advancing_loop
    (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))))
    (&("k_mutex_list")) (map mutex_link_node prefix) middle
    node (map mutex_link_node tail)).
  Intros next.
  match goal with
  | H : (next = _) /\ ((map mutex_link_node tail <> []) -> next <> _) |- _ =>
      destruct H as [Hval Hneq]
  end.
  assert (Hfact : next = (match tail with
               | [] => &("k_mutex_list")
               | front :: _ => &(((mutex_addr front)) # "Mutex" ->ₛ "link")
               end) /\
       (tail <> [] -> next <> &("k_mutex_list"))).
  { destruct tail as [|front rest]; cbn [map getPtr mutex_link_node] in Hval, Hneq |- *.
    - split; [exact Hval | tauto].
    - split; [exact Hval | intros _; apply Hneq; discriminate]. }
  Exists next.
  split_pure_spatial.
  - cancel (store_ptr (&(node # "SysDoubleLinklistNode" ->ₛ "node_next")) next).
    apply_sepcon_adjoint.
    match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    unfold os_inv, mutex_inv.
    rewrite Hhead, Hlist, map_app. cbn [map].
    change (mutex_link_node middle) with
      (Build_DL_Node middle (&(((mutex_addr middle)) # "Mutex" ->ₛ "link"))).
    rewrite <- Hnode.
    split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
  - dump_pre_spatial. exact Hfact.
Qed.
Lemma dll_borrow_field__mutex_fields : forall w head pre old new suf
  (cell_before cell_after : Assertion),
  mutex_addr new = mutex_addr old ->
  (forall ptr, (store_mutex w ptr old |--
     cell_before ** (cell_after -* store_mutex w ptr new))%sac) ->
  (DLL.store_dll (store_mutex w) head (map mutex_link_node (pre ++ old :: suf)) |--
  cell_before ** (cell_after -*
    DLL.store_dll (store_mutex w) head (map mutex_link_node (pre ++ new :: suf))))%sac.
Proof.
  intros w head pre old new suf B A Haddr Hpayload.
  do 2 rewrite map_app.
  change (map mutex_link_node (old :: suf)) with (mutex_link_node old :: map mutex_link_node suf).
  change (map mutex_link_node (new :: suf)) with (mutex_link_node new :: map mutex_link_node suf).
  unfold DLL.store_dll.
  Intros h pt.
  rename H into Hgood.
  sep_apply_l_atomic (DLL.dllseg_split (store_mutex w) h head head pt (map mutex_link_node pre)
    (mutex_link_node old :: map mutex_link_node suf)).
  Intros y py.
  change (mutex_link_node old) with (Build_DL_Node old ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link"))))).
  simpl DLL.dllseg at 2.
  Intros z.
  match goal with H : y = _ |- _ => rename H into Hy end.
  cbn [getPtr getData] in Hy.
  subst y.
  sep_apply_l_atomic (Hpayload ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link"))))).
  cancel B.
  apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 A (store_mutex w ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) new)).
  Exists h pt.
  assert (Hptr : getPtr (mutex_link_node new) = getPtr (mutex_link_node old)) by
    (unfold mutex_link_node; cbn; now rewrite Haddr).
  assert (Hgood' : head <> 0 /\ pt <> 0 /\ h <> 0 /\
    DLL.dll_nodes_nonzero (map mutex_link_node pre ++ mutex_link_node new :: map mutex_link_node suf)).
  { unfold DLL.dll_nodes_nonzero in *. rewrite Forall_app in Hgood |- *.
    rewrite Forall_cons_iff in Hgood |- *.
    rewrite Hptr. exact Hgood. }
  split_pure_spatial.
  - replace (mutex_link_node new) with (Build_DL_Node new (getPtr (mutex_link_node old)))
      by (unfold mutex_link_node; cbn; now rewrite Haddr).
    sep_apply_l_atomic (DLL.dllseg_head_insert MutexAbs (store_mutex w)
      py ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) z head pt new (map mutex_link_node suf)).
    sep_apply_l_atomic (DLL.dllseg_concat (store_mutex w) h head
      ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) py head pt
      (map mutex_link_node pre)
      (Build_DL_Node new ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr old) (CNotation.FET_alias "Mutex")) "link")))) :: map mutex_link_node suf)).
    sepcon_right_assoc; repeat progress cancel.
    match goal with |- (?P |-- ?Q)%sac => change (P |-- P)%sac end.
    cancel.
  - dump_pre_spatial. exact Hgood'.
Qed.
Lemma holder_payload__mutex_fields : forall w l m,
  (store_mutex w l m |--
  store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder m) **
    (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder m) -* store_mutex w l m))%sac.
Proof.
  intros w l m.
  unfold store_mutex at 1. cbn zeta.
  Intros_p H.
  cancel (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder m)).
  apply_sepcon_adjoint.
  unfold store_mutex. cbn zeta.
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - dump_pre_spatial. exact H.
Qed.
Lemma count_payload__mutex_fields : forall w l m c,
  (store_mutex w l m |--
  store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) (mutex_recursive_count m) **
    (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) c -*
     store_mutex w l (mutex_runtime_fields m (mutex_value m) c (mutex_holder m) (mutex_original_priority m))))%sac.
Proof.
  intros w l m c.
  unfold store_mutex at 1. cbn zeta.
  Intros_p H.
  cancel (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  unfold store_mutex. cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count
    mutex_holder mutex_original_priority mutex_pending_addrs].
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - dump_pre_spatial. exact H.
Qed.
Lemma count_manager__mutex_fields : forall pre m suf c,
  mutex_manager (pre ++ mutex_runtime_fields m (mutex_value m) c
    (mutex_holder m) (mutex_original_priority m) :: suf) =
  mutex_manager (pre ++ m :: suf).
Proof.
  intros pre m suf c.
  unfold mutex_manager.
  assert (Hids : map mutex_id (pre ++ mutex_runtime_fields m (mutex_value m) c
    (mutex_holder m) (mutex_original_priority m) :: suf) = map mutex_id (pre ++ m :: suf)).
  { rewrite !map_app. reflexivity. }
  rewrite Hids. f_equal. apply map_ext. intros i.
  rewrite !filter_app, !map_app.
  cbn [filter mutex_runtime_fields mutex_id].
  destruct (Z.eqb (mutex_id m mod 16) (Z.of_nat i)); reflexivity.
Qed.
Lemma count_world__mutex_fields : forall sg st pre m suf c,
  os_mutexes st = pre ++ m :: suf ->
  os_world_wf sg st ->
  os_world_wf sg
    (replace_mutexes (pre ++ mutex_runtime_fields m (mutex_value m) c
      (mutex_holder m) (mutex_original_priority m) :: suf) st).
Proof.
  intros sg st pre m suf c Hlist [Hctx Hrecycle Hidle Hnd Hdom].
  assert (Hsched : os_sched_owners
    (replace_mutexes (pre ++ mutex_runtime_fields m (mutex_value m) c
      (mutex_holder m) (mutex_original_priority m) :: suf) st) =
    os_sched_owners st).
  { unfold os_sched_owners, mutex_waiters, replace_mutexes. cbn.
    rewrite Hlist, !map_app. reflexivity. }
  constructor; try assumption.
  - unfold service_slot_wf in *. simpl.
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrecycle as [desc Hd]. exists desc.
    destruct Hd. constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros a Ha.
    unfold service_slot_wf in *. destruct (service_phase a); try assumption.
    destruct Ha as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - rewrite Hsched. exact Hnd.
  - intros task. rewrite Hsched. apply Hdom.
Qed.
Lemma task_frame__mutex_fields : forall sg st ms,
  (task_inv sg st |-- task_inv sg (replace_mutexes ms st))%sac.
Proof.
  intros sg st ms. unfold task_inv.
  Intros_p Htask.
  apply derivable1s_coq_prop_andp_r.
  - match goal with |- (?P |-- ?Q)%sac => change (P |-- P)%sac end. cancel.
  - destruct Htask. constructor; assumption.
Qed.
Lemma pending_payload__mutex_fields : forall w l m,
  (store_mutex w l m |--
    store_dll w (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "pend_list")))
      (map mutex_wait_node (mutex_pending_addrs m)) **
    (store_dll w (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "pend_list")))
      (map mutex_wait_node (mutex_pending_addrs m)) -* store_mutex w l m))%sac.
Proof.
  intros w l m. unfold store_mutex at 1. cbn zeta.
  Intros_p H.
  match goal with |- (_ |-- ?P ** _)%sac => cancel P end.
  apply_sepcon_adjoint. unfold store_mutex. cbn zeta.
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - dump_pre_spatial. exact H.
Qed.
Lemma borrow_os_unchanged__mutex_fields : forall sg st pre m suf B,
  os_mutexes st = pre ++ m :: suf ->
  (forall ptr, (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))) ptr m |--
       B ** (B -* store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))) ptr m))%sac) ->
  (os_inv sg st |-- B ** (B -* os_inv sg st))%sac.
Proof.
  intros sg st pre m suf B Hel Hpayload.
  set (w := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  unfold os_inv at 1. unfold mutex_inv at 1. Intros_p Hwf. Intros_p Hctx.
  rewrite Hel. fold w hd.
  sep_apply_l_atomic (dll_borrow_field__mutex_fields w hd pre m m suf B B eq_refl Hpayload).
  cancel B. apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 B
    (store_dll (store_mutex w) hd (map mutex_link_node (pre ++ m :: suf)))).
  unfold os_inv, mutex_inv. rewrite Hel. fold w hd.
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.
Lemma borrow_os_count__mutex_fields : forall sg st pre m suf c,
  os_mutexes st = pre ++ m :: suf ->
  let field := (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt"))) in
  let new := mutex_runtime_fields m (mutex_value m) c (mutex_holder m) (mutex_original_priority m) in
  (os_inv sg st |-- store_uchar field (mutex_recursive_count m) **
    (store_uchar field c -* os_inv sg (replace_mutexes (pre ++ new :: suf) st)))%sac.
Proof.
  intros sg st pre m suf c Hel. cbn zeta.
  set (w := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  set (f := (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex")) "recursive_cnt")))).
  set (new := mutex_runtime_fields m (mutex_value m) c (mutex_holder m) (mutex_original_priority m)).
  set (st' := replace_mutexes (pre ++ new :: suf) st).
  unfold os_inv at 1. unfold mutex_inv at 1. Intros_p Hwf. Intros_p Hctx.
  rewrite Hel. fold w hd.
  sep_apply_l_atomic (dll_borrow_field__mutex_fields w hd pre m new suf
    (store_uchar f (mutex_recursive_count m)) (store_uchar f c) eq_refl
    (fun ptr => count_payload__mutex_fields w ptr m c)).
  cancel (store_uchar f (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 (store_uchar f c)
    (store_dll (store_mutex w) hd (map mutex_link_node (pre ++ new :: suf)))).
  sep_apply_l_atomic (task_frame__mutex_fields sg st (pre ++ new :: suf)).
  unfold os_inv, mutex_inv.
  cbn [st' replace_mutexes os_tasks os_mutexes os_tick os_delays os_assign os_recycle os_idle
    os_isr os_exstatus os_semaphores os_events os_dataqueues zombie_queue].
  fold w hd.
  change (tick_inv sg st') with (tick_inv sg st).
  change (delay_inv sg st') with (delay_inv sg st).
  change (assign_inv sg st') with (assign_inv sg st).
  change (exstatus_inv sg st') with (exstatus_inv sg st).
  assert (Hm : mutex_manager (os_mutexes st') = mutex_manager (pre ++ m :: suf)).
  { unfold st', new. apply count_manager__mutex_fields. }
  first [rewrite Hm | unfold new; rewrite (count_manager__mutex_fields pre m suf c)].
  split_pure_spatial.
  - sepcon_right_assoc; repeat progress cancel.
    change (task_inv sg st' |-- task_inv sg st')%sac. cancel.
  - split_pures; dump_pre_spatial; try assumption.
    apply (count_world__mutex_fields sg st pre m suf c Hel Hwf).
Qed.
Lemma payload_alignment__mutex_fields w pre m suf x px y py :
  (DLL.dllseg (store_mutex w) x px y py (map mutex_link_node (pre ++ m :: suf)) |--
    “ addr_aligned (mutex_addr m) ALIGN_SIZE ”)%sac.
Proof.
  rewrite map_app.
  change (map mutex_link_node (m :: suf)) with (mutex_link_node m :: map mutex_link_node suf).
  sep_apply_l_atomic (DLL.dllseg_split (store_mutex w) x px y py
     (map mutex_link_node pre) (mutex_link_node m :: map mutex_link_node suf)).
  Intros a b.
  simpl DLL.dllseg at 2. Intros n.
  unfold store_mutex at 1. Intros_p Hpayload.
  dump_pre_spatial. unfold ALIGN_SIZE. tauto.
Qed.
Lemma os_payload_alignment__mutex_fields sg st pre m suf :
  os_mutexes st = pre ++ m :: suf ->
  (os_inv sg st |-- “ addr_aligned (mutex_addr m) ALIGN_SIZE ”)%sac.
Proof.
  intro Hel.
  unfold os_inv, mutex_inv, DLL.store_dll.
  Intros h pt.
  rewrite Hel.
  prop_apply_p (payload_alignment__mutex_fields (pure_suspend_sched_link (task_desc_map (os_tasks st)))
    pre m suf h (mutex_list_head (os_mutex_stable sg)) (mutex_list_head (os_mutex_stable sg)) pt).
  Intros_p Ha. dump_pre_spatial. exact Ha.
Qed.
Lemma distinct_next__mutex_fields : forall u v a b,
  (store_ptr u a ** store_ptr v b |-- “ u <> v ”)%sac.
Proof.
  intros u v a b.
  destruct (Z.eq_dec u v) as [->|H].
  - intros h Hheap. exfalso. exact (dup_store_ptr v a b h Hheap).
  - dump_pre_spatial. exact H.
Qed.
Lemma addr_eval_const__waiting_handover : forall p t,
  CNotation.eval_addr_expr (CNotation.RE_const p t) = p.
Proof.
  intros p t.
  pose proof (proj1 (assign_field_offset_axiom p)) as Hrepr.
  lazymatch type of Hrepr with
  | CNotation.eval_addr_expr ?R = _ =>
      pose proof (StructFieldOffsetAxiom.KTaskCNotation.eval_addr R t) as Hcast
  end.
  rewrite Hrepr in Hcast.
  apply CNotation.eval_addr_expr_congr in Hcast.
  now rewrite Hrepr in Hcast.
Qed.
Lemma dot_addr__waiting_handover : forall l f t,
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field l f)) =
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (CNotation.eval_addr_expr (CNotation.RE_addr_of l)) t) f)).
Proof.
  intros l f t.
  transitivity (CNotation.eval_addr_expr
    (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_addr_of l) f))).
  - apply CNotation.eval_addr_expr_congr.
    apply StructFieldOffsetAxiom.KTaskCNotation.addr_of_arrow_field.
  - symmetry.
    apply CNotation.eval_addr_expr_congr.
    apply CNotation.RE_addr_of_congr.
    apply CNotation.LE_arrow_field_congr; [apply StructFieldOffsetAxiom.KTaskCNotation.eval_addr|reflexivity].
Qed.
Lemma next_address__waiting_handover : forall a,
  addr_aligned a ALIGN_SIZE ->
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) = a + 16.
Proof.
  intros a Ha.
  pose proof (task_descriptor_field_offset_axiom a Ha) as H.
  unfold ktask_descriptor_field_offset_ok in H.
  assert (Hnext : (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const a (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "sched_link"%string) "node_next"%string))) = a + 16) by tauto.
  unfold sched_link_of.
  rewrite (dot_addr__waiting_handover _ "node_next"%string
    (CNotation.FET_alias "SysDoubleLinklistNode"%string)) in Hnext.
  exact Hnext.
Qed.
Lemma sched_link_inv__waiting_handover : forall a b,
  sched_link_of a = sched_link_of b -> a = b.
Proof.
  intros a b H.
  unfold sched_link_of in H.
  rewrite !(dot_addr__waiting_handover _ "sched_link"%string
    (CNotation.FET_alias "TaskDyncSchedMember"%string)) in H.
  apply CNotation.addr_of_arrow_field_inv in H.
  rewrite !addr_eval_const__waiting_handover in H.
  apply CNotation.addr_of_arrow_field_inv in H.
  now rewrite !addr_eval_const__waiting_handover in H.
Qed.
Lemma next_address_inv__waiting_handover : forall a b,
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) =
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of b) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) -> a = b.
Proof.
  intros a b H. apply sched_link_inv__waiting_handover.
  apply CNotation.addr_of_arrow_field_inv in H.
  now rewrite !addr_eval_const__waiting_handover in H.
Qed.
Lemma valid_next_implies_task_alignment__waiting_handover : forall a v,
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string))) # Ptr |-> v |--
    “ addr_aligned a ALIGN_SIZE ”)%sac.
Proof.
  intros a v.
  prop_apply_p (valid_store_ptr
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string)))) v).
  Intros_p Hv.
  set (x := (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string)))) in *.
  assert (Hx : x mod 4 = 0) by exact (proj2 (proj1 Hv)).
  assert (Ha : addr_aligned (x - 16) ALIGN_SIZE).
  { unfold addr_aligned, ALIGN_SIZE.
    replace (x - 16) with (x + (-4) * 4) by lia.
    now rewrite Z.mod_add by lia. }
  pose proof (next_address__waiting_handover (x - 16) Ha) as He.
  replace (x - 16 + 16) with x in He by lia.
  assert (Heq : a = x - 16).
  { apply next_address_inv__waiting_handover.
    change (x = (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of (x - 16)) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string)))).
    symmetry; exact He. }
  dump_pre_spatial. rewrite Heq. exact Ha.
Qed.
Lemma pending_head_extract__waiting_handover : forall T mutex waiter rest,
  (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest)) |--
  EX desc : TaskDescriptorAbs,
    “ T waiter = Some desc ” && “ addr_aligned waiter ALIGN_SIZE ” &&
    (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string)))) # Ptr |-> sched_link_of waiter) **
    wand (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string))))
      (sched_link_of waiter))  (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest))))%sac.
Proof.
  intros T mutex waiter rest.
  unfold DLL.store_dll at 1.
  Intros h pt.
  cbn [map mutex_wait_node DLL.dllseg getData getPtr].
  Intros z.
  subst h.
  change (object_wait_link_of waiter) with (sched_link_of waiter) in *.
  unfold pure_suspend_sched_link, pure_published_slink at 1.
  Intros desc.
  prop_apply_p (valid_next_implies_task_alignment__waiting_handover waiter z).
  Intros_p Hwa.
  rewrite (dot_addr__waiting_handover _ "node_next"%string
    (CNotation.FET_alias "SysDoubleLinklistNode"%string)).
  Exists desc.
  split_pure_spatial.
  2: split_pures; dump_pre_spatial; tauto.
  match goal with
  | |- (_ |-- (?cell ** _))%sac => cancel cell
  end.
  apply_sepcon_adjoint.
  unfold DLL.store_dll.
  Exists (sched_link_of waiter) pt.
  split_pure_spatial.
  2: dump_pre_spatial; tauto.
  cbn [map mutex_wait_node DLL.dllseg getData getPtr].
  Exists z.
  unfold pure_suspend_sched_link, pure_published_slink.
  Exists desc.
  split_pure_spatial.
  - cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; tauto.
Qed.
Lemma pending_head_view__waiting_handover : forall T mutex waiter rest (Q : Assertion),
  (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest)) **
  wand (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest))) Q |--
  EX desc : TaskDescriptorAbs,
    “ T waiter = Some desc ” && “ addr_aligned waiter ALIGN_SIZE ” &&
    (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string)))) # Ptr |-> sched_link_of waiter) **
    wand (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const mutex (CNotation.FET_alias "Mutex"%string)) "pend_list"%string) "node_next"%string))))
      (sched_link_of waiter)) Q)%sac.
Proof.
  intros T mutex waiter rest Q.
  match goal with |- (_ ** ?W |-- _)%sac => set (frame := W) at 1 end.
  sep_apply (pending_head_extract__waiting_handover T mutex waiter rest).
  unfold frame; clear frame.
  Intros desc.
  Exists desc.
  split_pure_spatial.
  - match goal with |- (_ |-- (?cell ** _))%sac => cancel cell end.
    apply_sepcon_adjoint.
    sep_apply_r_atomic (derivable1_wand_elim2
       (DLL.store_dll (pure_suspend_sched_link T) ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map mutex_wait_node (waiter :: rest))) Q).
    match goal with
    | |- (_ |-- (?A ** _))%sac =>
        match goal with
        | |- (?pre |-- _)%sac =>
            match pre with
            | context [wand ?P A] => sep_apply_r_atomic (derivable1_wand_elim2 P A)
            end
        end
    end.
    cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; assumption.
Qed.
Lemma dllseg_payload__waiting_handover : forall {A} (P:addr -> A -> Assertion) l n x px y py,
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
Lemma dll_payload__waiting_handover : forall {A} (P:addr -> A -> Assertion) l n head,
 In n l -> DLL.store_dll P head l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.store_dll P head l).
Proof.
 intros A P l n head Hin. unfold DLL.store_dll at 1. Intros h pt.
 sep_apply_l_atomic (dllseg_payload__waiting_handover P l n h head head pt Hin).
 cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
 sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P h head head pt l)).
 unfold DLL.store_dll. Exists h pt. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; tauto].
Qed.
Lemma payload_pending_mutex__waiting_handover : forall wait link (m : MutexAbs),
  store_mutex wait link m |--
  DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map sched_link_node (mutex_pending_addrs m)) **
  (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    (map sched_link_node (mutex_pending_addrs m)) -* store_mutex wait link m).
Proof.
 intros wait link m.
 unfold store_mutex at 1. Intros.
 change (map mutex_wait_node (mutex_pending_addrs m))
   with (map sched_link_node (mutex_pending_addrs m)).
 change ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) with ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))).
 cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) (map sched_link_node (mutex_pending_addrs m))).
 apply_sepcon_adjoint.
 unfold store_mutex.
 change (map mutex_wait_node (mutex_pending_addrs m))
   with (map sched_link_node (mutex_pending_addrs m)).
 change ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) with ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma payload_pending_semaphore__waiting_handover : forall wait link (s : SemaphoreAbs),
  store_semaphore wait link s |--
  DLL.store_dll wait (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))
    (map sched_link_node (semaphore_pending_addrs s)) **
  (DLL.store_dll wait (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))
    (map sched_link_node (semaphore_pending_addrs s)) -* store_semaphore wait link s).
Proof.
 intros wait link s.
 unfold store_semaphore at 1. Intros.
 change (map semaphore_wait_node (semaphore_pending_addrs s))
   with (map sched_link_node (semaphore_pending_addrs s)).
 change ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) with (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))).
 cancel (DLL.store_dll wait (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) (map sched_link_node (semaphore_pending_addrs s))).
 apply_sepcon_adjoint.
 unfold store_semaphore.
 change (map semaphore_wait_node (semaphore_pending_addrs s))
   with (map sched_link_node (semaphore_pending_addrs s)).
 change ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) with (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma payload_pending_event__waiting_handover : forall wait link (e : EventAbs),
  store_event wait link e |--
  DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))
    (map sched_link_node (event_pending_addrs e)) **
  (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))
    (map sched_link_node (event_pending_addrs e)) -* store_event wait link e).
Proof.
 intros wait link e.
 unfold store_event at 1. Intros.
 change (map event_wait_node (event_pending_addrs e))
   with (map sched_link_node (event_pending_addrs e)).
 change ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) with ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))).
 cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) (map sched_link_node (event_pending_addrs e))).
 apply_sepcon_adjoint.
 unfold store_event.
 change (map event_wait_node (event_pending_addrs e))
   with (map sched_link_node (event_pending_addrs e)).
 change ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) with ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))).
 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.
Lemma nodup_map_injective__waiting_handover : forall A B (f : A -> B) l,
 NoDup (map f l) ->
 forall a b, In a l -> In b l -> f a = f b -> a = b.
Proof.
 intros A B f l. induction l as [|x l IH]; intros Hnd a b Ha Hb Heq; [contradiction|].
 inversion Hnd as [|? ? Hnot Htail]; subst.
 destruct Ha as [<-|Ha], Hb as [<-|Hb]; auto.
 - exfalso. apply Hnot. rewrite Heq. now apply in_map.
 - exfalso. apply Hnot. rewrite <- Heq. now apply in_map.
Qed.
Lemma pending_head_conflict__waiting_handover : forall wait head left right,
  DLL.store_dll wait head (map sched_link_node left) **
  DLL.store_dll wait head (map sched_link_node right) |-- “ False ”.
Proof.
  intros. unfold DLL.store_dll. Intros h1 pt1 h2 pt2.
  prop_apply_p (dup_store_ptr (&(head # "SysDoubleLinklistNode" ->ₛ "node_prev")) pt1 pt2).
  Intros_p Hfalse. contradiction.
Qed.
Lemma sem_payload_conflict__waiting_handover : forall wait l1 l2 s1 s2,
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s1) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) =
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s2) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) ->
  store_semaphore wait l1 s1 ** store_semaphore wait l2 s2 |-- “ False ”.
Proof.
  intros wait l1 l2 s1 s2 H.
  sep_apply_l_atomic (payload_pending_semaphore__waiting_handover wait l1 s1).
  sep_apply_l_atomic (payload_pending_semaphore__waiting_handover wait l2 s2).
  rewrite <- H. prop_apply_p (pending_head_conflict__waiting_handover wait
    (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s1) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) (semaphore_pending_addrs s1)
    (semaphore_pending_addrs s2)).
  Intros_p Hfalse. contradiction.
Qed.
Lemma sem_seg_head_conflict__waiting_handover : forall wait ss x px y py link s,
  In (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))
    (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr obj) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) ss) ->
  store_semaphore wait link s **
  DLL.dllseg (store_semaphore wait) x px y py (map semaphore_link_node ss)
  |-- “ False ”.
Proof.
  intros wait ss x px y py link s Hin.
  apply in_map_iff in Hin. destruct Hin as [other [Hhead Hin]].
  sep_apply_l_atomic (dllseg_payload__waiting_handover (store_semaphore wait)
    (map semaphore_link_node ss) (semaphore_link_node other) x px y py
    (in_map semaphore_link_node _ _ Hin)).
  prop_apply_p (sem_payload_conflict__waiting_handover wait link
    (getPtr (semaphore_link_node other)) s other (eq_sym Hhead)).
  Intros_p Hfalse. contradiction.
Qed.
Lemma sem_seg_heads_nodup__waiting_handover : forall wait ss x px y py,
  DLL.dllseg (store_semaphore wait) x px y py (map semaphore_link_node ss) |--
  “ NoDup (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr obj) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) ss) ”.
Proof.
  intros wait ss. induction ss as [|a ss IH]; intros x px y py.
  - cbn [map DLL.dllseg]. Intros. dump_pre_spatial. constructor.
  - cbn [map DLL.dllseg]. Intros z. subst x.
    fold (DLL.dllseg (store_semaphore wait) z
      (getPtr (semaphore_link_node a)) y py (map semaphore_link_node ss)).
    change (getData (semaphore_link_node a)) with a.
    prop_apply_p (IH z (getPtr (semaphore_link_node a)) y py).
    Intros_p Hnd.
    destruct (in_dec Z.eq_dec (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr a) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))
      (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr obj) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) ss)) as [Hin|Hnot].
    + prop_apply_p (sem_seg_head_conflict__waiting_handover wait ss z
        (getPtr (semaphore_link_node a)) y py (getPtr (semaphore_link_node a)) a Hin).
      Intros_p Hfalse. contradiction.
    + dump_pre_spatial. constructor; assumption.
Qed.
Lemma sem_heads_nodup__waiting_handover : forall sg st,
  os_inv sg st |-- “ NoDup (map
    (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr obj) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) st.(os_semaphores)) ”.
Proof.
  intros sg st. unfold os_inv, semaphore_inv. Intros.
  unfold DLL.store_dll at 1. Intros h pt.
  prop_apply_p (sem_seg_heads_nodup__waiting_handover
    (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
    st.(os_semaphores) h sg.(os_semaphore_stable).(semaphore_list_head)
    sg.(os_semaphore_stable).(semaphore_list_head) pt).
  Intros_p Hnd. dump_pre_spatial. exact Hnd.
Qed.
Lemma pending_head_same_conflict__waiting_handover : forall wait head1 head2 left right,
  head1 = head2 ->
  DLL.store_dll wait head1 (map sched_link_node left) **
  DLL.store_dll wait head2 (map sched_link_node right) |-- “ False ”.
Proof. intros wait h1 h2 left right <-. apply pending_head_conflict__waiting_handover. Qed.
Lemma sem_mutex_head_distinct__waiting_handover : forall sg st s m,
  In s st.(os_semaphores) -> In m st.(os_mutexes) ->
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) =
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))) ->
  os_inv sg st |-- “ False ”.
Proof.
  intros sg st s m HS HM Haddr.
  set (wait := pure_suspend_sched_link st.(os_tasks).(task_desc_map)).
  unfold os_inv, semaphore_inv, mutex_inv. fold wait. Intros.
  sep_apply_l_atomic (dll_payload__waiting_handover (store_semaphore wait)
    (map semaphore_link_node st.(os_semaphores)) (semaphore_link_node s)
    sg.(os_semaphore_stable).(semaphore_list_head) (in_map semaphore_link_node _ _ HS)).
  sep_apply_l_atomic (dll_payload__waiting_handover (store_mutex wait)
    (map mutex_link_node st.(os_mutexes)) (mutex_link_node m)
    sg.(os_mutex_stable).(mutex_list_head) (in_map mutex_link_node _ _ HM)).
  change (getData (semaphore_link_node s)) with s.
  sepcon_right_assoc.
  rewrite (payload_pending_semaphore__waiting_handover wait
    (getPtr (semaphore_link_node s)) s) at 1.
  change (getData (mutex_link_node m)) with m.
  sepcon_right_assoc.
  rewrite (payload_pending_mutex__waiting_handover wait
    (getPtr (mutex_link_node m)) m) at 1.
  prop_apply_p (pending_head_same_conflict__waiting_handover wait (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
    s.(semaphore_pending_addrs) m.(mutex_pending_addrs) Haddr).
  Intros_p Hfalse. contradiction.
Qed.
Lemma sem_event_head_distinct__waiting_handover : forall sg st s e,
  In s st.(os_semaphores) -> In e st.(os_events) ->
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) =
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string))) ->
  os_inv sg st |-- “ False ”.
Proof.
  intros sg st s e HS HE Haddr.
  set (wait := pure_suspend_sched_link st.(os_tasks).(task_desc_map)).
  unfold os_inv, semaphore_inv, event_inv. fold wait. Intros.
  sep_apply_l_atomic (dll_payload__waiting_handover (store_semaphore wait)
    (map semaphore_link_node st.(os_semaphores)) (semaphore_link_node s)
    sg.(os_semaphore_stable).(semaphore_list_head) (in_map semaphore_link_node _ _ HS)).
  sep_apply_l_atomic (dll_payload__waiting_handover (store_event wait)
    (map event_link_node st.(os_events)) (event_link_node e)
    sg.(os_event_stable).(event_list_head) (in_map event_link_node _ _ HE)).
  change (getData (semaphore_link_node s)) with s.
  sepcon_right_assoc.
  rewrite (payload_pending_semaphore__waiting_handover wait
    (getPtr (semaphore_link_node s)) s) at 1.
  change (getData (event_link_node e)) with e.
  sepcon_right_assoc.
  rewrite (payload_pending_event__waiting_handover wait
    (getPtr (event_link_node e)) e) at 1.
  prop_apply_p (pending_head_same_conflict__waiting_handover wait (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))
    s.(semaphore_pending_addrs) e.(event_pending_addrs) Haddr).
  Intros_p Hfalse. contradiction.
Qed.
Lemma sem_head_owner__waiting_handover : forall sg st s,
  In s st.(os_semaphores) ->
  os_inv sg st |--
    “ forall waiting, linklist_pending_nodes
         (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) st waiting ->
         waiting = s.(semaphore_pending_addrs) ”.
Proof.
  intros sg st s HS.
  unfold derivable1. intros h Hh.
  change (forall waiting, linklist_pending_nodes
    (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr s) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))) st waiting ->
    waiting = semaphore_pending_addrs s).
  intros waiting H.
  destruct H as [[s' [HS' [HA Hw]]]|[[m [HM [HA Hw]]]|[e [HE [HA Hw]]]]].
  - pose proof (sem_heads_nodup__waiting_handover sg st h Hh) as Hnd.
    change (NoDup (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr obj) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))
      (os_semaphores st))) in Hnd.
    assert (s' = s).
    { eapply (nodup_map_injective__waiting_handover _ _
        (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (semaphore_addr obj) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))))); eauto. }
    now subst s'.
  - exfalso. exact (sem_mutex_head_distinct__waiting_handover sg st s m HS HM HA h Hh).
  - exfalso. exact (sem_event_head_distinct__waiting_handover sg st s e HS HE HA h Hh).
Qed.
Lemma os_world_extract__waiting_handover : forall sg st, os_inv sg st |-- “ os_world_wf sg st ”.
Proof. intros. unfold os_inv. Intros_p H. dump_pre_spatial. exact H. Qed.
Lemma same_pending_values__waiting_handover left right :
  map sched_link_node left = map sched_link_node right -> left = right.
Proof.
  intro H. apply (f_equal (map (@getData addr))) in H. rewrite !map_map in H.
  change (map (fun x : addr => x) left = map (fun x : addr => x) right) in H.
  now rewrite !map_id in H.
Qed.
Lemma mutex_payload_conflict__waiting_handover : forall wait l1 l2 s1 s2,
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr s1) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) =
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr s2) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) ->
  store_mutex wait l1 s1 ** store_mutex wait l2 s2 |-- “ False ”.
Proof.
  intros wait l1 l2 s1 s2 H.
  sep_apply_l_atomic (payload_pending_mutex__waiting_handover wait l1 s1).
  sep_apply_l_atomic (payload_pending_mutex__waiting_handover wait l2 s2).
  rewrite <- H. prop_apply_p (pending_head_conflict__waiting_handover wait
    (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr s1) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))) (mutex_pending_addrs s1)
    (mutex_pending_addrs s2)).
  Intros_p Hfalse. contradiction.
Qed.
Lemma mutex_seg_head_conflict__waiting_handover : forall wait ss x px y py link s,
  In (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr s) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))))
    (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr obj) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))) ss) ->
  store_mutex wait link s **
  DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ss)
  |-- “ False ”.
Proof.
  intros wait ss x px y py link s Hin.
  apply in_map_iff in Hin. destruct Hin as [other [Hhead Hin]].
  sep_apply_l_atomic (dllseg_payload__waiting_handover (store_mutex wait)
    (map mutex_link_node ss) (mutex_link_node other) x px y py
    (in_map mutex_link_node _ _ Hin)).
  prop_apply_p (mutex_payload_conflict__waiting_handover wait link
    (getPtr (mutex_link_node other)) s other (eq_sym Hhead)).
  Intros_p Hfalse. contradiction.
Qed.
Lemma mutex_seg_heads_nodup__waiting_handover : forall wait ss x px y py,
  DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ss) |--
  “ NoDup (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr obj) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))) ss) ”.
Proof.
  intros wait ss. induction ss as [|a ss IH]; intros x px y py.
  - cbn [map DLL.dllseg]. Intros. dump_pre_spatial. constructor.
  - cbn [map DLL.dllseg]. Intros z. subst x.
    fold (DLL.dllseg (store_mutex wait) z
      (getPtr (mutex_link_node a)) y py (map mutex_link_node ss)).
    change (getData (mutex_link_node a)) with a.
    prop_apply_p (IH z (getPtr (mutex_link_node a)) y py).
    Intros_p Hnd.
    destruct (in_dec Z.eq_dec (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))))
      (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr obj) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))) ss)) as [Hin|Hnot].
    + prop_apply_p (mutex_seg_head_conflict__waiting_handover wait ss z
        (getPtr (mutex_link_node a)) y py (getPtr (mutex_link_node a)) a Hin).
      Intros_p Hfalse. contradiction.
    + dump_pre_spatial. constructor; assumption.
Qed.
Lemma mutex_heads_nodup__waiting_handover : forall sg st,
  os_inv sg st |-- “ NoDup (map
    (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr obj) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))) st.(os_mutexes)) ”.
Proof.
  intros sg st. unfold os_inv, mutex_inv. Intros.
  unfold DLL.store_dll at 1. Intros h pt.
  prop_apply_p (mutex_seg_heads_nodup__waiting_handover
    (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
    st.(os_mutexes) h sg.(os_mutex_stable).(mutex_list_head)
    sg.(os_mutex_stable).(mutex_list_head) pt).
  Intros_p Hnd. dump_pre_spatial. exact Hnd.
Qed.
Lemma event_payload_conflict__waiting_handover : forall wait l1 l2 s1 s2,
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr s1) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) =
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr s2) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) ->
  store_event wait l1 s1 ** store_event wait l2 s2 |-- “ False ”.
Proof.
  intros wait l1 l2 s1 s2 H.
  sep_apply_l_atomic (payload_pending_event__waiting_handover wait l1 s1).
  sep_apply_l_atomic (payload_pending_event__waiting_handover wait l2 s2).
  rewrite <- H. prop_apply_p (pending_head_conflict__waiting_handover wait
    (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr s1) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))) (event_pending_addrs s1)
    (event_pending_addrs s2)).
  Intros_p Hfalse. contradiction.
Qed.
Lemma event_seg_head_conflict__waiting_handover : forall wait ss x px y py link s,
  In (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr s) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))))
    (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr obj) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))) ss) ->
  store_event wait link s **
  DLL.dllseg (store_event wait) x px y py (map event_link_node ss)
  |-- “ False ”.
Proof.
  intros wait ss x px y py link s Hin.
  apply in_map_iff in Hin. destruct Hin as [other [Hhead Hin]].
  sep_apply_l_atomic (dllseg_payload__waiting_handover (store_event wait)
    (map event_link_node ss) (event_link_node other) x px y py
    (in_map event_link_node _ _ Hin)).
  prop_apply_p (event_payload_conflict__waiting_handover wait link
    (getPtr (event_link_node other)) s other (eq_sym Hhead)).
  Intros_p Hfalse. contradiction.
Qed.
Lemma event_seg_heads_nodup__waiting_handover : forall wait ss x px y py,
  DLL.dllseg (store_event wait) x px y py (map event_link_node ss) |--
  “ NoDup (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr obj) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))) ss) ”.
Proof.
  intros wait ss. induction ss as [|a ss IH]; intros x px y py.
  - cbn [map DLL.dllseg]. Intros. dump_pre_spatial. constructor.
  - cbn [map DLL.dllseg]. Intros z. subst x.
    fold (DLL.dllseg (store_event wait) z
      (getPtr (event_link_node a)) y py (map event_link_node ss)).
    change (getData (event_link_node a)) with a.
    prop_apply_p (IH z (getPtr (event_link_node a)) y py).
    Intros_p Hnd.
    destruct (in_dec Z.eq_dec (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr a) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))))
      (map (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr obj) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))) ss)) as [Hin|Hnot].
    + prop_apply_p (event_seg_head_conflict__waiting_handover wait ss z
        (getPtr (event_link_node a)) y py (getPtr (event_link_node a)) a Hin).
      Intros_p Hfalse. contradiction.
    + dump_pre_spatial. constructor; assumption.
Qed.
Lemma event_heads_nodup__waiting_handover : forall sg st,
  os_inv sg st |-- “ NoDup (map
    (fun obj => ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr obj) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))) st.(os_events)) ”.
Proof.
  intros sg st. unfold os_inv, event_inv. Intros.
  unfold DLL.store_dll at 1. Intros h pt.
  prop_apply_p (event_seg_heads_nodup__waiting_handover
    (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
    st.(os_events) h sg.(os_event_stable).(event_list_head)
    sg.(os_event_stable).(event_list_head) pt).
  Intros_p Hnd. dump_pre_spatial. exact Hnd.
Qed.
Lemma mutex_event_head_distinct__waiting_handover : forall sg st s e,
  In s st.(os_mutexes) -> In e st.(os_events) ->
  ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr s) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) =
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string))) ->
  os_inv sg st |-- “ False ”.
Proof.
  intros sg st s e HS HE Haddr.
  set (wait := pure_suspend_sched_link st.(os_tasks).(task_desc_map)).
  unfold os_inv, mutex_inv, event_inv. fold wait. Intros.
  sep_apply_l_atomic (dll_payload__waiting_handover (store_mutex wait)
    (map mutex_link_node st.(os_mutexes)) (mutex_link_node s)
    sg.(os_mutex_stable).(mutex_list_head) (in_map mutex_link_node _ _ HS)).
  sep_apply_l_atomic (dll_payload__waiting_handover (store_event wait)
    (map event_link_node st.(os_events)) (event_link_node e)
    sg.(os_event_stable).(event_list_head) (in_map event_link_node _ _ HE)).
  change (getData (mutex_link_node s)) with s.
  sepcon_right_assoc.
  rewrite (payload_pending_mutex__waiting_handover wait
    (getPtr (mutex_link_node s)) s) at 1.
  change (getData (event_link_node e)) with e.
  sepcon_right_assoc.
  rewrite (payload_pending_event__waiting_handover wait
    (getPtr (event_link_node e)) e) at 1.
  prop_apply_p (pending_head_same_conflict__waiting_handover wait (( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr s) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))))
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr e) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))
    s.(mutex_pending_addrs) e.(event_pending_addrs) Haddr).
  Intros_p Hfalse. contradiction.
Qed.
Lemma release_pending_unique__waiting_handover : forall sg st head left,
  linklist_pending_nodes head st left ->
  os_inv sg st |-- “ forall right, linklist_pending_nodes head st right -> right = left ”.
Proof.
  intros sg st head left Hl.
  unfold derivable1. intros mem Hmem.
  change (forall right, linklist_pending_nodes head st right -> right = left).
  intros right Hr.
  destruct Hl as [[s [Hs [Ha Hl]]]|[[m [Hm [Ha Hl]]]|[e [He [Ha Hl]]]]];
    subst head left.
  - exact (sem_head_owner__waiting_handover sg st s Hs mem Hmem right Hr).
  - destruct Hr as [[s [Hs [Ha Hr]]]|[[m' [Hm' [Ha Hr]]]|[e [He [Ha Hr]]]]].
    + exfalso. exact (sem_mutex_head_distinct__waiting_handover sg st s m Hs Hm (eq_sym Ha) mem Hmem).
    + pose proof (mutex_heads_nodup__waiting_handover sg st mem Hmem) as Hnd.
      change (NoDup (map (fun obj => (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr obj) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) (os_mutexes st))) in Hnd.
      assert (m' = m).
      { eapply (nodup_map_injective__waiting_handover _ _
          (fun obj => (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr obj) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))); eauto. }
      now subst m'.
    + exfalso. exact (mutex_event_head_distinct__waiting_handover sg st m e Hm He Ha mem Hmem).
  - destruct Hr as [[s [Hs [Ha Hr]]]|[[m [Hm [Ha Hr]]]|[e' [He' [Ha Hr]]]]].
    + exfalso. exact (sem_event_head_distinct__waiting_handover sg st s e Hs He (eq_sym Ha) mem Hmem).
    + exfalso. exact (mutex_event_head_distinct__waiting_handover sg st m e Hm He (eq_sym Ha) mem Hmem).
    + pose proof (event_heads_nodup__waiting_handover sg st mem Hmem) as Hnd.
      change (NoDup (map (fun obj => (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr obj) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) (os_events st))) in Hnd.
      assert (e' = e).
      { eapply (nodup_map_injective__waiting_handover _ _
          (fun obj => (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (event_addr obj) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))); eauto. }
      now subst e'.
Qed.
Lemma task_prio_cell__waiting_handover : forall task desc,
  let P := store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) (tsmCurPrio (tdSchedMember desc)) in
  (store_published_task task desc |--
    P ** wand P (store_published_task task desc))%sac.
Proof.
  intros task desc; cbv zeta.
  unfold store_published_task at 1.
  Intros.
  unfold store_task_descriptor at 1.
  Intros.
  unfold store_task_sched_member at 1.
  Intros task0.
  assert (Heq : task0 = task).
  { apply sched_link_inv__waiting_handover. symmetry. assumption. }
  subst task0.
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) (tsmCurPrio (tdSchedMember desc))).
  apply_sepcon_adjoint.
  unfold store_published_task, store_task_descriptor, store_task_sched_member.
  Exists task.
  split_pure_spatial.
  - cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; tauto.
Qed.
Lemma task_prio_map__waiting_handover : forall T task desc,
  T task = Some desc ->
  let P := store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) (tsmCurPrio (tdSchedMember desc)) in
  (store_map store_published_task T |--
    P ** wand P (store_map store_published_task T))%sac.
Proof.
  intros T task desc Hlookup; cbv zeta.
  match goal with
  | |- (_ |-- _ ** ?W)%sac => set (ret := W) at 1
  end.
  sep_apply (store_map_split store_published_task task desc T Hlookup).
  pose proof (task_prio_cell__waiting_handover task desc) as Hcell.
  cbv zeta in Hcell.
  sep_apply Hcell.
  unfold ret; clear ret.
  match goal with |- (_ |-- (?P ** _))%sac => cancel P end.
  apply_sepcon_adjoint.
  sep_apply_r_atomic (store_map_merge store_published_task task desc T Hlookup).
  match goal with
  | |- (?pre |-- _)%sac =>
      match pre with
      | context [wand ?P (store_published_task task desc)] =>
          sep_apply_r_atomic (derivable1_wand_elim2 P (store_published_task task desc))
      end
  end.
  cbn [poly_store]; sepcon_assoc_change; cancel.
Qed.
Lemma handover_manager__waiting_handover : forall prefix m tail c h q,
  mutex_manager (prefix ++ mutex_runtime_fields m (mutex_value m) c h q :: tail) =
  mutex_manager (prefix ++ m :: tail).
Proof.
  intros. unfold mutex_manager. rewrite !map_app. cbn [map mutex_runtime_fields mutex_id].
  f_equal. apply map_ext. intro i.
  rewrite !filter_app, !map_app.
  cbn [filter mutex_runtime_fields mutex_id].
  destruct (Z.eqb (mutex_id m mod 16) (Z.of_nat i)); reflexivity.
Qed.
Lemma handover_world__waiting_handover : forall sg st prefix m tail c h q,
  os_world_wf sg (replace_mutexes (prefix ++ m :: tail) st) ->
  os_world_wf sg
    (replace_mutexes (prefix ++ mutex_runtime_fields m (mutex_value m) c h q :: tail) st).
Proof.
  intros sg st prefix m tail c h q [Hc Hr Hi Hnd Hd].
  assert (Hown : os_sched_owners
      (replace_mutexes (prefix ++ mutex_runtime_fields m (mutex_value m) c h q :: tail) st) =
    os_sched_owners (replace_mutexes (prefix ++ m :: tail) st)).
  { unfold os_sched_owners, mutex_waiters.
    cbn [replace_mutexes os_mutexes os_assign os_tasks zombie_queue os_semaphores os_events].
    rewrite !map_app. reflexivity. }
  constructor.
  - exact Hc.
  - unfold service_slot_wf in *. cbn [replace_mutexes os_recycle] in *.
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hr as [desc Hdsc]. exists desc. destruct Hdsc; constructor; assumption.
  - eapply Forall_impl; [|exact Hi].
    intros a Ha. unfold service_slot_wf in *.
    destruct (service_phase a); try assumption.
    destruct Ha as [desc Hdsc]. exists desc. destruct Hdsc; constructor; assumption.
  - now rewrite Hown.
  - intro a. rewrite Hown. apply Hd.
Qed.
Lemma handover_task_world__waiting_handover : forall st before after,
  task_world_wf (replace_mutexes before st) ->
  task_world_wf (replace_mutexes after st).
Proof. intros st before after H; destruct H; constructor; assumption. Qed.
Lemma handover_waiter_present__waiting_handover : forall sg st prefix m tail target rest,
  mutex_pending_addrs m = target :: rest ->
  os_world_wf sg (replace_mutexes (prefix ++ m :: tail) st) ->
  task_desc_map (os_tasks st) target <> None.
Proof.
  intros sg st prefix m tail target rest Hp Hw.
  apply (proj1 (os_wf_sched_domain _ _ Hw target)).
  unfold os_sched_owners.
  cbn [replace_mutexes os_mutexes os_assign os_tasks zombie_queue os_semaphores os_events].
  do 4 (apply in_or_app; right).
  apply in_or_app; left.
  unfold mutex_waiters.
  rewrite map_app, concat_app. apply in_or_app; right.
  cbn [map List.concat]. rewrite Hp. simpl; auto.
Qed.
Lemma fields_seg__waiting_handover : forall wait prefix m tail c h q x px y py,
  let F := fun a =>
    (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count a))%sac in
  let f := fun a => mutex_runtime_fields a (mutex_value a) c h q in
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node (prefix ++ m :: tail)) |--
   F m ** wand (F (f m))
     (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node (prefix ++ f m :: tail))))%sac.
Proof.
  intros wait prefix. induction prefix as [|n ns IH];
    intros m tail c h q x px y py.
  - cbn [app map DLL.dllseg mutex_runtime_fields mutex_link_node mutex_addr getPtr getData].
    Intros z. subst x.
    unfold store_mutex at 1.
    Intros_p Hm.
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count m)).
    apply_sepcon_adjoint.
    Exists z.
    unfold store_mutex.
    split_pure_spatial.
    + cbn [poly_store mutex_runtime_fields mutex_addr mutex_value mutex_holder mutex_recursive_count mutex_original_priority mutex_pending_addrs]; sepcon_assoc_change; cancel.
    + split_pures; dump_pre_spatial; tauto.
  - cbn [app map DLL.dllseg mutex_link_node getPtr getData].
    Intros z. subst x.
    fold (DLL.dllseg (store_mutex wait) z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py (map mutex_link_node (ns ++ m :: tail))).
    pose proof (IH m tail c h q z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py) as Hcells.
    cbv zeta in Hcells.
    sep_apply Hcells.
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count m)).
    apply_sepcon_adjoint.
    Exists z.
    split_pure_spatial.
    + fold (DLL.dllseg (store_mutex wait) z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py (map mutex_link_node (ns ++ mutex_runtime_fields m (mutex_value m) c h q :: tail))).
      match goal with
      | |- (?pre |-- _)%sac =>
          match pre with
          | context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
          end
      end.
      cbn [poly_store]; sepcon_assoc_change; cancel.
    + dump_pre_spatial; reflexivity.
Qed.
Lemma fields_dll__waiting_handover : forall wait prefix m tail c h q head,
  let F := fun a =>
    (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count a))%sac in
  let f := fun a => mutex_runtime_fields a (mutex_value a) c h q in
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node (prefix ++ m :: tail)) |--
   F m ** wand (F (f m))
     (DLL.store_dll (store_mutex wait) head (map mutex_link_node (prefix ++ f m :: tail))))%sac.
Proof.
  intros wait prefix m tail c h q head.
  cbv zeta.
  unfold DLL.store_dll at 1.
  Intros first last.
  pose proof (fields_seg__waiting_handover wait prefix m tail c h q first head head last) as Hcells.
  cbv zeta in Hcells.
  sep_apply Hcells.
  cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count m)).
  apply_sepcon_adjoint.
  unfold DLL.store_dll.
  Exists first last.
  split_pure_spatial.
  - match goal with
  | |- (?pre |-- _)%sac => match pre with
       | context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
       end
  end.
    cbn [poly_store]; sepcon_assoc_change; cancel.
  - dump_pre_spatial.
    match goal with
    | H : _ /\ _ /\ _ /\ _ |- _ =>
        destruct H as [Ha [Hb [Hc Hnz]]]
    end.
    repeat split; try assumption.
    rewrite !map_app in *. cbn [map] in *.
    apply Forall_app in Hnz as [Hprefix Htail].
    apply Forall_app. split; [exact Hprefix|].
    inversion Htail; constructor; assumption.
Qed.
Lemma triple_manager__empty_payload pre m tail v h q :
  mutex_manager (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) =
  mutex_manager (pre ++ m :: tail).
Proof.
  unfold mutex_manager. f_equal.
  - rewrite !map_app. reflexivity.
  - apply map_ext. intro k.
    rewrite !filter_app, !map_app.
    cbn [filter mutex_runtime_fields mutex_id].
    destruct (Z.eqb (mutex_id m mod 16) (Z.of_nat k)); reflexivity.
Qed.
Lemma triple_os_wf__empty_payload sg st pre m tail v h q :
  os_mutexes st = pre ++ m :: tail ->
  os_world_wf sg st ->
  os_world_wf sg (replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st).
Proof.
  intros Hlist H.
  set (updated := replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st).
  assert (Howners : os_sched_owners updated = os_sched_owners st).
  { unfold updated, os_sched_owners, replace_mutexes, mutex_waiters.
    cbn [os_tasks os_assign zombie_queue os_semaphores os_events os_mutexes].
    rewrite Hlist, !map_app. reflexivity. }
  destruct H as [Hctx Hrec Hidle Hdup Hdom].
  constructor; try assumption.
  - unfold service_slot_wf in *. cbn [updated replace_mutexes os_recycle].
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrec as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros x Hx.
    unfold service_slot_wf in *. destruct (service_phase x); try assumption.
    destruct Hx as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - now rewrite Howners.
  - intro t. rewrite Howners. apply Hdom.
Qed.
Lemma triple_nonzero__empty_payload pre m tail v h q :
  DLL.dll_nodes_nonzero (map mutex_link_node (pre ++ m :: tail)) ->
  DLL.dll_nodes_nonzero (map mutex_link_node
    (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail)).
Proof.
  unfold DLL.dll_nodes_nonzero.
  rewrite !map_app, !Forall_app.
  cbn [map]. intros [Hpre Htail]. split; [exact Hpre|].
  inversion Htail as [|? ? Hfirst Hrest]; constructor; assumption.
Qed.
Lemma triple_dllseg__empty_payload wait pre m tail v h q x px y py :
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node (pre ++ m :: tail)) |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
      store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
      store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (DLL.dllseg (store_mutex wait) x px y py
      (map mutex_link_node
        (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail))))%sac.
Proof.
  revert x px y py.
  induction pre as [|a pre IH]; intros x px y py.
  - cbn [app]. cbn [map DLL.dllseg mutex_link_node getPtr getData]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail)).
    unfold store_mutex at 1. Intros_p Hpayload.
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    apply_sepcon_adjoint.
    Exists z. unfold store_mutex.
    cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count mutex_holder
      mutex_original_priority mutex_pending_addrs].
    split_pure_spatial.
    + idtac.
      fold (store_mutex wait).
      fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail)).
      sepcon_right_assoc; cancel.
      change (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail) |--
              DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node tail))%sac.
      cancel.
    + split_pures; dump_pre_spatial; tauto.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData app]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node (pre ++ m :: tail))).
    sep_apply_l_atomic (IH z x y py).
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    apply_sepcon_adjoint.
    Exists z. split_pure_spatial.
    + fold (DLL.dllseg (store_mutex wait) z x y py
        (map mutex_link_node
          (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail))).
      sep_apply_r_atomic (derivable1_wand_elim2
        (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
          store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
          store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
        (DLL.dllseg (store_mutex wait) z x y py
          (map mutex_link_node
            (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail)))).
      sepcon_right_assoc; cancel.
    + split_pures; dump_pre_spatial; assumption.
Qed.
Lemma triple_os_borrow__empty_payload sg st pre m tail v h q :
  os_mutexes st = pre ++ m :: tail ->
  (os_inv sg st |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
     store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (os_inv sg (replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st)))%sac.
Proof.
  intro Hlist.
  unfold os_inv at 1. Intros_p Hwf.
  unfold mutex_inv at 1. Intros_p Hctx.
  unfold DLL.store_dll at 1. Intros nh pt.
  set (wait := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  rewrite Hlist.
  sep_apply_l_atomic (triple_dllseg__empty_payload wait pre m tail v h q nh hd hd pt).
  cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
  cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
  apply_sepcon_adjoint.
  unfold os_inv, mutex_inv.
  cbn [mutex_runtime_write replace_mutexes os_mutexes os_tasks os_events
       os_semaphores os_dataqueues os_tick os_assign os_delays zombie_queue
       os_recycle os_idle os_isr os_exstatus].
  rewrite (triple_manager__empty_payload pre m tail v h q).
  unfold DLL.store_dll at 1.
  Exists nh pt.
  split_pure_spatial.
  - fold wait hd. sepcon_right_assoc. sep_apply_r_atomic (derivable1_wand_elim2
      (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
       store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
       store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
      (DLL.dllseg (store_mutex wait) nh hd hd pt
        (map mutex_link_node (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail)))).
    set (updated := replace_mutexes (pre ++ mutex_runtime_fields m v (mutex_recursive_count m) h q :: tail) st).
    change (tick_inv sg updated) with (tick_inv sg st).
    change (delay_inv sg updated) with (delay_inv sg st).
    change (assign_inv sg updated) with (assign_inv sg st).
    change (exstatus_inv sg updated) with (exstatus_inv sg st).
    unfold task_inv.
    Intros_p Htask.
    split_pure_spatial.
    + cbn [updated mutex_runtime_write replace_mutexes os_tasks].
      sepcon_right_assoc; cancel.
    + split_pures; dump_pre_spatial.
      destruct Htask. constructor; assumption.
  - split_pures; dump_pre_spatial;
    try assumption; try solve [apply triple_os_wf__empty_payload; assumption];
    destruct H as [Hhd [Hpt [Hnh Hnon]]].
    split; [exact Hhd|]. split; [exact Hpt|]. split; [exact Hnh|].
    apply triple_nonzero__empty_payload. now rewrite <- Hlist.
Qed.
