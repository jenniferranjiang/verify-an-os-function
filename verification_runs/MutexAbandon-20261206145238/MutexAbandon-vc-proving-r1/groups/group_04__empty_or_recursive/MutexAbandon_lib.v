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

From Coq Require Import micromega.Lia Strings.String.

Lemma safe_noschedule__empty_or_recursive sg p cached seen held released X :
  safeExec (LastSeen seen) (mutex_abandon_after_get sg p cached) X ->
  Crtos_RTrans seen held ->
  current_task_running held ->
  mutex_abandon_step p cached held KOK false released ->
  safeExec (LastSeen released) (ret KOK) X.
Proof.
  intros [states [Hseen Hsafe]] Hrel Hrun Hstep.
  change (weakestpre (mutex_abandon_after_get sg p cached) X states) in Hsafe.
  unfold mutex_abandon_after_get in Hsafe.
  apply (proj1 (@wp_bind _ unit Z _ _ X states)) in Hsafe.
  apply (proj1 (@wp_assertS _ _ _ states)) in Hsafe.
  destruct Hsafe as [_ Hsafe].
  change (weakestpre
    (outcome <- task_atomic_cmd (mutex_abandon_locked p cached) ;;
      IF (snd outcome = true) (abs_ktask_assign ;; ret (fst outcome)) (ret (fst outcome))) X states)
    in Hsafe.
  apply (proj1 (@wp_bind _ (Z * bool) Z _ _ X states)) in Hsafe.
  assert (Hs : states held) by (apply (proj2 (Hseen held)); exact Hrel).
  pose proof (task_atomic_cmd_intro (mutex_abandon_locked p cached)
    states held (KOK, false) released Hs Hrun Hstep) as Hnormal.
  destruct Hsafe as [_ Hall].
  specialize (Hall _ _ Hnormal).
  cbn [fst snd] in Hall.
  change (weakestpre
     (if_else (fun _ : VarGlobalState -> Prop => false = true)
       (abs_ktask_assign ;; ret KOK) (ret KOK))
     X (Crtos_RTrans released)) in Hall.
  pose proof (program_wp_equiv _ _ (if_pure_cond_false (false = true)
       (abs_ktask_assign ;; ret KOK) (ret KOK) ltac:(discriminate))
       X X eq_refl (Crtos_RTrans released) (Crtos_RTrans released) eq_refl) as Hiff.
  apply (proj1 Hiff) in Hall.
  exists (Crtos_RTrans released).
  split; [unfold LastSeen; intro st; reflexivity|].
  exact Hall.
Qed.

Lemma runtime_fields_agree__empty_or_recursive p m ms f g :
  mutex_delete_find_addr p ms = Some m ->
  f m = g m ->
  mutex_runtime_update p f ms = mutex_runtime_update p g ms.
Proof.
  induction ms as [|a ms IH]; simpl; [discriminate|].
  destruct (Z.eq_dec (mutex_addr a) p).
  - intros H F. injection H as H; subst a. now rewrite F.
  - intros H F. f_equal. now apply IH.
Qed.

Lemma triple_dllseg__empty_or_recursive wait ms p m v h q x px y py :
  mutex_delete_find_addr p ms = Some m ->
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node ms) |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
      store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
      store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (DLL.dllseg (store_mutex wait) x px y py
      (map mutex_link_node
        (mutex_runtime_update p
          (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms))))%sac.
Proof.
  revert x px y py.
  induction ms as [|a ms IH]; intros x px y py Hfind; [discriminate|].
  cbn [mutex_delete_find_addr mutex_runtime_update] in *.
  destruct (Z.eq_dec (mutex_addr a) p) as [Heq|Hneq].
  - injection Hfind as Hfind; subst m.
    cbn [map DLL.dllseg mutex_link_node getPtr getData]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms)).
    unfold store_mutex at 1. Intros_p Hpayload.
    rewrite Heq in *.
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value a)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a)).
    apply_sepcon_adjoint.
    Exists z. unfold store_mutex.
    cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count mutex_holder
      mutex_original_priority mutex_pending_addrs].
    split_pure_spatial.
    + rewrite Heq.
      fold (store_mutex wait).
      fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms)).
      sepcon_right_assoc; cancel.
      change (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms) |--
              DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms))%sac.
      cancel.
    + split_pures; dump_pre_spatial; rewrite ?Heq; tauto.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData]. Intros z.
    fold (DLL.dllseg (store_mutex wait) z x y py (map mutex_link_node ms)).
    sep_apply_l_atomic (IH z x y py Hfind).
    cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    apply_sepcon_adjoint.
    Exists z. split_pure_spatial.
    + fold (DLL.dllseg (store_mutex wait) z x y py
        (map mutex_link_node
          (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms))).
      sep_apply_r_atomic (derivable1_wand_elim2
        (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
          store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
          store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
        (DLL.dllseg (store_mutex wait) z x y py
          (map mutex_link_node
            (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms)))).
      sepcon_right_assoc; cancel.
    + split_pures; dump_pre_spatial; assumption.
Qed.

Lemma triple_find__empty_or_recursive ms p m v c h q :
  mutex_delete_find_addr p ms = Some m ->
  mutex_delete_find_addr p
    (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) ms) =
  Some (mutex_runtime_fields m v c h q).
Proof.
  induction ms as [|a ms IH]; simpl; [discriminate|].
  destruct (Z.eq_dec (mutex_addr a) p) as [E|E].
  - intro H. injection H as <-. simpl.
    destruct (Z.eq_dec (mutex_addr a) p); congruence.
  - intro H. simpl. destruct (Z.eq_dec (mutex_addr a) p); [congruence|].
    now apply IH.
Qed.

Lemma triple_update_twice__empty_or_recursive ms p v c h q v' h' q' :
  mutex_runtime_update p
     (fun a => mutex_runtime_fields a v' (mutex_recursive_count a) h' q')
     (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) ms) =
  mutex_runtime_update p (fun a => mutex_runtime_fields a v' c h' q') ms.
Proof.
  induction ms as [|a ms IH]; simpl; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p) as [E|E];
    cbn [mutex_runtime_update mutex_runtime_fields mutex_addr mutex_recursive_count].
  - destruct (Z.eq_dec (mutex_addr a) p); [reflexivity|congruence].
  - destruct (Z.eq_dec (mutex_addr a) p); [congruence|].
    now rewrite IH.
Qed.

Lemma triple_map__empty_or_recursive
    {A : Type} (f : MutexAbs -> A) p v h q ms :
  (forall a, f (mutex_runtime_fields a v (mutex_recursive_count a) h q) = f a) ->
  map f (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms) =
  map f ms.
Proof.
  intros H. induction ms as [|a ms IH]; simpl; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p); simpl; [now rewrite H|now rewrite IH].
Qed.

Lemma triple_manager__empty_or_recursive p v h q ms :
  mutex_manager (mutex_runtime_update p
    (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms) = mutex_manager ms.
Proof.
  unfold mutex_manager. f_equal.
  - apply triple_map__empty_or_recursive. reflexivity.
  - apply map_ext. intro k.
    induction ms as [|a ms IH]; simpl; [reflexivity|].
    destruct (Z.eq_dec (mutex_addr a) p); simpl;
    destruct (Z.eqb (mutex_id a mod 16) (Z.of_nat k)); simpl;
    now try rewrite IH.
Qed.

Lemma triple_os_wf__empty_or_recursive sg st p v h q :
  os_world_wf sg st ->
  os_world_wf sg (mutex_runtime_write p
    (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st).
Proof.
  set (updated := mutex_runtime_write p
    (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st).
  assert (Howners : os_sched_owners updated = os_sched_owners st).
  { unfold updated, os_sched_owners, mutex_runtime_write, replace_mutexes, mutex_waiters.
    cbn [os_tasks os_assign zombie_queue os_semaphores os_events os_mutexes].
    rewrite triple_map__empty_or_recursive; reflexivity. }
  intros H. destruct H as [Hctx Hrec Hidle Hdup Hdom].
  constructor; try assumption.
  - unfold service_slot_wf in *. cbn [updated mutex_runtime_write replace_mutexes os_recycle].
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hrec as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - eapply List.Forall_impl; [|exact Hidle]. intros a Ha.
    unfold service_slot_wf in *. destruct (service_phase a); try assumption.
    destruct Ha as [desc Hd]. exists desc. destruct Hd. constructor; assumption.
  - now rewrite Howners.
  - intro t. rewrite Howners. apply Hdom.
Qed.

Lemma triple_nonzero__empty_or_recursive p v h q ms :
  DLL.dll_nodes_nonzero (map mutex_link_node ms) ->
  DLL.dll_nodes_nonzero
    (map mutex_link_node
      (mutex_runtime_update p (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) ms)).
Proof.
  unfold DLL.dll_nodes_nonzero.
  induction ms as [|a ms IH]; simpl; [tauto|].
  intro H. inversion H as [|? ? Hfirst Hrest]; subst.
  destruct (Z.eq_dec (mutex_addr a) p); simpl; constructor;
    first [exact Hfirst | exact Hrest | now apply IH].
Qed.

Lemma triple_os_borrow__empty_or_recursive sg st p m v h q :
  mutex_delete_find_addr p (os_mutexes st) = Some m ->
  (os_inv sg st |--
  store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m) **
  store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m) **
  store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m) **
  wand
    (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
     store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)
    (os_inv sg (mutex_runtime_write p
      (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st)))%sac.
Proof.
  intro Hfind.
  unfold os_inv at 1. Intros_p Hwf.
  unfold mutex_inv at 1. Intros_p Hctx.
  unfold DLL.store_dll at 1. Intros nh pt.
  set (wait := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (hd := mutex_list_head (os_mutex_stable sg)).
  sep_apply_l_atomic (triple_dllseg__empty_or_recursive wait (os_mutexes st)
    p m v h q nh hd hd pt Hfind).
  cancel (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) (mutex_value m)).
  cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
  apply_sepcon_adjoint.
  unfold os_inv, mutex_inv.
  cbn [mutex_runtime_write replace_mutexes os_mutexes os_tasks os_events
       os_semaphores os_dataqueues os_tick os_assign os_delays zombie_queue
       os_recycle os_idle os_isr os_exstatus].
  rewrite triple_manager__empty_or_recursive.
  unfold DLL.store_dll at 1.
  Exists nh pt.
  split_pure_spatial.
  - fold wait hd. sepcon_right_assoc. sep_apply_r_atomic (derivable1_wand_elim2
      (store_ushort (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "val"%string))) v **
       store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "holder"%string))) h **
       store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const p (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) q)%sac
      (DLL.dllseg (store_mutex wait) nh hd hd pt
        (map mutex_link_node (mutex_runtime_update p
          (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) (os_mutexes st))))).
    set (updated := mutex_runtime_write p
      (fun a => mutex_runtime_fields a v (mutex_recursive_count a) h q) st).
    change (tick_inv sg updated) with (tick_inv sg st).
    change (delay_inv sg updated) with (delay_inv sg st).
    change (assign_inv sg updated) with (assign_inv sg st).
    change (exstatus_inv sg updated) with (exstatus_inv sg st).
    unfold task_inv.
    Intros_p Htask.
    split_pure_spatial.
    + cbn [updated mutex_runtime_write replace_mutexes os_tasks].
      sepcon_right_assoc; cancel.
    + split_pures; dump_pre_spatial.
      destruct Htask. constructor; assumption.
  - split_pures; dump_pre_spatial;
    try assumption; try solve [apply triple_os_wf__empty_or_recursive; assumption];
    destruct H as [Hhd [Hpt [Hnh Hnon]]].
    split; [exact Hhd|]. split; [exact Hpt|]. split; [exact Hnh|].
    apply triple_nonzero__empty_or_recursive. exact Hnon.
Qed.
