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
