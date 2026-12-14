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

From Coq Require Import Logic.Classical_Prop Logic.Classical_Pred_Type Logic.FunctionalExtensionality.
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
