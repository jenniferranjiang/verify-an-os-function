From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
From SimpleC.SL Require Import Mem IntLib.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import MonadErr Monad MonadNotation.
Local Open Scope monad.

(** The continuation after obtaining the cached task.  This factors the approved
    abstract operation at its external getter call, without adding assumptions. *)
Definition mutex_abandon_after_get (sg : StableGlobalState) (p task : addr)
    : program (VarGlobalState -> Prop) Z :=
  assertS (mutex_runtime_entry sg p task) ;;
  outcome <- task_atomic_cmd (mutex_abandon_locked p task) ;;
  IF (snd outcome = true)
    (abs_ktask_assign ;; ret (fst outcome)) (ret (fst outcome)).

(** Encoding of the four concrete scalar fields after a local write; pending
    order and identity are kept by the existing mutex_runtime_fields operation. *)
Definition mutex_abandon_write (p value count holder priority : Z)
    (st : VarGlobalState) : VarGlobalState :=
  mutex_runtime_write p
    (fun m => mutex_runtime_fields m value count holder priority) st.

(** Continuation predicates for the two outside-critical calls. The intermediate
    state set is fixed by equality, as in the ordinary safeExec bind rule. *)
Definition mutex_abandon_get_post (sg : StableGlobalState) (p : addr)
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (task : addr) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (mutex_abandon_after_get sg p task) X.
Definition mutex_abandon_schedule_post
    (X : Z -> (VarGlobalState -> Prop) -> Prop)
    (_ : unit) (states : VarGlobalState -> Prop) : Prop :=
  safeExec (eq states) (ret KOK) X.

From Coq Require Import Lia Strings.String.

Lemma update_found__wake_transition (p : addr) (objects : MutexState)
    (m : MutexAbs) (f g : MutexAbs -> MutexAbs) :
  mutex_delete_find_addr p objects = Some m ->
  In (f m) (mutex_runtime_update p f objects) /\
  (f m = g m -> mutex_runtime_update p f objects = mutex_runtime_update p g objects).
Proof.
  induction objects as [|h t IH]; simpl; [discriminate|].
  destruct (Z.eq_dec (mutex_addr h) p); intro Hfind.
  - inversion Hfind; subst. split; [left; reflexivity|].
    intro Heq. rewrite Heq. reflexivity.
  - specialize (IH Hfind). destruct IH as [Hin Heq].
    split; [right; exact Hin|]. intro Hfg. rewrite (Heq Hfg). reflexivity.
Qed.

Lemma pending_head_nonzero__wake_transition (p : addr) :
  0 <= p -> mutex_pending_head p <> NULL_PTR.
Proof.
  intros Hp Hzero.
  assert (Ha : addr_aligned (-20) ALIGN_SIZE) by reflexivity.
  pose proof (mutex_field_offset_axiom (-20) Ha) as Hlayout.
  unfold mutex_field_offset_ok in Hlayout.
  destruct Hlayout as [_ [_ [_ [_ [_ [_ [_ [Hpend _]]]]]]]].
  assert (Heq : mutex_pending_head p = mutex_pending_head (-20)).
  { unfold mutex_pending_head in *. rewrite Hpend, Hzero. reflexivity. }
  unfold mutex_pending_head in Heq.
  apply CNotation.addr_of_arrow_field_inv in Heq.
  assert (Hconst : forall q, CNotation.eval_addr_expr
      (CNotation.RE_const q (CNotation.FET_alias "Mutex"%string)) = q).
  { intro q.
    pose proof (proj1 (assign_field_offset_axiom q)) as Hassign.
    pose proof (KTaskCNotation.eval_addr
      (CNotation.RE_addr_of
        (CNotation.LE_arrow_field
          (CNotation.RE_const q (CNotation.FET_alias "Assign"%string))
          "os_assign_ready_vector"%string)) (CNotation.FET_alias "Mutex"%string)) as Heval.
    rewrite Hassign in Heval.
    apply CNotation.eval_addr_expr_congr in Heval.
    rewrite Hassign in Heval. exact Heval. }
  rewrite !Hconst in Heq. lia.
Qed.

Lemma wake_step__wake_transition p task held original waiter rest desc after :
  mutex_delete_find_addr p (os_mutexes held) = Some original ->
  task = mutex_holder original ->
  unsigned_last_nbits (mutex_recursive_count original - 1) 8 = 0 ->
  mutex_pending_addrs original = waiter :: rest ->
  task_desc_map (os_tasks held) waiter = Some desc ->
  linklist_resume_head_effect (mutex_pending_head p)
    (mutex_abandon_write p (mutex_value original) 1 waiter (tsmCurPrio (tdSchedMember desc)) held)
    after ->
  mutex_abandon_step p task held KOK true after.
Proof.
  intros Hfound Hholder Hcount Hwaiting Hdesc Heffect.
  exists original. split; [exact Hfound|].
  right. split; [exact Hholder|]. split; [reflexivity|].
  right. split; [exact Hcount|]. right.
  exists waiter, rest, desc.
  split; [exact Hwaiting|]. split; [exact Hdesc|]. split; [reflexivity|].
  unfold mutex_abandon_write, mutex_runtime_write in Heffect |- *.
  erewrite <- (proj2 (update_found__wake_transition p (os_mutexes held) original _ _ Hfound)).
  - exact Heffect.
  - reflexivity.
Qed.

Lemma schedule__wake_transition sg p task seen held after X :
  Crtos_RTrans seen held -> current_task_running held ->
  mutex_abandon_step p task held KOK true after ->
  safeExec (LastSeen seen) (mutex_abandon_after_get sg p task) X ->
  safeExec (LastSeen after) abs_ktask_assign (mutex_abandon_schedule_post X).
Proof.
  intros Hrel Hrun Hstep Hsafe.
  unfold mutex_abandon_after_get in Hsafe.
  apply safeExec_assertS_seq in Hsafe.
  eapply (highstepbind_derive _ _ _ (KOK, true) (LastSeen after)) in Hsafe.
  2:{ intros states [_ Hstates].
      exists (Crtos_RTrans after). split.
      - eapply task_atomic_cmd_intro with (before := held).
        + unfold LastSeen in Hstates. apply (proj2 (Hstates held)). exact Hrel.
        + exact Hrun.
        + exact Hstep.
      - unfold LastSeen. intro t; split; trivial. }
  cbn [fst snd] in Hsafe.
  rewrite (if_pure_cond_true _ _ _ eq_refl) in Hsafe.
  unfold safeExec, safe in Hsafe |- *.
  destruct Hsafe as [states [Hobs Hwp]].
  exists states. split; [exact Hobs|].
  change (weakestpre (abs_ktask_assign ;; ret KOK) X states) in Hwp.
  unfold seq in Hwp.
  apply (proj1 (wp_bind abs_ktask_assign (fun _ => ret KOK) X states)) in Hwp.
  change (weakestpre abs_ktask_assign (mutex_abandon_schedule_post X) states).
  eapply wp_conseq; [|exact Hwp].
  intros [] s Hret. unfold mutex_abandon_schedule_post, safeExec, safe.
  exists s. split; [reflexivity|exact Hret].
Qed.
