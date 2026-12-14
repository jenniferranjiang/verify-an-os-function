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

From Coq Require Import Lia.

Lemma same_id_in_bucket__specs_and_constants :
  forall (nodes : list IdNodeAbs) id p q,
    NoDup (IDNode.idnode_ids nodes) ->
    In (Build_IdNodeAbs id p) nodes ->
    In (Build_IdNodeAbs id q) nodes ->
    p = q.
Proof.
  induction nodes as [|node tail IH]; intros id p q Hnd Hp Hq.
  - contradiction.
  - change (NoDup (idnode_id node :: IDNode.idnode_ids tail)) in Hnd.
    inversion Hnd as [|? ? Hnot Htail]; subst.
    destruct Hp as [Hp|Hp], Hq as [Hq|Hq].
    + congruence.
    + subst node. exfalso. apply Hnot.
      unfold IDNode.idnode_ids. exact (in_map idnode_id _ _ Hq).
    + subst node. exfalso. apply Hnot.
      unfold IDNode.idnode_ids. exact (in_map idnode_id _ _ Hp).
    + eapply IH; eauto.
Qed.

Lemma task_id_lookup_unique__specs_and_constants :
  forall sg st id t,
    get_task_with_idnode_success sg st id t ->
    os_inv sg st |-- “ forall u, get_task_with_idnode_success sg st id u -> u = t ”.
Proof.
  intros sg st id t Ht.
  unfold os_inv, task_inv, IDNode.store_idmanager.
  Intros_p Hworld. Intros_p Htasks. Intros_p Hbuckets.
  dump_pre_spatial.
  intros u Hu.
  unfold get_task_with_idnode_success in Ht, Hu.
  destruct Ht as [_ [_ [p [Hp [HinP _]]]]].
  destruct Hu as [_ [_ [q [Hq [HinQ _]]]]].
  destruct Hbuckets as [_ [_ [_ [Hnodes _]]]].
  assert (Hnd : NoDup (IDNode.idnode_ids
    (Znth (IDNode.idmanager_bucket_index sg.(os_task_stable).(task_stable_ids) id)
      st.(os_tasks).(task_idmanager_abs).(idbuckets) nil))).
  { unfold Znth.
    match goal with |- context [nth ?i ?buckets nil] =>
      destruct (Compare_dec.lt_dec i (List.length buckets)) as [Hlt|Hge];
      [pose proof ((proj1 (@Forall_nth _ _ _)) Hnodes i nil Hlt) as Hbucket
      |rewrite nth_overflow by lia]
    end.
    - destruct Hbucket as [[_ Hnd] _]. exact Hnd.
    - constructor. }
  pose proof (same_id_in_bucket__specs_and_constants _ _ _ _ Hnd HinP HinQ) as Heq.
  subst p q.
  apply CNotation.addr_of_arrow_field_inv in Heq.
  assert (Hconst : forall a,
    CNotation.eval_addr_expr (CNotation.RE_const a (CNotation.FET_alias "TaskDescriptor")) = a).
  { intro a.
    pose proof (proj1 (assign_field_offset_axiom a)) as Hrep.
    lazymatch type of Hrep with
    | CNotation.eval_addr_expr ?R = _ =>
      pose proof (StructFieldOffsetAxiom.KTaskCNotation.eval_addr R
        (CNotation.FET_alias "TaskDescriptor")) as Hcast
    end.
    rewrite Hrep in Hcast.
    apply CNotation.eval_addr_expr_congr in Hcast.
    now rewrite Hrep in Hcast. }
  rewrite !Hconst in Heq.
  symmetry. exact Heq.
Qed.
