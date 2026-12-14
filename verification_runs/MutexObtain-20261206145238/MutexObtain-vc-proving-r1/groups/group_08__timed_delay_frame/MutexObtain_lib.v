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


From Coq Require Import Strings.String micromega.Lia.

Lemma cut_delay__timed_delay_frame : forall sg suspended task sd wait_time,
  task_desc_map (os_tasks suspended) task = Some sd ->
  sd.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
  ~ In task (sched_owned_tasks (os_tasks suspended)) ->
  (os_inv sg suspended |--
  EX R : Assertion,
  “ delay_list_window (os_tick suspended) (delay_active_nodes (os_delays suspended)) ” &&
  “ os_global_context sg ” &&
  “ forall delayed dp rc,
    ktask_set_delay_step task sd wait_time dp suspended rc delayed ->
    ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> dp **
    (delay_inv sg delayed ** (tick_inv sg delayed ** R)) |-- os_inv sg delayed)%sac ” &&
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> sd.(tdDelay) **
  delay_inv sg suspended ** tick_inv sg suspended ** R))%sac.
Proof.
  intros sg suspended task sd wait_time HsdLookup Hsuspended HsdNotowned.
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (replace_descriptor_delay dp d); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d dp q e,
    T p = Some d ->
    update_task_desc_map p (replace_descriptor_delay dp d) T q = Some e ->
    exists e', T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d dp q e Hp Hq.
    unfold update_task_desc_map in Hq. destruct (Z.eq_dec q p) as [->|Hne].
    - inversion Hq; subst e. exists d; simpl; tauto.
    - exists e; tauto. }
  assert (Htaskwf : forall st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d -> task_world_wf st ->
    task_world_wf (ktask_set_delay_updated_state p ticks d dp st)).
  { intros st p d dp ticks Hlookup Hwf.
    unfold ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    constructor; cbn.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_map_present; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      eapply task_wf_init_running_owned; eauto. rewrite Hs'; exact Hs.
    - exact (task_wf_id_nodes _ Hwf).
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' Hb']]].
      pose proof (task_wf_priority _ Hwf q e' He'). rewrite Hs', Hb' in H; exact H.
    - intros q e Hq.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' _]].
      eapply task_wf_aligned; eauto.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_running_bitmap; eauto. rewrite Hs'; exact Hs.
    - intros q e Hq Hs.
      destruct (Hmapold _ _ _ _ _ _ Hlookup Hq) as [e' [He' [Hs' _]]].
      rewrite <- Hs'. eapply task_wf_init_close_bitmap; eauto. rewrite Hs'; exact Hs.
  }
  assert (Hassignwf : forall T p d dp a,
    T p = Some d -> assign_world_wf T a ->
    assign_world_wf (update_task_desc_map p (replace_descriptor_delay dp d) T) a).
  { intros T p d dp a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (replace_descriptor_delay dp d) T) index bs).
      { intro bs; induction bs as [|bucket rest IH]; intros index Hbs; simpl in *; auto.
        destruct Hbs as [Hbucket Hr]. split.
        - rewrite Forall_forall in *. intros n Hn. specialize (Hbucket n Hn).
          unfold ready_node_at_priority_ok, ready_node_task_desc in *.
          destruct Hbucket as [e [[Hnz [Hptr He]] [Hp [Hm Hst]]]].
          destruct (Hmapnew T p d dp _ _ Hlookup He) as [e' [He' [Hs' _]]].
          exists e'; rewrite Hs'; repeat split; auto.
        - apply IH; exact Hr. }
      apply Hbs; exact Hb.
  }
  assert (Hworld : forall sg st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    d.(tdSchedMember).(tsmStat) = TSK_SUSPEND ->
    ~ In p st.(os_tasks).(sched_owned_tasks) ->
    os_world_wf sg st ->
    os_world_wf sg (ktask_set_delay_updated_state p ticks d dp st)).
  { intros sg0 st p d dp ticks Hlookup Hstat Hnot Hwf.
    assert (Hs : forall entry slot, service_slot_wf st entry slot ->
      service_slot_wf (ktask_set_delay_updated_state p ticks d dp st) entry slot).
    { intros entry slot Hs. unfold service_slot_wf in *.
      destruct (service_phase slot) as [| | q]; auto.
      destruct Hs as [e [He Hentry Hdelay Hown Hid]].
      assert (Hneq : q <> p).
      { intro E; subst q. rewrite Hlookup in He. inversion He; subst e.
        apply Hnot; apply Hown. rewrite Hstat; discriminate. }
      exists e. constructor;
        cbn [ktask_set_delay_updated_state replace_delay_active_nodes
          replace_delay_inactive_map replace_task_desc_map].
      - change (update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q = Some e).
        unfold update_task_desc_map. destruct (Z.eq_dec q p); [contradiction|exact He].
      - exact Hentry.
      - exact Hdelay.
      - exact Hown.
      - exact Hid.
    }
    constructor.
    - exact (os_wf_context _ _ Hwf).
    - apply Hs. exact (os_wf_recycler _ _ Hwf).
    - change (Forall (service_slot_wf (ktask_set_delay_updated_state p ticks d dp st)
        (os_idle_entry sg0)) (os_idle st)).
      rewrite Forall_forall in *. intros sl Hsl. apply Hs.
      pose proof (os_wf_idle _ _ Hwf) as Hi. rewrite Forall_forall in Hi; auto.
    - exact (os_wf_sched_nodup _ _ Hwf).
    - intro q. change (In q (os_sched_owners st) <->
        update_task_desc_map p (replace_descriptor_delay dp d)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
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
  assert (Hsdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes)%sac).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : (forall T p d dp status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (replace_descriptor_delay dp d) T) status l q)%sac).
  { intros T p d dp status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : (forall T p d dp tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (replace_descriptor_delay dp d) T) tasks)%sac).
  { intros T p d dp tasks Hl.
    assert (Hdet : (forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (replace_descriptor_delay dp d) T) q)%sac).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d dp q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems)%sac).
  { intros P Q HP sst sems.
    assert (Hpay : (forall l v, store_semaphore P l v |-- store_semaphore Q l v)%sac).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Semaphore")) "pend_list"))))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_mutex P l v |-- store_mutex Q l v)%sac).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex")) "pend_list"))))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_event P l v |-- store_event Q l v)%sac).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Event")) "pend_list"))))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : (forall T p d dp head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (replace_descriptor_delay dp d) T) head vals)%sac).
  { intros T p d dp head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : (forall sg st p d dp ticks,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (ktask_set_delay_updated_state p ticks d dp st))%sac).
  { intros sg0 st p d dp ticks Hl.
    unfold assign_inv, ktask_set_delay_updated_state, replace_delay_active_nodes,
      replace_delay_inactive_map, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }
 set (Drest := (fun (p : CNotation.addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + CNotation.sizeof_alias_type "StackRegisterContext" <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "sched_link")))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "stack_point"))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "event_id_trigger"))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "event_mode"))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> d.(tdExstatus) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "Done"))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : (forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> d.(tdDelay) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescsame : (forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> d.(tdDelay) ** Drest p d
    |-- store_published_task p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : (forall p d dp,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> dp ** Drest p d
    |-- store_published_task p (replace_descriptor_delay dp d))%sac).
  { intros p d dp. unfold Drest, store_published_task, store_task_descriptor, replace_descriptor_delay; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
set (R :=
    (“ os_world_wf sg suspended /\ task_world_wf suspended ” &&
    IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
      suspended.(os_tasks).(task_idmanager_abs) sg.(os_task_stable).(task_idmanager_ptr) **
    DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
      (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
    store_map_missing_i store_published_task suspended.(os_tasks).(task_desc_map) task **
    Drest task sd **
    store_owned_sched_nodes suspended.(os_tasks).(task_desc_map) suspended.(os_tasks).(sched_owned_tasks) **
    store_task_done sg.(os_task_stable).(task_done_ptr)
      sg.(os_task_stable).(task_done_abs) **
    assign_inv sg suspended **
    store_prio_lookup_table **
    store_zombie_queue suspended.(os_tasks).(task_desc_map)
      sg.(os_zombie_head) suspended.(zombie_queue) **
    sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
    IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
    isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
    exstatus_inv sg suspended **
    semaphore_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_semaphore_stable) suspended.(os_semaphores) **
    mutex_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_mutex_stable) suspended.(os_mutexes) **
    event_inv (pure_suspend_sched_link suspended.(os_tasks).(task_desc_map))
      sg.(os_event_stable) suspended.(os_events) **
    dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues))%sac).
  assert (Hcut : (os_inv sg suspended |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> sd.(tdDelay) **
    delay_inv sg suspended ** tick_inv sg suspended ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task task sd
      (task_desc_map (os_tasks suspended)) HsdLookup).
    sep_apply_l_atomic (Hdescsplit task sd).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : (forall delayed dp rc,
    ktask_set_delay_step task sd wait_time dp suspended rc delayed ->
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const task (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> dp **
    (delay_inv sg delayed ** (tick_inv sg delayed ** R))
    |-- os_inv sg delayed)%sac).
  { intros delayed dp rc Hstep. destruct Hstep as [[Hrc [Hd [Hdp ->]]] | [Hrc [Hdp [Hsame ->]]]].
    - subst dp. rewrite <- Hd. unfold R. Intros.
      sep_apply_l_atomic (Hdescsame task sd).
      sep_apply_l_atomic (store_map_merge store_published_task task sd
        (task_desc_map (os_tasks suspended)) HsdLookup).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial; [sepcon_assoc_change; cancel|].
      split_pures; dump_pre_spatial; tauto.
    - unfold R. Intros.
      assert (How : os_world_wf sg
          (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Hworld; auto; tauto. }
      assert (Htw : task_world_wf (ktask_set_delay_updated_state task wait_time sd dp suspended)).
      { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map task (replace_descriptor_delay dp sd)
        (task_desc_map (os_tasks suspended)) task = Some (replace_descriptor_delay dp sd)).
      { unfold update_task_desc_map. destruct (Z.eq_dec task task); congruence. }

      assert (Hmiss : (store_map_missing_i store_published_task (task_desc_map (os_tasks suspended)) task |--
        store_map_missing_i store_published_task
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) task)%sac).
      { assert (Heq : forall q, q <> task -> task_desc_map (os_tasks suspended) q =
          update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q task); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks suspended))
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
          task Heq)). }

      sep_apply_l_atomic Hmiss.


      sep_apply_l_atomic (Hdescnew task sd dp).
      sep_apply_l_atomic (store_map_merge store_published_task task (replace_descriptor_delay dp sd)
        (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks suspended)) task sd dp
        (sched_owned_tasks (os_tasks suspended)) HsdLookup).

      sep_apply_l_atomic (Hassign sg suspended task sd dp wait_time HsdLookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks suspended)) task sd dp
        (os_zombie_head sg) (zombie_queue suspended) HsdLookup).

      assert (Hwait : (forall l q, pure_suspend_sched_link (task_desc_map (os_tasks suspended)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) l q)%sac).
      { intros; apply Hpub; exact HsdLookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores suspended)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes suspended)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events suspended)).

      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change ((L |--
IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
    suspended.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes suspended.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended))) **
  store_owned_sched_nodes (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    suspended.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  delay_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  assign_inv sg (ktask_set_delay_updated_state task wait_time sd dp suspended) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))
    sg.(os_zombie_head) suspended.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> suspended.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id suspended.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) suspended.(os_isr) **
  exstatus_inv sg suspended **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_semaphore_stable) suspended.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_mutex_stable) suspended.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map task (replace_descriptor_delay dp sd) (task_desc_map (os_tasks suspended)))) sg.(os_event_stable) suspended.(os_events) **
  dataqueue_inv suspended.(os_semaphores) suspended.(os_dataqueues))%sac) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  assert (Hwindow : (os_inv sg suspended |--
    “ delay_list_window (os_tick suspended) (delay_active_nodes (os_delays suspended)) ”)%sac).
  { sep_apply_l_atomic (os_inv_delay_window sg suspended).
    Intros. dump_pre_spatial. assumption. }
  prop_apply_p Hwindow. Intros.
  assert (Hcontext : (os_inv sg suspended |-- “ os_global_context sg ”)%sac).
  { unfold os_inv. Intros. dump_pre_spatial. eapply os_wf_context; eassumption. }
  prop_apply_p Hcontext. Intros.
  Exists R. sep_apply_l_atomic Hcut.
  split_pure_spatial; [cancel|].
  split_pures; dump_pre_spatial; assumption.
Qed.

Lemma mutex_suspend_notowned__timed_delay_frame : forall p task before after,
  linklist_mutex_suspend_prio p task before after ->
  ~ In task (sched_owned_tasks (os_tasks after)).
Proof.
  intros p task before after H.
  unfold linklist_mutex_suspend_prio, linklist_mutex_suspend_step in H.
  destruct H as [[[_ Hbad] _] | [_ [staged [rc [_ [Hfailure | Hsuccess]]]]]].
  - exfalso. apply Hbad. reflexivity.
  - destruct Hfailure as [Hbad [Hrc _]]. exfalso.
    apply Hbad. symmetry. exact Hrc.
  - destruct Hsuccess as [_ [_ Hq]].
    unfold linklist_mutex_enqueue in Hq.
    destruct Hq as [obj [desc [nodes [_ [_ [_ [_ [_ [_ ->]]]]]]]]].
    cbn [replace_sched_owned_tasks]. apply remove_In.
Qed.
