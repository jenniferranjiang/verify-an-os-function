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
