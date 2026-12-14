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

From Coq Require Import Strings.String Lia.
Lemma dllseg_payload__holder_recheck : (forall {A} (P:addr -> A -> Assertion) l n x px y py,
 In n l -> DLL.dllseg P x px y py l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.dllseg P x px y py l))%sac.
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
Lemma dll_payload__holder_recheck : (forall {A} (P:addr -> A -> Assertion) l n head,
 In n l -> DLL.store_dll P head l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.store_dll P head l))%sac.
Proof.
 intros A P l n head Hin. unfold DLL.store_dll at 1. Intros h pt.
 sep_apply_l_atomic (dllseg_payload__holder_recheck P l n h head head pt Hin).
 cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
 sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P h head head pt l)).
 unfold DLL.store_dll. Exists h pt. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; tauto].
Qed.
Lemma mutex_find_member__holder_recheck : (forall p ms m,
  mutex_delete_find_addr p ms = Some m -> In m ms /\ mutex_addr m = p)%sac.
Proof.
  intros p ms. induction ms as [|a ms IH]; intros m Hfind; simpl in Hfind; [discriminate|].
  destruct (Z.eq_dec (mutex_addr a) p); [inversion Hfind; subst; simpl; auto|].
  destruct (IH m Hfind); simpl; auto.
Qed.
Lemma mutex_holder_cut__holder_recheck sg st p m :
  (mutex_delete_find_addr p st.(os_mutexes) = Some m ->
  os_inv sg st |--
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "holder"))) # Ptr |-> m.(mutex_holder)) **
  (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "holder")))) m.(mutex_holder) -* os_inv sg st))%sac.
Proof.
  intro Hfind. destruct (mutex_find_member__holder_recheck _ _ _ Hfind) as [Hin Hp].
  subst p. unfold os_inv at 1. Intros_p Hworld.
  unfold mutex_inv at 1. Intros_p Hctx.
  pose (wait := pure_suspend_sched_link st.(os_tasks).(task_desc_map)).
  cbv beta iota zeta. fold wait.

  assert (Hnode : In (mutex_link_node m) (map mutex_link_node st.(os_mutexes))) by (apply in_map; exact Hin).
  sep_apply_l_atomic (dll_payload__holder_recheck (store_mutex wait)
    (map mutex_link_node st.(os_mutexes)) (mutex_link_node m)
    sg.(os_mutex_stable).(mutex_list_head) Hnode).
  set (cell := ( store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (m.(mutex_addr)) (CNotation.FET_alias "Mutex")) "holder")))) m.(mutex_holder))%sac).
  set (link := getPtr (mutex_link_node m)).
  change (getData (mutex_link_node m)) with m.
  assert (Hpay : (store_mutex wait link m |-- cell ** (cell -* store_mutex wait link m))%sac).
  { unfold cell, store_mutex at 1. Intros_p Hobj.
    unfold cell. sepcon_assoc_change. cancel.
    apply_sepcon_adjoint.
    unfold store_mutex. split_pure_spatial; [sepcon_assoc_change; cancel|].
    split_pures; dump_pre_spatial; tauto. }
  change (getPtr (mutex_link_node m)) with link.
  rewrite Hpay at 1. sepcon_assoc_change.
  cancel cell. apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 cell (store_mutex wait link m)).
  unfold link.
  sep_apply_l_atomic (derivable1_wand_elim1
    (store_mutex wait (getPtr (mutex_link_node m)) m)
    (DLL.store_dll (store_mutex wait) sg.(os_mutex_stable).(mutex_list_head)
      (map mutex_link_node st.(os_mutexes)))).
  unfold os_inv, mutex_inv. cbv beta iota zeta. fold wait. split_pure_spatial; [sepcon_assoc_change; cancel|].
  split_pures; dump_pre_spatial; tauto.
Qed.

Lemma borrow_exstatus_for_error__holder_recheck : (forall sg held p desc,
  task_desc_map (os_tasks held) p = Some desc ->
  os_inv sg held |--
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> tdExstatus desc) **
  (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus")))) (-KERROR) -* os_inv sg (mutex_task_status p (-KERROR) held)))%sac.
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
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) status l q)%sac).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : ( forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) tasks)%sac).
  { intros T p d  tasks Hl.
    assert (Hdet : ( forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) q)%sac).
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
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore")) "pend_list"))))
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore")) "pend_list")))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac). cancel.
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
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "pend_list"))))
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex")) "pend_list")))) (map mutex_wait_node (mutex_pending_addrs v)))%sac). cancel.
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
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event")) "pend_list"))))
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change ((DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event")) "pend_list")))) (map event_wait_node (event_pending_addrs v)))%sac). cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : ( forall T p d  head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d (-KERROR)) T) head vals)%sac).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : ( forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (up p d st))%sac).
  { intros sg st p d   Hl.
    unfold assign_inv, up, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : ( forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (up p d st))%sac).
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
  set (Drest := ( fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + (KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "StackRegisterContext")) <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "sched_link")))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "stack_point"))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "event_id_trigger"))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "event_mode"))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "task_dync_sched_member") "delay"))) # Ptr |-> d.(tdDelay) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "Done"))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : ( forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> d.(tdExstatus) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : ( forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> (-KERROR) ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d (-KERROR)))%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  rename global into sg; rename initial into held; rename target0 into p; rename descriptor into desc; rename Htarget into Hlookup.
  unfold mutex_task_status. rewrite Hlookup.
  fold (up p desc held).
  set (R := (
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
    dataqueue_inv held.(os_semaphores) held.(os_dataqueues))%sac).
  assert (Hcut : ( os_inv sg held |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> desc.(tdExstatus) ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p desc
      (task_desc_map (os_tasks held)) Hlookup).
    sep_apply_l_atomic (Hdescsplit p desc).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : ( (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> (-KERROR) ** R
    |-- os_inv sg (up p desc held))%sac).
  { unfold R. Intros.
    assert (How : os_world_wf sg (up p desc held)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (up p desc held)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p (set_task_desc_exstatus desc (-KERROR))
        (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc (-KERROR))).
      { unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence. }

      assert (Hmiss : ( store_map_missing_i store_published_task (task_desc_map (os_tasks held)) p |--
        store_map_missing_i store_published_task
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) p)%sac).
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

      assert (Hwait : ( forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p (set_task_desc_exstatus desc (-KERROR)) (task_desc_map (os_tasks held))) l q)%sac).
      { intros; apply Hpub; exact Hlookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores held)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes held)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events held)).

      sep_apply_l_atomic (Hdelay sg held p desc Hlookup).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change ((L |--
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
  dataqueue_inv held.(os_semaphores) held.(os_dataqueues))%sac) end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  sep_apply_l_atomic Hcut.
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor")) "exstatus"))) # Int |-> tdExstatus desc)%sac).
  apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
Qed.
Lemma recheck_success_wp__holder_recheck sg p task seen X :
  (safeExec (LastSeen seen) (mutex_obtain_after_observed sg p task KOK) X ->
  exists S, LastSeen seen S /\ mutex_runtime_entry sg p task S /\
    safe S (task_atomic_cmd (mutex_obtain_recheck_locked p task)) X)%sac.
Proof.
  intro H. unfold mutex_obtain_after_observed in H.
  erewrite if_pure_cond_false in H by tauto.
  apply safeExec_assertS_seq in H.
  destruct H as [S [[HS Hseen] Hwp]]. exists S. tauto.
Qed.

Lemma recheck_finish__holder_recheck sg p task seen cur ans out X :
  (Crtos_RTrans seen cur ->
  current_task_running cur ->
  (mutex_obtain_recheck_locked p task).(nrm) cur ans out ->
  safeExec (LastSeen seen) (mutex_obtain_after_observed sg p task KOK) X ->
  safeExec (LastSeen out) (ret ans) X)%sac.
Proof.
  intros Hrel Hrun Hstep Hsafe.
  destruct (recheck_success_wp__holder_recheck _ _ _ _ _ Hsafe)
    as [S [Hs [_ Hwp]]].
  exists (Crtos_RTrans out). split.
  - unfold LastSeen. intro st; split; intro H; exact H.
  - unfold safe. apply (proj2 (wp_ret ans X (Crtos_RTrans out))).
    unfold safe, weakestpre in Hwp. destruct Hwp as [_ Hwp]. eapply Hwp.
    apply (task_atomic_cmd_intro (mutex_obtain_recheck_locked p task) S cur ans out).
    + apply (proj2 (Hs cur)); exact Hrel.
    + exact Hrun.
    + exact Hstep.
Qed.

Lemma recheck_lookups__holder_recheck sg p task seen cur X :
  (Crtos_RTrans seen cur -> current_task_running cur ->
  safeExec (LastSeen seen) (mutex_obtain_after_observed sg p task KOK) X ->
  os_inv sg cur |-- “ mutex_present p cur /\
    exists d, cur.(os_tasks).(task_desc_map) task = Some d ”)%sac.
Proof.
  intros Hrel Hrun Hsafe.
  destruct (recheck_success_wp__holder_recheck _ _ _ _ _ Hsafe)
    as [S [Hs [Hentry _]]].
  apply (Hentry cur); [apply (proj2 (Hs cur)); exact Hrel|exact Hrun].
Qed.
