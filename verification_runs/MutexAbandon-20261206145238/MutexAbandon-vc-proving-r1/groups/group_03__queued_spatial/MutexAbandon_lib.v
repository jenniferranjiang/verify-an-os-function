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

Lemma addr_eval_const__queued_spatial : forall p t,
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

Lemma dot_addr__queued_spatial : forall l f t,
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

Lemma next_address__queued_spatial : forall a,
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
  rewrite (dot_addr__queued_spatial _ "node_next"%string
    (CNotation.FET_alias "SysDoubleLinklistNode"%string)) in Hnext.
  exact Hnext.
Qed.

Lemma sched_link_inv__queued_spatial : forall a b,
  sched_link_of a = sched_link_of b -> a = b.
Proof.
  intros a b H.
  unfold sched_link_of in H.
  rewrite !(dot_addr__queued_spatial _ "sched_link"%string
    (CNotation.FET_alias "TaskDyncSchedMember"%string)) in H.
  apply CNotation.addr_of_arrow_field_inv in H.
  rewrite !addr_eval_const__queued_spatial in H.
  apply CNotation.addr_of_arrow_field_inv in H.
  now rewrite !addr_eval_const__queued_spatial in H.
Qed.

Lemma next_address_inv__queued_spatial : forall a b,
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of a) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) =
  CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field
    (CNotation.RE_const (sched_link_of b) (CNotation.FET_alias "SysDoubleLinklistNode"%string))
    "node_next"%string)) -> a = b.
Proof.
  intros a b H. apply sched_link_inv__queued_spatial.
  apply CNotation.addr_of_arrow_field_inv in H.
  now rewrite !addr_eval_const__queued_spatial in H.
Qed.

Lemma valid_next_implies_task_alignment__queued_spatial : forall a v,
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
  pose proof (next_address__queued_spatial (x - 16) Ha) as He.
  replace (x - 16 + 16) with x in He by lia.
  assert (Heq : a = x - 16).
  { apply next_address_inv__queued_spatial.
    change (x = (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (sched_link_of (x - 16)) (CNotation.FET_alias "SysDoubleLinklistNode"%string)) "node_next"%string)))).
    symmetry; exact He. }
  dump_pre_spatial. rewrite Heq. exact Ha.
Qed.

Lemma pending_head_extract__queued_spatial : forall T mutex waiter rest,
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
  prop_apply_p (valid_next_implies_task_alignment__queued_spatial waiter z).
  Intros_p Hwa.
  rewrite (dot_addr__queued_spatial _ "node_next"%string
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

Lemma pending_head_view__queued_spatial : forall T mutex waiter rest (Q : Assertion),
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
  sep_apply (pending_head_extract__queued_spatial T mutex waiter rest).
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

Lemma pend_seg__queued_spatial : forall wait objects p m x px y py,
  mutex_delete_find_addr p objects = Some m ->
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node objects) |--
   DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)) **
   wand (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)))
    (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node objects)))%sac.
Proof.
  intros wait objects. induction objects as [|n ns IH];
    intros p m x px y py Hfind; cbn [mutex_delete_find_addr] in Hfind; [discriminate|].
  destruct (Z.eq_dec (mutex_addr n) p) as [Heq | Hneq].
  - inversion Hfind; subst n.
    cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z. subst x.
    unfold store_mutex at 1.
    Intros_p Hm.
    cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
      (map mutex_wait_node (mutex_pending_addrs m))).
    apply_sepcon_adjoint.
    Exists z.
    unfold store_mutex.
    split_pure_spatial.
    + cbn [poly_store]; sepcon_assoc_change; cancel.
    + split_pures; dump_pre_spatial; tauto.
  - cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z. subst x.
    fold (DLL.dllseg (store_mutex wait) z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string)))) y py (map mutex_link_node ns)).
    sep_apply (IH p m z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string)))) y py Hfind).
    cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
      (map mutex_wait_node (mutex_pending_addrs m))).
    apply_sepcon_adjoint.
    Exists z.
    split_pure_spatial.
    + sep_apply (derivable1_wand_elim2
        (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
          (map mutex_wait_node (mutex_pending_addrs m)))
        (DLL.dllseg (store_mutex wait) z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))))
          y py (map mutex_link_node ns))).
      fold (DLL.dllseg (store_mutex wait) z ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string)))) y py (map mutex_link_node ns)).
      cbn [poly_store]; sepcon_assoc_change; cancel.
    + dump_pre_spatial; reflexivity.
Qed.

Lemma pend_dll__queued_spatial : forall wait objects p m head,
  mutex_delete_find_addr p objects = Some m ->
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node objects) |--
   DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)) **
   wand (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m)))
    (DLL.store_dll (store_mutex wait) head (map mutex_link_node objects)))%sac.
Proof.
  intros wait objects p m head Hfind.
  unfold DLL.store_dll at 1.
  Intros h pt.
  sep_apply (pend_seg__queued_spatial wait objects p m h head head pt Hfind).
  cancel (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
     (map mutex_wait_node (mutex_pending_addrs m))).
  apply_sepcon_adjoint.
  sep_apply (derivable1_wand_elim2
    (DLL.store_dll wait ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))
      (map mutex_wait_node (mutex_pending_addrs m)))
    (DLL.dllseg (store_mutex wait) h head head pt (map mutex_link_node objects))).
  unfold DLL.store_dll.
  Exists h pt.
  split_pure_spatial; [cancel|dump_pre_spatial; tauto].
Qed.

Lemma mutex_find_new_fields__queued_spatial :
  forall objects p m v c h q,
  mutex_delete_find_addr p objects = Some m ->
  mutex_delete_find_addr p
    (mutex_runtime_update p (fun m0 => mutex_runtime_fields m0 v c h q) objects) =
    Some (mutex_runtime_fields m v c h q).
Proof.
  induction objects as [|a l IH]; intros p m v c h q H; cbn in H; [discriminate|].
  cbn [mutex_runtime_update mutex_delete_find_addr].
  destruct (Z.eq_dec (mutex_addr a) p) as [Ha|Ha].
  - inversion H; subst a.
    cbn [mutex_delete_find_addr mutex_runtime_fields mutex_addr].
    destruct (Z.eq_dec (mutex_addr m) p); congruence.
  - cbn [mutex_delete_find_addr].
    destruct (Z.eq_dec (mutex_addr a) p); [contradiction|].
    exact (IH p m v c h q H).
Qed.

Lemma update_fields_compose__queued_spatial : forall objects p v c h q v' c' h' q',
  mutex_runtime_update p (fun a => mutex_runtime_fields a v' c' h' q')
    (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
  mutex_runtime_update p (fun a => mutex_runtime_fields a v' c' h' q') objects.
Proof.
  induction objects as [|a l IH]; intros; [reflexivity|].
  cbn [mutex_runtime_update].
  destruct (Z.eq_dec (mutex_addr a) p) as [Ha|Ha].
  - cbn [mutex_runtime_update mutex_runtime_fields mutex_addr].
    destruct (Z.eq_dec (mutex_addr a) p); [reflexivity|contradiction].
  - cbn [mutex_runtime_update].
    destruct (Z.eq_dec (mutex_addr a) p); [contradiction|].
    now rewrite IH.
Qed.

Lemma write_fields_compose__queued_spatial : forall st p v c h q v' c' h' q',
  mutex_abandon_write p v' c' h' q' (mutex_abandon_write p v c h q st) =
  mutex_abandon_write p v' c' h' q' st.
Proof.
  intros; unfold mutex_abandon_write, mutex_runtime_write.
  cbn [replace_mutexes os_mutexes].
  now rewrite update_fields_compose__queued_spatial.
Qed.

Lemma update_preserves_waiters__queued_spatial : forall objects p v c h q,
   mutex_waiters (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
   mutex_waiters objects.
Proof.
  unfold mutex_waiters; induction objects as [|a l IH]; intros; [reflexivity|].
  cbn [mutex_runtime_update]. destruct (Z.eq_dec (mutex_addr a) p);
    cbn [map List.concat mutex_runtime_fields mutex_pending_addrs]; [reflexivity|].
  now rewrite IH.
Qed.

Lemma update_ids__queued_spatial : forall objects p v c h q,
  map mutex_id (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
  map mutex_id objects.
Proof.
  induction objects as [|a l IH]; intros; cbn [mutex_runtime_update]; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p);
    cbn [map mutex_runtime_fields mutex_id]; [reflexivity|].
  now rewrite IH.
Qed.

Lemma update_bucket__queued_spatial : forall objects p v c h q i,
  map mutex_idnode (filter (fun m => Z.eqb (mutex_id m mod 16) (Z.of_nat i))
    (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects)) =
  map mutex_idnode (filter (fun m => Z.eqb (mutex_id m mod 16) (Z.of_nat i)) objects).
Proof.
  induction objects as [|a l IH]; intros; cbn [mutex_runtime_update]; [reflexivity|].
  destruct (Z.eq_dec (mutex_addr a) p); cbn [filter mutex_runtime_fields mutex_id];
    destruct (Z.eqb (mutex_id a mod 16) (Z.of_nat i)); cbn [map].
  - reflexivity.
  - reflexivity.
  - now rewrite IH.
  - apply IH.
Qed.

Lemma update_manager__queued_spatial : forall objects p v c h q,
  mutex_manager (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) objects) =
  mutex_manager objects.
Proof.
  intros. unfold mutex_manager. rewrite update_ids__queued_spatial.
  f_equal. apply map_ext. intro i. apply update_bucket__queued_spatial.
Qed.

Lemma update_world__queued_spatial : forall sg st p v c h q,
  os_world_wf sg st -> os_world_wf sg (mutex_abandon_write p v c h q st).
Proof.
  intros sg st p v c h q [Hc Hr Hi Hnd Hd].
  unfold mutex_abandon_write, mutex_runtime_write.
  assert (Hown :
    os_sched_owners (replace_mutexes
      (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) (os_mutexes st)) st) =
    os_sched_owners st).
  { unfold os_sched_owners. cbn [replace_mutexes os_mutexes os_assign os_tasks zombie_queue os_semaphores os_events].
    now rewrite update_preserves_waiters__queued_spatial. }
  constructor.
  - exact Hc.
  - unfold service_slot_wf in *. cbn [replace_mutexes os_recycle].
    destruct (service_phase (os_recycle st)); try assumption.
    destruct Hr as [desc Hdsc]. exists desc. destruct Hdsc; constructor; assumption.
  - eapply Forall_impl; [|exact Hi].
    intros a Ha. unfold service_slot_wf in *.
    destruct (service_phase a); try assumption.
    destruct Ha as [desc Hdsc]. exists desc. destruct Hdsc; constructor; assumption.
  - now rewrite Hown.
  - intro a. rewrite Hown. apply Hd.
Qed.

Lemma fields_seg__queued_spatial : forall wait objects p m v c h q x px y py,
  mutex_delete_find_addr p objects = Some m ->
  v = mutex_value m ->
  let F := fun a =>
    (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count a))%sac in
  let f := fun a => mutex_runtime_fields a v c h q in
  (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node objects) |--
   F m ** wand (F (f m))
     (DLL.dllseg (store_mutex wait) x px y py (map mutex_link_node (mutex_runtime_update p f objects))))%sac.
Proof.
  intros wait objects. induction objects as [|n ns IH];
    intros p m v c h q x px y py Hfind Hv;
    cbn [mutex_delete_find_addr] in Hfind; [discriminate|].
  cbn [mutex_runtime_update].
  destruct (Z.eq_dec (mutex_addr n) p) as [Heq|Hneq].
  - inversion Hfind; subst n v.
    cbn [map DLL.dllseg mutex_runtime_fields mutex_link_node mutex_addr getPtr getData].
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
  - cbn [map DLL.dllseg mutex_link_node getPtr getData].
    Intros z. subst x.
    fold (DLL.dllseg (store_mutex wait) z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py (map mutex_link_node ns)).
    pose proof (IH p m v c h q z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py Hfind Hv) as Hcells.
    cbv zeta in Hcells.
    sep_apply Hcells.
    cancel (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority m)).
    cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr m) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count m)).
    apply_sepcon_adjoint.
    Exists z.
    split_pure_spatial.
    + fold (DLL.dllseg (store_mutex wait) z (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr n) (CNotation.FET_alias "Mutex"%string)) "link"%string))) y py (map mutex_link_node (mutex_runtime_update p (fun a => mutex_runtime_fields a v c h q) ns))).
      match goal with
      | |- (?pre |-- _)%sac =>
          match pre with
          | context [wand ?P ?Q] => sep_apply_r_atomic (derivable1_wand_elim2 P Q)
          end
      end.
      cbn [poly_store]; sepcon_assoc_change; cancel.
    + dump_pre_spatial; reflexivity.
Qed.

Lemma fields_dll__queued_spatial : forall wait objects p m v c h q head,
  mutex_delete_find_addr p objects = Some m ->
  v = mutex_value m ->
  let F := fun a =>
    (store_ptr (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "holder"%string))) (mutex_holder a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "origin_prio"%string))) (mutex_original_priority a) **
     store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr a) (CNotation.FET_alias "Mutex"%string)) "recursive_cnt"%string))) (mutex_recursive_count a))%sac in
  let f := fun a => mutex_runtime_fields a v c h q in
  (DLL.store_dll (store_mutex wait) head (map mutex_link_node objects) |--
   F m ** wand (F (f m))
     (DLL.store_dll (store_mutex wait) head (map mutex_link_node (mutex_runtime_update p f objects))))%sac.
Proof.
  intros wait objects p m v c h q head Hfind Hv.
  cbv zeta.
  unfold DLL.store_dll at 1.
  Intros first last.
  pose proof (fields_seg__queued_spatial wait objects p m v c h q first head head last Hfind Hv) as Hcells.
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
    (* Physical link addresses and thus their nonzero facts are preserved. *)
    match goal with
    | H : _ /\ _ /\ _ /\ _ |- _ =>
        let Hshape := fresh "Hshape" in
        pose proof H as Hshape; destruct Hshape as [Ha [Hb [Hc Hnz]]]
    end.
    repeat split; try assumption.
    clear - Hnz.
    induction objects as [|n ns IH]; cbn [mutex_runtime_update map] in *; [constructor|].
    destruct (Z.eq_dec (mutex_addr n) p).
    + inversion Hnz; subst. constructor; assumption.
    + inversion Hnz; subst. constructor.
      * assumption.
      * fold (map mutex_link_node (mutex_runtime_update p
          (fun a => mutex_runtime_fields a v c h q) ns)).
        apply IH. assumption.
Qed.

Lemma task_prio_cell__queued_spatial : forall task desc,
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
  { apply sched_link_inv__queued_spatial. symmetry. assumption. }
  subst task0.
  cancel (store_uchar (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "cur_prio"%string))) (tsmCurPrio (tdSchedMember desc))).
  apply_sepcon_adjoint.
  unfold store_published_task, store_task_descriptor, store_task_sched_member.
  Exists task.
  split_pure_spatial.
  - cbn [poly_store]; sepcon_assoc_change; cancel.
  - split_pures; dump_pre_spatial; tauto.
Qed.


Lemma task_prio_map__queued_spatial : forall T task desc,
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
  pose proof (task_prio_cell__queued_spatial task desc) as Hcell.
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

Lemma update_task_world__queued_spatial : forall st p v c h q,
  task_world_wf st -> task_world_wf (mutex_abandon_write p v c h q st).
Proof. intros st p v c h q H; destruct H; constructor; assumption. Qed.
