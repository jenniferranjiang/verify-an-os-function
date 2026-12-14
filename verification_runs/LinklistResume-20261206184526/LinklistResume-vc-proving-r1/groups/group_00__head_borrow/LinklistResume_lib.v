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

Require Import Coq.micromega.Lia.

Lemma dllseg_payload__head_borrow : forall {A} (P:addr -> A -> Assertion) l n x px y py,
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

Lemma dll_payload__head_borrow : forall {A} (P:addr -> A -> Assertion) l n head,
 In n l -> DLL.store_dll P head l |-- P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.store_dll P head l).
Proof.
 intros A P l n head Hin. unfold DLL.store_dll at 1. Intros h pt.
 sep_apply_l_atomic (dllseg_payload__head_borrow P l n h head head pt Hin).
 cancel (P (getPtr n) (getData n)). apply_sepcon_adjoint.
 sep_apply_l_atomic (derivable1_wand_elim1 (P (getPtr n) (getData n)) (DLL.dllseg P h head head pt l)).
 unfold DLL.store_dll. Exists h pt. split_pure_spatial; [sepcon_right_assoc; cancel|dump_pre_spatial; tauto].
Qed.

Lemma payload_pending_mutex__head_borrow : forall wait link (m : MutexAbs),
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

 cancel (DLL.store_dll wait (&(((mutex_addr m)) # "Mutex" ->ₛ "pend_list")) (map sched_link_node (mutex_pending_addrs m))).
 apply_sepcon_adjoint.
 unfold store_mutex.
 change (map mutex_wait_node (mutex_pending_addrs m))
   with (map sched_link_node (mutex_pending_addrs m)).

 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.

Lemma payload_pending_semaphore__head_borrow : forall wait link (s : SemaphoreAbs),
  store_semaphore wait link s |--
  DLL.store_dll wait (&(((semaphore_addr s)) # "Semaphore" ->ₛ "pend_list"))
    (map sched_link_node (semaphore_pending_addrs s)) **
  (DLL.store_dll wait (&(((semaphore_addr s)) # "Semaphore" ->ₛ "pend_list"))
    (map sched_link_node (semaphore_pending_addrs s)) -* store_semaphore wait link s).
Proof.
 intros wait link s.
 unfold store_semaphore at 1. Intros.
 change (map semaphore_wait_node (semaphore_pending_addrs s))
   with (map sched_link_node (semaphore_pending_addrs s)).

 cancel (DLL.store_dll wait (&(((semaphore_addr s)) # "Semaphore" ->ₛ "pend_list")) (map sched_link_node (semaphore_pending_addrs s))).
 apply_sepcon_adjoint.
 unfold store_semaphore.
 change (map semaphore_wait_node (semaphore_pending_addrs s))
   with (map sched_link_node (semaphore_pending_addrs s)).

 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.

Lemma payload_pending_event__head_borrow : forall wait link (e : EventAbs),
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

 cancel (DLL.store_dll wait (&(((event_addr e)) # "Event" ->ₛ "pend_list")) (map sched_link_node (event_pending_addrs e))).
 apply_sepcon_adjoint.
 unfold store_event.
 change (map event_wait_node (event_pending_addrs e))
   with (map sched_link_node (event_pending_addrs e)).

 split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; tauto].
Qed.

Lemma wait_head__head_borrow : forall st head first tail,
  task_world_wf st ->
  DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
       head (map sched_link_node (first :: tail)) |--
  EX desc,
  “ st.(os_tasks).(task_desc_map) first = Some desc ” &&
  “ desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND ” &&
  “ addr_aligned first 4 ” &&
  (&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first) **
  ((&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first) -*
    DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
       head (map sched_link_node (first :: tail))).
Proof.
  intros st head first tail Htask.
  unfold DLL.store_dll at 1. Intros h pt.
  cbn [map DLL.dllseg sched_link_node getPtr getData]. Intros z. subst h.
  unfold pure_suspend_sched_link, pure_published_slink at 1. Intros desc.
  assert (Halign : addr_aligned first 4) by
    (apply (task_wf_aligned st Htask first desc); tauto).
  Exists desc.
  split_pure_spatial.
  - cancel (&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first).
    apply_sepcon_adjoint.
    unfold DLL.store_dll. Exists (sched_link_of first) pt.
    split_pure_spatial.
    + cbn [map DLL.dllseg sched_link_node getPtr getData]. Exists z.
      unfold pure_suspend_sched_link, pure_published_slink at 2. Exists desc.
      split_pure_spatial; [sepcon_right_assoc; cancel | split_pures; dump_pre_spatial; tauto].
    + split_pures; dump_pre_spatial; tauto.
  - split_pures; dump_pre_spatial; tauto.
Qed.

Lemma borrow_selected_head__head_borrow : forall sg st head first tail,
 linklist_pending_nodes head st (first :: tail) ->
 os_inv sg st |--
 EX desc,
 “ addr_aligned first 4 ” && “ os_world_wf sg st ” &&
 “ st.(os_tasks).(task_desc_map) first = Some desc ” &&
 “ desc.(tdSchedMember).(tsmStat) = TSK_SUSPEND ” &&
 (&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first) **
 ((&(head # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first) -* os_inv sg st).
Proof.
 intros sg st head first tail Hpending.
 unfold linklist_pending_nodes in Hpending.
 destruct Hpending as [[sem [Hmem [Hhead Hw]]]|[[mutex [Hmem [Hhead Hw]]]|[event [Hmem [Hhead Hw]]]]].
 - subst head.
   unfold os_inv at 1. Intros_p Hworld.
   unfold task_inv at 1. Intros_p Htask.
   unfold semaphore_inv at 1. Intros_p Hctx.
   sep_apply_l_atomic (dll_payload__head_borrow
      (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      (map semaphore_link_node st.(os_semaphores)) (semaphore_link_node sem) sg.(os_semaphore_stable).(semaphore_list_head)
      (in_map semaphore_link_node _ _ Hmem)).
   sepcon_right_assoc.
   rewrite (payload_pending_semaphore__head_borrow (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
      (getPtr (semaphore_link_node sem)) (getData (semaphore_link_node sem))) at 1.
   sepcon_right_assoc.
   cbn [mutex_link_node semaphore_link_node event_link_node getPtr getData].
   rewrite <- Hw.
   rewrite (wait_head__head_borrow st (&(((semaphore_addr sem)) # "Semaphore" ->ₛ "pend_list")) first tail Htask) at 1.
   sepcon_right_assoc. Intros desc.
   Exists desc.
   split_pure_spatial.
   + cancel.
     apply_sepcon_adjoint.
     sep_apply_l_atomic (derivable1_wand_elim1
        (&(((&(((semaphore_addr sem)) # "Semaphore" ->ₛ "pend_list"))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first)
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (&(((semaphore_addr sem)) # "Semaphore" ->ₛ "pend_list")) (map sched_link_node (first :: tail)))).
     rewrite Hw.
     cbn [semaphore_link_node getPtr getData].
     sep_apply_l_atomic (derivable1_wand_elim1
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (&(((semaphore_addr sem)) # "Semaphore" ->ₛ "pend_list")) (map sched_link_node (semaphore_pending_addrs sem)))
        (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((semaphore_addr sem)) # "Semaphore" ->ₛ "link")) sem)).
     sep_apply_l_atomic (derivable1_wand_elim1
        (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((semaphore_addr sem)) # "Semaphore" ->ₛ "link")) sem)
        (DLL.store_dll (store_semaphore (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
          sg.(os_semaphore_stable).(semaphore_list_head) (map semaphore_link_node st.(os_semaphores)))).
     unfold os_inv, task_inv, semaphore_inv.
     split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
   + split_pures; dump_pre_spatial; assumption.
 - subst head.
   unfold os_inv at 1. Intros_p Hworld.
   unfold task_inv at 1. Intros_p Htask.
   unfold mutex_inv at 1. Intros_p Hctx.
   sep_apply_l_atomic (dll_payload__head_borrow
      (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      (map mutex_link_node st.(os_mutexes)) (mutex_link_node mutex) sg.(os_mutex_stable).(mutex_list_head)
      (in_map mutex_link_node _ _ Hmem)).
   sepcon_right_assoc.
   rewrite (payload_pending_mutex__head_borrow (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
      (getPtr (mutex_link_node mutex)) (getData (mutex_link_node mutex))) at 1.
   sepcon_right_assoc.
   cbn [mutex_link_node semaphore_link_node event_link_node getPtr getData].
   rewrite <- Hw.
   rewrite (wait_head__head_borrow st (&(((mutex_addr mutex)) # "Mutex" ->ₛ "pend_list")) first tail Htask) at 1.
   sepcon_right_assoc. Intros desc.
   Exists desc.
   split_pure_spatial.
   + cancel.
     apply_sepcon_adjoint.
     sep_apply_l_atomic (derivable1_wand_elim1
        (&(((&(((mutex_addr mutex)) # "Mutex" ->ₛ "pend_list"))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first)
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (&(((mutex_addr mutex)) # "Mutex" ->ₛ "pend_list")) (map sched_link_node (first :: tail)))).
     rewrite Hw.
     cbn [mutex_link_node getPtr getData].
     sep_apply_l_atomic (derivable1_wand_elim1
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (&(((mutex_addr mutex)) # "Mutex" ->ₛ "pend_list")) (map sched_link_node (mutex_pending_addrs mutex)))
        (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((mutex_addr mutex)) # "Mutex" ->ₛ "link")) mutex)).
     sep_apply_l_atomic (derivable1_wand_elim1
        (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((mutex_addr mutex)) # "Mutex" ->ₛ "link")) mutex)
        (DLL.store_dll (store_mutex (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
          sg.(os_mutex_stable).(mutex_list_head) (map mutex_link_node st.(os_mutexes)))).
     unfold os_inv, task_inv, mutex_inv.
     split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
   + split_pures; dump_pre_spatial; assumption.
 - subst head.
   unfold os_inv at 1. Intros_p Hworld.
   unfold task_inv at 1. Intros_p Htask.
   unfold event_inv at 1. Intros_p Hctx.
   sep_apply_l_atomic (dll_payload__head_borrow
      (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
      (map event_link_node st.(os_events)) (event_link_node event) sg.(os_event_stable).(event_list_head)
      (in_map event_link_node _ _ Hmem)).
   sepcon_right_assoc.
   rewrite (payload_pending_event__head_borrow (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
      (getPtr (event_link_node event)) (getData (event_link_node event))) at 1.
   sepcon_right_assoc.
   cbn [mutex_link_node semaphore_link_node event_link_node getPtr getData].
   rewrite <- Hw.
   rewrite (wait_head__head_borrow st (&(((event_addr event)) # "Event" ->ₛ "pend_list")) first tail Htask) at 1.
   sepcon_right_assoc. Intros desc.
   Exists desc.
   split_pure_spatial.
   + cancel.
     apply_sepcon_adjoint.
     sep_apply_l_atomic (derivable1_wand_elim1
        (&(((&(((event_addr event)) # "Event" ->ₛ "pend_list"))) # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> sched_link_of first)
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (&(((event_addr event)) # "Event" ->ₛ "pend_list")) (map sched_link_node (first :: tail)))).
     rewrite Hw.
     cbn [event_link_node getPtr getData].
     sep_apply_l_atomic (derivable1_wand_elim1
        (DLL.store_dll (pure_suspend_sched_link st.(os_tasks).(task_desc_map))
          (&(((event_addr event)) # "Event" ->ₛ "pend_list")) (map sched_link_node (event_pending_addrs event)))
        (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((event_addr event)) # "Event" ->ₛ "link")) event)).
     sep_apply_l_atomic (derivable1_wand_elim1
        (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)) (&(((event_addr event)) # "Event" ->ₛ "link")) event)
        (DLL.store_dll (store_event (pure_suspend_sched_link st.(os_tasks).(task_desc_map)))
          sg.(os_event_stable).(event_list_head) (map event_link_node st.(os_events)))).
     unfold os_inv, task_inv, event_inv.
     split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
   + split_pures; dump_pre_spatial; assumption.
Qed.
