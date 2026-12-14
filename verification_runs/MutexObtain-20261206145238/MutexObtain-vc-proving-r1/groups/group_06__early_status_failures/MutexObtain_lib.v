From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
From SimpleC.SL Require Import Mem IntLib.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import MonadErr Monad MonadNotation.
Local Open Scope monad.

(** The continuation following the first status observation retains both
    possible post-schedule paths of the approved abstract program. *)
Definition mutex_obtain_after_observed (sg : StableGlobalState) (p task observed : Z)
    : program (VarGlobalState -> Prop) Z :=
  IF (observed <> KOK)
    (abs_mutex_read_status sg task)
    (assertS (mutex_runtime_entry sg p task) ;;
     task_atomic_cmd (mutex_obtain_recheck_locked p task)).

Definition mutex_obtain_after_schedule (sg : StableGlobalState) (p task : Z)
    : program (VarGlobalState -> Prop) Z :=
  observed <- abs_mutex_read_status sg task ;;
  mutex_obtain_after_observed sg p task observed.

Definition mutex_obtain_after_get (sg : StableGlobalState) (p msec task : Z)
    : program (VarGlobalState -> Prop) Z :=
  let ticks := mutex_wait_ticks msec in
  assertS (mutex_obtain_entry sg p task ticks) ;;
  action <- task_atomic_cmd (mutex_obtain_locked p task ticks) ;;
  match action with
  | MutexObtainReturn result => ret result
  | MutexObtainWait => abs_ktask_assign ;; mutex_obtain_after_schedule sg p task
  end.

(** Callee postconditions specialize the safeExec bind continuation to
    each observed abstract result and its post-state set. *)
Definition mutex_obtain_get_post (sg : StableGlobalState) (p msec : Z)
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (task : Z) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (mutex_obtain_after_get sg p msec task) X.

Definition mutex_obtain_schedule_post (sg : StableGlobalState) (p task : Z)
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (_ : unit) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (mutex_obtain_after_schedule sg p task) X.

(** Updates the concrete scalar fields while preserving object identity
    and pending order, using the shared mutex runtime update. *)
Definition mutex_obtain_write (p value count holder priority : Z)
    (st : VarGlobalState) : VarGlobalState :=
  mutex_runtime_write p (fun m => mutex_runtime_fields m value count holder priority) st.


Require Import Coq.micromega.Lia Coq.Strings.String.

Lemma borrow_exstatus__early_status_failures :
  (forall sg held (p : addr) desc new,
    task_desc_map (os_tasks held) p = Some desc ->
    os_inv sg held |--
      (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> tdExstatus desc **
      wand (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string))))) new)
        (os_inv sg (mutex_task_status p new held)))%sac.
Proof.
  intros sg0 held0 p0 desc0 new Hlookup0.
  unfold mutex_task_status; rewrite Hlookup0.
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d new) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d new); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d new) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st)).
  { intros st p d   Hlookup Hwf.
    unfold replace_task_desc_map; cbn.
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
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d new) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d new) T) index bs).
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
    os_world_wf sg (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st)).
  { intros sg st p d Hlookup Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      destruct (Z.eq_dec q p) as [->|Hne].
      - rewrite Hlookup in He. inversion He; subst e.
        exists (set_task_desc_exstatus d new). constructor; simpl; try assumption.
        unfold replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
      - exists e. constructor; try assumption.
        unfold replace_task_desc_map; simpl.
        unfold update_task_desc_map. destruct (Z.eq_dec q p); congruence. }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st)
        (os_idle_entry sg)) (os_idle st)).
      rewrite Forall_forall. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (set_task_desc_exstatus d new)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : ( forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, DLL.dllseg P x px y py nodes |-- DLL.dllseg Q x px y py nodes)%sac).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [DLL.dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [DLL.dllseg]. fold (@DLL.dllseg A P) (@DLL.dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change ((DLL.dllseg Q z x y py rest |-- DLL.dllseg Q z x y py rest)%sac). cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : ( forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes)%sac).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : ( forall T p d  status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d new) T) status l q)%sac).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : ( forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d new) T) tasks)%sac).
  { intros T p d  tasks Hl.
    assert (Hdet : ( forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d new) T) q)%sac).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems)%sac).
  { intros P Q HP sst sems.
    assert (Hpay : ( forall l v, store_semaphore P l v |-- store_semaphore Q l v)%sac).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Semaphore"%string))) ("pend_list"%string)))))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Semaphore"%string))) ("pend_list"%string))))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Semaphore"%string))) ("pend_list"%string))))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : ( forall l v, store_mutex P l v |-- store_mutex Q l v)%sac).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Mutex"%string))) ("pend_list"%string)))))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Mutex"%string))) ("pend_list"%string))))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Mutex"%string))) ("pend_list"%string))))) (map mutex_wait_node (mutex_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : ( forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : ( forall l v, store_event P l v |-- store_event Q l v)%sac).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Event"%string))) ("pend_list"%string)))))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Event"%string))) ("pend_list"%string))))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("Event"%string))) ("pend_list"%string))))) (map event_wait_node (event_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : ( forall T p d  head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d new) T) head vals)%sac).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : ( forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st))%sac).
  { intros sg st p d   Hl.
    unfold assign_inv, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : ( forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (replace_task_desc_map (update_task_desc_map p (set_task_desc_exstatus d new) (task_desc_map (os_tasks st))) st))%sac).
  { intros sg st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold replace_task_desc_map; cbn; cancel|]. split_pures; dump_pre_spatial.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d new)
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
        exists (set_task_desc_exstatus d new); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d new); simpl; tauto.
      + exists e; tauto.
  }
 set (Drest := ( fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + sizeof(("StackRegisterContext"%string)) <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("task_dync_sched_member"%string)) ("sched_link"%string))))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("stack_point"%string)))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("event_id_trigger"%string)))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("event_mode"%string)))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("task_dync_sched_member"%string)) ("delay"%string)))) # Ptr |-> d.(tdDelay) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("Done"%string)))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : ( forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> d.(tdExstatus) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : ( forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> new ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d new))%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
set (R := (
    “ os_world_wf sg0 held0 /\ task_world_wf held0 ” &&
    IDNode.store_idmanager sg0.(os_task_stable).(task_stable_ids)
      held0.(os_tasks).(task_idmanager_abs) sg0.(os_task_stable).(task_idmanager_ptr) **
    DLL.store_dll pure_task_link_member sg0.(os_task_stable).(task_list_head)
      (task_link_nodes held0.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task held0.(os_tasks).(task_desc_map) p0 **
    Drest p0 desc0 **
    store_owned_sched_nodes held0.(os_tasks).(task_desc_map) held0.(os_tasks).(sched_owned_tasks) **
    store_task_done sg0.(os_task_stable).(task_done_ptr)
      sg0.(os_task_stable).(task_done_abs) **
    tick_inv sg0 held0 **
    delay_inv sg0 held0 **
    assign_inv sg0 held0 **
    store_prio_lookup_table **
    store_zombie_queue held0.(os_tasks).(task_desc_map)
      sg0.(os_zombie_head) held0.(zombie_queue) **
    sg0.(os_recycler_slot) # Int |-> held0.(os_recycle).(service_id) **
    IntArray.full sg0.(os_idle_array) CORE_COUNT (map service_id held0.(os_idle)) **
    isrmanager_inv sg0.(os_isr_stable) held0.(os_isr) **
    exstatus_inv sg0 held0 **
    semaphore_inv (pure_suspend_sched_link held0.(os_tasks).(task_desc_map))
      sg0.(os_semaphore_stable) held0.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link held0.(os_tasks).(task_desc_map))
      sg0.(os_mutex_stable) held0.(os_mutexes) **
    event_inv (pure_suspend_sched_link held0.(os_tasks).(task_desc_map))
      sg0.(os_event_stable) held0.(os_events) **
    dataqueue_inv held0.(os_semaphores) held0.(os_dataqueues))%sac).
  assert (Hcut : ( os_inv sg0 held0 |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p0 (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> desc0.(tdExstatus) ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p0 desc0
      (task_desc_map (os_tasks held0)) Hlookup0).
    sep_apply_l_atomic (Hdescsplit p0 desc0).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p0 (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> new ** R
    |-- os_inv sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0))%sac).
  { unfold R. Intros.
    assert (How : os_world_wf sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p0 (set_task_desc_exstatus desc0 new)
        (task_desc_map (os_tasks held0)) p0 = Some (set_task_desc_exstatus desc0 new)).
      { unfold update_task_desc_map. destruct (Z.eq_dec p0 p0); congruence. }

      assert (Hmiss : ( store_map_missing_i store_published_task (task_desc_map (os_tasks held0)) p0 |--
        store_map_missing_i store_published_task
          (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) p0)%sac).
      { assert (Heq : forall q, q <> p0 -> task_desc_map (os_tasks held0) q =
          update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p0); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held0))
          (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))
          p0 Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew p0 desc0 ).
      sep_apply_l_atomic (store_map_merge store_published_task p0 (set_task_desc_exstatus desc0 new)
        (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held0)) p0 desc0 
        (sched_owned_tasks (os_tasks held0)) Hlookup0).

      sep_apply_l_atomic (Hassign sg0 held0 p0 desc0   Hlookup0).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held0)) p0 desc0 
        (os_zombie_head sg0) (zombie_queue held0) Hlookup0).

      assert (Hwait : ( forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held0)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) l q)%sac).
      { intros; apply Hpub; exact Hlookup0. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg0) (os_semaphores held0)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg0) (os_mutexes held0)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg0) (os_events held0)).

      sep_apply_l_atomic (Hdelay sg0 held0 p0 desc0 Hlookup0).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change ((L |--
IDNode.store_idmanager sg0.(os_task_stable).(task_stable_ids)
    held0.(os_tasks).(task_idmanager_abs)
    sg0.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg0.(os_task_stable).(task_list_head)
    (task_link_nodes held0.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) **
  store_owned_sched_nodes (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))
    held0.(os_tasks).(sched_owned_tasks) **
  store_task_done sg0.(os_task_stable).(task_done_ptr)
    sg0.(os_task_stable).(task_done_abs) **
tick_inv sg0 held0 **
  delay_inv sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0) **
  assign_inv sg0 (replace_task_desc_map (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0))) held0) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))
    sg0.(os_zombie_head) held0.(zombie_queue) **
  sg0.(os_recycler_slot) # Int |-> held0.(os_recycle).(service_id) **
  IntArray.full sg0.(os_idle_array) CORE_COUNT (map service_id held0.(os_idle)) **
  isrmanager_inv sg0.(os_isr_stable) held0.(os_isr) **
  exstatus_inv sg0 held0 **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))) sg0.(os_semaphore_stable) held0.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))) sg0.(os_mutex_stable) held0.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p0 (set_task_desc_exstatus desc0 new) (task_desc_map (os_tasks held0)))) sg0.(os_event_stable) held0.(os_events) **
  dataqueue_inv held0.(os_semaphores) held0.(os_dataqueues))%sac) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  sep_apply_l_atomic Hcut.
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p0 (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> tdExstatus desc0)%sac).
  apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
Qed.

Lemma borrow_cleared_exstatus__early_status_failures :
  (forall sg held (p : addr) desc new,
    task_desc_map (os_tasks held) p = Some desc ->
    os_inv sg (mutex_task_status p KOK held) |--
      (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string)))) # Int |-> KOK **
      wand (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias ("TaskDescriptor"%string))) ("exstatus"%string))))) new)
        (os_inv sg (mutex_task_status p new (mutex_task_status p KOK held))))%sac.
Proof.
  intros sg held p desc new Hl.
  pose proof (borrow_exstatus__early_status_failures sg
    (mutex_task_status p KOK held) p (set_task_desc_exstatus desc KOK) new) as H.
  cbn [set_task_desc_exstatus] in H.
  apply H.
  unfold mutex_task_status. rewrite Hl.
  change (update_task_desc_map p (set_task_desc_exstatus desc KOK)
    (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc KOK)).
  unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence.
Qed.

Lemma status_preserves_mutexes__early_status_failures (task v : Z) st :
  os_mutexes (mutex_task_status task v st) = os_mutexes st.
Proof.
  unfold mutex_task_status. destruct (task_desc_map (os_tasks st) task); reflexivity.
Qed.

Lemma failure_obtain_exec__early_status_failures sg ptr msec task seen held v X :
  Crtos_RTrans seen held -> current_task_running held ->
  MonadErr.nrm (mutex_obtain_locked ptr task (mutex_wait_ticks msec))
    held (MutexObtainReturn v)
    (mutex_task_status task v (mutex_task_status task KOK held)) ->
  safeExec (LastSeen seen) (mutex_obtain_after_get sg ptr msec task) X ->
  safeExec (LastSeen (mutex_task_status task v (mutex_task_status task KOK held)))
    (ret v) X.
Proof.
  intros Hrel Hrun Hstep (obs & Hobs & Hsafe).
  change (weakestpre (mutex_obtain_after_get sg ptr msec task) X obs) in Hsafe.
  unfold mutex_obtain_after_get in Hsafe.
  prog_nf in Hsafe.
  apply (proj1 (wp_bind _ _ _ obs)) in Hsafe.
  apply (proj1 (wp_assertS _ _ obs)) in Hsafe.
  destruct Hsafe as [_ Hsafe].
  apply (proj1 (wp_bind _ _ _ obs)) in Hsafe.
  unfold weakestpre in Hsafe.
  specialize (proj2 Hsafe (MutexObtainReturn v)
    (Crtos_RTrans (mutex_task_status task v (mutex_task_status task KOK held)))
    (task_atomic_cmd_intro _ _ held _ _ ((proj2 (Hobs held)) Hrel) Hrun Hstep)) as Hret.
  exists (Crtos_RTrans (mutex_task_status task v (mutex_task_status task KOK held))).
  split; [unfold LastSeen; intros st; split; auto|exact Hret].
Qed.

Lemma find_mutex_value_nonneg__early_status_failures wait ptr m xs
    (H : mutex_delete_find_addr ptr xs = Some m) x px y py :
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node xs) |--
    “ 0 <= mutex_value m ”)%sac.
Proof.
  revert x px y py H.
  induction xs as [|a rest IH]; intros x px y py H; cbn [mutex_delete_find_addr] in H;
    [discriminate|].
  cbn [map DLL.dllseg]; Intros z.
  destruct (Z.eq_dec (mutex_addr a) ptr) as [Heq|Hne].
  - inversion H; subst a.
    unfold store_mutex. Intros.
    prop_apply_p (store_ushort_range
      (CNotation.eval_addr_expr (CNotation.RE_addr_of
        (CNotation.LE_arrow_field
          (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias ("Mutex"%string))) ("val"%string))))
      (mutex_value m)).
    Intros_p Hbounds. dump_pre_spatial. lia.
  - fold (@DLL.dllseg MutexAbs (store_mutex wait)).
    prop_apply_p (IH z x y py H).
    Intros_p Hvalue. dump_pre_spatial. exact Hvalue.
Qed.

Lemma dll_mutex_value_nonneg__early_status_failures wait head xs ptr m :
  mutex_delete_find_addr ptr xs = Some m ->
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node xs) |--
    “ 0 <= mutex_value m ”)%sac.
Proof.
  intro H. unfold DLL.store_dll. Intros h pt.
  prop_apply_p (find_mutex_value_nonneg__early_status_failures wait ptr m xs H h head head pt).
  Intros_p Hv. dump_pre_spatial. exact Hv.
Qed.

Lemma mutex_value_nonneg__early_status_failures sg st ptr m :
  mutex_delete_find_addr ptr (os_mutexes st) = Some m ->
  (os_inv sg st |-- “ 0 <= mutex_value m ”)%sac.
Proof.
  intro H. unfold os_inv, mutex_inv. Intros.
  prop_apply_p (dll_mutex_value_nonneg__early_status_failures
      (pure_suspend_sched_link (task_desc_map (os_tasks st)))
      (mutex_list_head (os_mutex_stable sg)) (os_mutexes st) ptr m H).
  Intros_p Hv. dump_pre_spatial. exact Hv.
Qed.
