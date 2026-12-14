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

From Coq Require Import Sorting.Permutation micromega.Lia.

Lemma dll_focus__registered_id : forall {A} (P : addr -> A -> Assertion) l n x px y py,
 In n l ->
 DLL.dllseg P x px y py l |--
 P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.dllseg P x px y py l).
Proof.
 intros A P l. induction l as [|a l IH]; intros n x px y py H; simpl in H; [contradiction|].
 destruct H as [<-|H].
 - cbn [DLL.dllseg]. Intros z. subst x.
   cancel (P (getPtr a) (getData a)).
   apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
   Exists z. split_pure_spatial; [fold (DLL.dllseg P z (getPtr a) y py l); cancel (P (getPtr a) (getData a)); cancel (DLL.dllseg P z (getPtr a) y py l); cancel| split_pures; dump_pre_spatial; auto].
 - cbn [DLL.dllseg]. Intros z. subst x.
   sep_apply_l_atomic (IH n z (getPtr a) y py H).
   cancel (P (getPtr n) (getData n)).
   apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
   sep_apply_l_atomic (derivable1_wand_elim2 (P (getPtr n) (getData n)) (DLL.dllseg P z (getPtr a) y py l)).
   Exists z. split_pure_spatial; [fold (DLL.dllseg P z (getPtr a) y py l); cancel (P (getPtr a) (getData a)); cancel (DLL.dllseg P z (getPtr a) y py l); cancel| split_pures; dump_pre_spatial; auto].
Qed.

Lemma bucket_focus__registered_id : forall head nodes node,
 In node nodes ->
 IDNode.store_idbucket head nodes |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket head nodes).
Proof.
 intros head nodes node Hin. destruct nodes as [|a ns]; [contradiction|].
 unfold IDNode.store_idbucket, IDNode.store_idnodes, DLL.store_dll.
 Intros x y.
 sep_apply (dll_focus__registered_id IDNode.store_idnode (IDNode.idnodes_to_dll (a::ns))
   (IDNode.idnode_to_dll node) x head head y (in_map _ _ _ Hin)).
 cbn [getPtr getData IDNode.idnode_to_dll].
 cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
 apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
 sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
   (DLL.dllseg IDNode.store_idnode x head head y (IDNode.idnodes_to_dll (a::ns)))).
 Exists x y. split_pure_spatial.
 - cancel (DLL.dllseg IDNode.store_idnode x head head y (IDNode.idnodes_to_dll (a::ns))). cancel.
 - split_pures; dump_pre_spatial; auto.
Qed.

Lemma buckets_focus__registered_id : forall ht i bs node,
 In node (List.concat bs) ->
 IDNode.store_idbucket_list ht i bs |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket_list ht i bs).
Proof.
 intros ht i bs. revert i. induction bs as [|b bs IH]; intros i node H.
 - contradiction.
 - simpl in H. apply in_app_iff in H. unfold IDNode.store_idbucket_list at 1; fold IDNode.store_idbucket_list.
   destruct H as [H|H].
   + sep_apply (bucket_focus__registered_id (ht+i*sizeof("SysDoubleLinklistNode")) b node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket (ht+i*sizeof("SysDoubleLinklistNode")) b)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*sizeof("SysDoubleLinklistNode")) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
   + sep_apply (IH (i+1) node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket_list ht (i+1) bs)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*sizeof("SysDoubleLinklistNode")) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
Qed.

Lemma in_Znth__registered_id : forall {A} (l:list A) a d,
 In a l -> exists i, 0<=i<Zlength l /\ Znth i l d = a.
Proof.
 intros A l. induction l as [|b l IH]; intros a d H; [contradiction|].
 destruct H as [<-|H].
 - exists 0. split; [rewrite Zlength_cons; pose proof (Zlength_nonneg l); lia|reflexivity].
 - destruct (IH a d H) as [i [Hr He]]. exists (i+1).
   split; [rewrite Zlength_cons; lia|].
   rewrite Znth_cons by lia. replace (i+1-1) with i by lia. exact He.
Qed.

Lemma bucket_pure__registered_id : forall sm m n,
 IDNode.idbuckets_ok (idmax sm) (hoffset sm) (idlist m) (idbuckets m) ->
 In n (List.concat (idbuckets m)) ->
 0 <= idnode_id n < idmax sm /\
 IDNode.idmanager_query m (idnode_id n) = true /\
 In n (Znth (IDNode.idmanager_bucket_index sm (idnode_id n)) (idbuckets m) nil).
Proof.
 intros sm m n Hok Hin.
 destruct Hok as [Hoff [Hlen [Hids [Hnodes [Hidx Hperm]]]]].
 assert (HidIn : In (idnode_id n) (idlist m)).
 { eapply Permutation_in; [exact Hperm|]. apply in_map. exact Hin. }
 split.
 - destruct Hids as [Hb _]. apply (proj1 (Forall_forall _ _) Hb _ HidIn).
 - split.
   + unfold IDNode.idmanager_query. apply IDNode.id_in_ids_true_iff. exact HidIn.
   + apply in_concat in Hin. destruct Hin as [bucket [Hb Hn]].
     destruct (in_Znth__registered_id _ bucket nil Hb) as [i [Hi He]].
     pose proof (IDNode.idbuckets_index_ok_Znth (hoffset sm) 0 (idbuckets m) i Hi Hidx) as Hfor.
     rewrite He in Hfor. apply (proj1 (Forall_forall _ _) Hfor) in Hn as Heq.
     unfold IDNode.idmanager_bucket_index. rewrite Heq. replace (0+i) with i by lia. rewrite He. exact Hn.
Qed.

Lemma id_addr__registered_id : forall t, &((( &(t # "TaskDescriptor" ->ₛ "id"))) # "IdNode" ->ₛ "id") = &(t # "TaskDescriptor" ->ₛ "id" .ₛ "id").
Proof. intros. csimpl. reflexivity. Qed.

Lemma node_close__registered_id : forall node,
 idnode_addr node <> 0 ->
 (&(((idnode_addr node)) # "IdNode" ->ₛ "id") # UShort |-> idnode_id node) |--
 IDNode.store_idnode (IDNode.idnode_link node) node.
Proof. intros. unfold IDNode.store_idnode. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; auto]. Qed.

Lemma borrow_registered_task_id__registered_id : forall sg st task d,
  task_desc_map (os_tasks st) task = Some d ->
  os_inv sg st |--
  EX task_id : Z,
    “ 0 <= task_id ” && “ task_id < 65536 ” &&
    “ get_task_with_idnode_success sg st task_id task ” &&
    ((&(task # "TaskDescriptor" ->ₛ "id" .ₛ "id") # UShort |-> task_id) **
     mutex_resume_id_restore sg st task task_id).
Proof.
  intros sg st target desc Hlookup.
  unfold os_inv at 1. Intros.
  unfold task_inv at 1. Intros.
  pose proof (task_wf_map_present st H0 target desc Hlookup) as Ht.
  assert (Haddr : In (&(target # "TaskDescriptor" ->ₛ "id")) (map idnode_addr (task_id_nodes st))).
  { eapply Permutation.Permutation_in; [apply Permutation.Permutation_sym; exact (task_wf_id_nodes st H0)|].
    apply in_map_iff. exists target. split; [reflexivity|exact Ht]. }
  apply in_map_iff in Haddr. destruct Haddr as [node [Haddr Hnode]].
  unfold IDNode.store_idmanager at 1. Intros.
  pose proof (bucket_pure__registered_id _ _ node H1 Hnode) as [Hbounds [Hquery Hbucket]].
  unfold IDNode.store_idbuckets at 1.
  sep_apply_l_atomic (buckets_focus__registered_id (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st))) node Hnode).
  unfold IDNode.store_idnode at 1. Intros.
  prop_apply_p (store_ushort_range (&(((idnode_addr node)) # "IdNode" ->ₛ "id")) (idnode_id node)).
  Intros.
  Exists (idnode_id node).
  split_pure_spatial.
  - rewrite Haddr, id_addr__registered_id.
    cancel (&(target # "TaskDescriptor" ->ₛ "id" .ₛ "id") # UShort |-> idnode_id node).
    unfold mutex_resume_id_restore.
    apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
    rewrite <- id_addr__registered_id, <- Haddr.
    sep_apply_l_atomic (node_close__registered_id node (proj1 H2)).
    sep_apply_l_atomic (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
      (IDNode.store_idbucket_list (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st))))).
    unfold os_inv, task_inv, IDNode.store_idmanager, IDNode.store_idbuckets.
    split_pure_spatial.
    + cancel (IDNode.store_idbucket_list (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st)))). cancel.
    + split_pures; dump_pre_spatial; auto.
  - split_pures; dump_pre_spatial; try assumption; try lia.
    unfold get_task_with_idnode_success.
    split; [exact Hbounds|]. split; [exact Hquery|].
    exists (idnode_addr node). split; [exact Haddr|].
    split; [destruct node; exact Hbucket|exact Ht].
Qed.
