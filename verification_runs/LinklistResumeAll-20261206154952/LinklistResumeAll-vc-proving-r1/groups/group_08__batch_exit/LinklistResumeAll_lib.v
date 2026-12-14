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

Lemma resume_empty_effect__batch_exit :
  forall selected held current remaining,
    resume_queue_pending selected current remaining ->
    resume_queue_progress selected held current remaining ->
    resume_next_select current (resume_all_queue_head selected)
      remaining (resume_all_queue_head selected) ->
    resume_all_queue_effect selected held current.
Proof.
  intros selected held current remaining Hpending Hprogress Hnext.
  unfold resume_next_select in Hnext.
  destruct Hnext as [[-> _]|[first [tail [d [_ [_ [Hneq _]]]]]]].
  2: contradiction Hneq; reflexivity.
  specialize (Hprogress current Hpending).
  apply Hprogress.
  destruct selected as [p|p|p]; simpl in *.
  - destruct Hpending as [m [Hfind Hempty]].
    eapply mutex_delete_resume_nil; eauto.
  - reflexivity.
  - destruct Hpending as [e [Hin [Haddr Hempty]]].
    exists e. repeat split; assumption || reflexivity.
Qed.

Lemma resume_empty_exec__batch_exit :
  forall sg selected before held current X,
    Crtos_RTrans before held ->
    current_task_running held ->
    resume_all_queue_effect selected held current ->
    monadesafe_lib.safeExec (LastSeen before) (abs_resume_all_queue sg selected) X ->
    monadesafe_lib.safeExec (LastSeen current) (MonadErr.ret KOK) X.
Proof.
  intros sg selected before held current X HR Hrun Heffect Hsafe.
  unfold abs_resume_all_queue in Hsafe.
  apply monadesafe_lib.safeExec_assertS_seq in Hsafe.
  eapply (monadesafe_lib.highstependret_derive _ _ KOK
            (fun _ => LastSeen current)); [|exact Hsafe].
  unfold monadesafe_lib.hs_eval.
  intros states [_ Hseen].
  exists (Crtos_RTrans current). split; [|unfold LastSeen; intro z; split; intro H; exact H].
  eapply task_atomic_cmd_intro.
  - apply (proj2 (Hseen held)). exact HR.
  - exact Hrun.
  - split; [reflexivity|exact Heffect].
Qed.
