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

From Coq Require Import Strings.String Sorting.Permutation micromega.Lia.

Lemma dll_focus__rollback : (forall {A} (P : addr -> A -> Assertion) l n x px y py,
 In n l ->
 DLL.dllseg P x px y py l |--
 P (getPtr n) (getData n) ** (P (getPtr n) (getData n) -* DLL.dllseg P x px y py l))%sac.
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

Lemma bucket_focus__rollback : (forall head nodes node,
 In node nodes ->
 IDNode.store_idbucket head nodes |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket head nodes))%sac.
Proof.
 intros head nodes node Hin. destruct nodes as [|a ns]; [contradiction|].
 unfold IDNode.store_idbucket, IDNode.store_idnodes, DLL.store_dll.
 Intros x y.
 sep_apply (dll_focus__rollback IDNode.store_idnode (IDNode.idnodes_to_dll (a::ns))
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

Lemma buckets_focus__rollback : (forall ht i bs node,
 In node (List.concat bs) ->
 IDNode.store_idbucket_list ht i bs |--
 IDNode.store_idnode (IDNode.idnode_link node) node **
 (IDNode.store_idnode (IDNode.idnode_link node) node -* IDNode.store_idbucket_list ht i bs))%sac.
Proof.
 intros ht i bs. revert i. induction bs as [|b bs IH]; intros i node H.
 - contradiction.
 - simpl in H. apply in_app_iff in H. unfold IDNode.store_idbucket_list at 1; fold IDNode.store_idbucket_list.
   destruct H as [H|H].
   + sep_apply (bucket_focus__rollback (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
   + sep_apply (IH (i+1) node H).
     cancel (IDNode.store_idnode (IDNode.idnode_link node) node).
     apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
     sep_apply (derivable1_wand_elim2 (IDNode.store_idnode (IDNode.idnode_link node) node)
       (IDNode.store_idbucket_list ht (i+1) bs)).
     cbn [IDNode.store_idbucket_list].
     cancel (IDNode.store_idbucket (ht+i*(KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "SysDoubleLinklistNode"%string))) b).
     cancel (IDNode.store_idbucket_list ht (i+1) bs).
Qed.

Lemma in_Znth__rollback : forall {A} (l:list A) a d,
 In a l -> exists i, 0<=i<Zlength l /\ Znth i l d = a.
Proof.
 intros A l. induction l as [|b l IH]; intros a d H; [contradiction|].
 destruct H as [<-|H].
 - exists 0. split; [rewrite Zlength_cons; pose proof (Zlength_nonneg l); lia|reflexivity].
 - destruct (IH a d H) as [i [Hr He]]. exists (i+1).
   split; [rewrite Zlength_cons; lia|].
   rewrite Znth_cons by lia. replace (i+1-1) with i by lia. exact He.
Qed.

Lemma bucket_pure__rollback : forall sm m n,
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
     destruct (in_Znth__rollback _ bucket nil Hb) as [i [Hi He]].
     pose proof (IDNode.idbuckets_index_ok_Znth (hoffset sm) 0 (idbuckets m) i Hi Hidx) as Hfor.
     rewrite He in Hfor. apply (proj1 (Forall_forall _ _) Hfor) in Hn as Heq.
     unfold IDNode.idmanager_bucket_index. rewrite Heq. replace (0+i) with i by lia. rewrite He. exact Hn.
Qed.

Lemma id_addr__rollback : (forall t, (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (t) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string))) (CNotation.FET_alias "IdNode"%string)) "id"%string))) = (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (t) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string))))%sac.
Proof.
  intros t.
  apply CNotation.eval_addr_expr_congr.
  eapply CNotation.rvalue_expr_equiv_trans.
  - apply CNotation.RE_addr_of_congr.
    apply CNotation.LE_arrow_field_congr; [apply eval_addr | reflexivity].
  - apply CNotation.rvalue_expr_equiv_sym. apply addr_of_arrow_field.
Qed.

Lemma node_close__rollback : (forall node,
 idnode_addr node <> 0 ->
 ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (idnode_addr node) (CNotation.FET_alias "IdNode"%string)) "id"%string))) # UShort |-> idnode_id node) |--
 IDNode.store_idnode (IDNode.idnode_link node) node)%sac.
Proof. intros. unfold IDNode.store_idnode. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; auto]. Qed.

Lemma borrow_registered_task_id__rollback : (forall sg st task d,
  task_desc_map (os_tasks st) task = Some d ->
  os_inv sg st |--
  EX task_id : Z,
    “ 0 <= task_id ” && “ task_id < 65536 ” &&
    “ get_task_with_idnode_success sg st task_id task ” &&
    (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string))) # UShort |-> task_id) **
     wand (store_ushort ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (task) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string)))) task_id) (os_inv sg st)))%sac.
Proof.
  intros sg st target desc Hlookup.
  unfold os_inv at 1. Intros.
  unfold task_inv at 1. Intros.
  pose proof (task_wf_map_present st H0 target desc Hlookup) as Ht.
  assert (Haddr : (In ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (target) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string)))) (map idnode_addr (task_id_nodes st)))%sac).
  { eapply Permutation.Permutation_in; [apply Permutation.Permutation_sym; exact (task_wf_id_nodes st H0)|].
    apply in_map_iff. exists target. split; [reflexivity|exact Ht]. }
  apply in_map_iff in Haddr. destruct Haddr as [node [Haddr Hnode]].
  unfold IDNode.store_idmanager at 1. Intros.
  pose proof (bucket_pure__rollback _ _ node H1 Hnode) as [Hbounds [Hquery Hbucket]].
  unfold IDNode.store_idbuckets at 1.
  sep_apply_l_atomic (buckets_focus__rollback (htable (task_stable_ids (os_task_stable sg))) 0 (idbuckets (task_idmanager_abs (os_tasks st))) node Hnode).
  unfold IDNode.store_idnode at 1. Intros.
  prop_apply_p ((store_ushort_range ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (idnode_addr node) (CNotation.FET_alias "IdNode"%string)) "id"%string)))) (idnode_id node))%sac).
  Intros.
  Exists (idnode_id node).
  split_pure_spatial.
  - rewrite Haddr, id_addr__rollback.
    cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (target) (CNotation.FET_alias "TaskDescriptor"%string)) "id"%string) "id"%string))) # UShort |-> idnode_id node)%sac).
    apply (proj1 (derivable1_wand_sepcon_adjoint _ _ _)).
    rewrite <- id_addr__rollback, <- Haddr.
    sep_apply_l_atomic (node_close__rollback node (proj1 H2)).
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

Lemma borrow_exstatus__rollback : (forall sg held p desc value,
  task_desc_map (os_tasks held) p = Some desc ->
  os_inv sg held |--
  ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> tdExstatus desc) **
  wand (store_int ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string)))) value)
    (os_inv sg (mutex_task_status p value held)))%sac.
Proof.
  intros global initial target0 descriptor value Htarget.
  set (up := fun p d st => replace_task_desc_map
     (update_task_desc_map p (set_task_desc_exstatus d value)
       (task_desc_map (os_tasks st))) st).
  assert (Hmapnew : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d -> T q = Some e ->
    exists e', update_task_desc_map p (set_task_desc_exstatus d value) T q = Some e' /\
      e'.(tdSchedMember) = e.(tdSchedMember) /\
      e'.(tdBaseInfo) = e.(tdBaseInfo)).
  { intros T p d  q e Hp Hq.
    unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne].
    - rewrite Hp in Hq. inversion Hq; subst e.
      exists (set_task_desc_exstatus d value); simpl; tauto.
    - exists e; tauto. }
  assert (Hmapold : forall (T : Z -> option TaskDescriptorAbs) p d  q e,
    T p = Some d ->
    update_task_desc_map p (set_task_desc_exstatus d value) T q = Some e ->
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
    assign_world_wf (update_task_desc_map p (set_task_desc_exstatus d value) T) a).
  { intros T p d  a Hlookup Hwf.
    destruct Hwf as [Hrun Hready]. constructor.
    - destruct Hrun as [Hrun | [e He]]; [left; exact Hrun|right].
      destruct (Hmapnew T p d  _ _ Hlookup He) as [e' [He' _]]. eauto.
    - unfold os_assign_ready_vector_ok in *.
      destruct Hready as [Hb [Hg Hh]]. split; [|tauto].
      unfold priority_ready_buckets_ok in *.
      assert (Hbs : forall bs index,
        priority_ready_buckets_task_ok T index bs ->
        priority_ready_buckets_task_ok (update_task_desc_map p (set_task_desc_exstatus d value) T) index bs).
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
        exists (set_task_desc_exstatus d value). constructor; simpl; try assumption.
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
        update_task_desc_map p (set_task_desc_exstatus d value)
          (task_desc_map (os_tasks st)) q <> None).
      rewrite (os_wf_sched_domain _ _ Hwf q).
      unfold update_task_desc_map. destruct (Z.eq_dec q p) as [->|Hne]; [rewrite Hlookup|];
        split; intros; discriminate || assumption.
  }
  assert (Hdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) ->
    forall nodes x px y py, DLL.dllseg P x px y py nodes |-- DLL.dllseg Q x px y py nodes)%sac).
  { intros A P Q HP nodes; induction nodes as [|a rest IH]; intros x px y py.
    - cbn [DLL.dllseg]; Intros. split_pure_spatial; [cancel|split_pures; dump_pre_spatial; tauto].
    - cbn [DLL.dllseg]. fold (@DLL.dllseg A P) (@DLL.dllseg A Q). Intros z.
      Exists z. split_pure_spatial.
      + sep_apply_l_atomic (HP x (getData a)).
        sep_apply_l_atomic (IH z x y py). cancel.
        change (DLL.dllseg Q z x y py rest |-- DLL.dllseg Q z x y py rest)%sac. cancel.
      + split_pures; dump_pre_spatial; auto.
  }
  assert (Hsdllmono : (forall (A : Type) (P Q : Z -> A -> Assertion),
    (forall l v, P l v |-- Q l v) -> forall head nodes,
    DLL.store_dll P head nodes |-- DLL.store_dll Q head nodes)%sac).
  { intros A P Q HP head nodes. unfold DLL.store_dll. Intros h pt. Exists h pt.
    split_pure_spatial.
    - sep_apply_l_atomic (Hdllmono A P Q HP nodes h head head pt). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hpub : (forall T p d  status l q,
    T p = Some d ->
    pure_published_slink T status l q |--
    pure_published_slink (update_task_desc_map p (set_task_desc_exstatus d value) T) status l q)%sac).
  { intros T p d  status l q Hl. unfold pure_published_slink. Intros e.
    assert (He : T q = Some e) by tauto.
    destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
    Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto.
  }
  assert (Howned : (forall T p d  tasks,
    T p = Some d ->
    store_owned_sched_nodes T tasks |--
    store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus d value) T) tasks)%sac).
  { intros T p d  tasks Hl.
    assert (Hdet : (forall q, store_detached_sched_link T q |--
      store_detached_sched_link (update_task_desc_map p (set_task_desc_exstatus d value) T) q)%sac).
    { intro q. unfold store_detached_sched_link. Intros e.
      assert (He : T q = Some e) by tauto.
      destruct (Hmapnew T p d  q e Hl He) as [e' [He' [Hsch _]]].
      Exists e'. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; rewrite ?Hsch; tauto. }
    unfold store_owned_sched_nodes.
    induction tasks as [|q tasks IH]; cbn [map]; [cancel|].
    rewrite !logic_equiv_iter_sepcon_cons.
    sep_apply_l_atomic (Hdet q). sep_apply_l_atomic IH. cancel.
  }
  assert (Hsemmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst sems,
    semaphore_inv P sst sems |-- semaphore_inv Q sst sems)%sac).
  { intros P Q HP sst sems.
    assert (Hpay : (forall l v, store_semaphore P l v |-- store_semaphore Q l v)%sac).
    { intros l v. pose (p := semaphore_addr v). unfold store_semaphore. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string))))%sac
          (map semaphore_wait_node (semaphore_pending_addrs v))). unfold p. cancel.
        change (DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) (map semaphore_wait_node (semaphore_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Semaphore"%string)) "pend_list"%string)))) (map semaphore_wait_node (semaphore_pending_addrs v)))%sac. cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold semaphore_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono SemaphoreAbs (store_semaphore P) (store_semaphore Q)
        Hpay (semaphore_list_head sst) (map semaphore_link_node sems)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hmutexmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    mutex_inv P sst vals |-- mutex_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_mutex P l v |-- store_mutex Q l v)%sac).
    { intros l v. pose (p := mutex_addr v). unfold store_mutex. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string))))%sac
          (map mutex_wait_node (mutex_pending_addrs v))). unfold p. cancel.
        change (DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) (map mutex_wait_node (mutex_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Mutex"%string)) "pend_list"%string)))) (map mutex_wait_node (mutex_pending_addrs v)))%sac. cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold mutex_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono MutexAbs (store_mutex P) (store_mutex Q)
        Hpay (mutex_list_head sst) (map mutex_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Heventmono : (forall (P Q : Z -> Z -> Assertion),
    (forall l q, P l q |-- Q l q) -> forall sst vals,
    event_inv P sst vals |-- event_inv Q sst vals)%sac).
  { intros P Q HP sst vals.
    assert (Hpay : (forall l v, store_event P l v |-- store_event Q l v)%sac).
    { intros l v. pose (p := event_addr v). unfold store_event. fold p. Intros. split_pure_spatial.
      - sep_apply_l_atomic (Hsdllmono Z P Q HP
          ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event"%string)) "pend_list"%string))))%sac
          (map event_wait_node (event_pending_addrs v))). unfold p. cancel.
        change (DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) (map event_wait_node (event_pending_addrs v)) |-- DLL.store_dll Q ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "Event"%string)) "pend_list"%string)))) (map event_wait_node (event_pending_addrs v)))%sac. cancel.
      - split_pures; dump_pre_spatial; tauto. }
    unfold event_inv. Intros. split_pure_spatial.
    - sep_apply_l_atomic (Hsdllmono EventAbs (store_event P) (store_event Q)
        Hpay (event_list_head sst) (map event_link_node vals)). cancel.
    - split_pures; dump_pre_spatial; tauto.
  }
  assert (Hzombie : (forall T p d  head vals,
    T p = Some d ->
    store_zombie_queue T head vals |--
    store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus d value) T) head vals)%sac).
  { intros T p d  head vals Hl. destruct vals; cbn [store_zombie_queue]; [cancel|].
    apply Hsdllmono. intros l q. apply Hpub; exact Hl.
  }
  assert (Hassign : (forall sg st p d  ,
    st.(os_tasks).(task_desc_map) p = Some d ->
    assign_inv sg st |-- assign_inv sg (up p d st))%sac).
  { intros sg st p d   Hl.
    unfold assign_inv, up, replace_task_desc_map; cbn.
    Intros. split_pure_spatial; [cancel|].
    split_pures; dump_pre_spatial; apply Hassignwf; assumption.
  }

  assert (Hdelay : (forall sg st p d,
    task_desc_map (os_tasks st) p = Some d ->
    delay_inv sg st |-- delay_inv sg (up p d st))%sac).
  { intros sg st p d Hl. unfold delay_inv. Intros_p Hw.
    split_pure_spatial; [unfold up, replace_task_desc_map; cbn; cancel|]. split_pures; dump_pre_spatial.
    change (delay_world_wf (update_task_desc_map p (set_task_desc_exstatus d value)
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
        exists (set_task_desc_exstatus d value); simpl; tauto.
      + exists e; tauto.
    - intros node Hnode. destruct (Ha node Hnode) as [e [He Hp]].
      unfold update_task_desc_map.
      destruct (Z.eq_dec (tdTaskPtr (getData node)) p) as [Hq|Hq].
      + rewrite Hq, Hl in He. inversion He; subst e.
        exists (set_task_desc_exstatus d value); simpl; tauto.
      + exists e; tauto.
  }
  set (Drest := (fun (p : addr) (d : TaskDescriptorAbs) =>
    “ aligned_reglen d.(tdStackPoint) /\
      d.(tdBaseInfo).(tbStackStart) <= d.(tdStackPoint) /\
      d.(tdStackPoint) + (KTaskPure.KTaskCNotation.sizeof_front_end_type (CNotation.FET_alias "StackRegisterContext"%string)) <= kss_aligned_top d.(tdBaseInfo) /\
      addr_aligned p ALIGN_SIZE ” &&
    store_task_sched_member ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "sched_link"%string)))) d.(tdSchedMember) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "stack_point"%string))) # Ptr |-> d.(tdStackPoint) **
    store_task_base_info p d.(tdBaseInfo) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "event_id_trigger"%string))) # UInt |-> d.(tdEventIdTrigger) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "event_mode"%string))) # UInt |-> d.(tdEventMode) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_dot_field (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "task_dync_sched_member"%string) "delay"%string))) # Ptr |-> d.(tdDelay) **
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "Done"%string))) # Ptr |-> d.(tdDone) **
    store_task_descriptor_padding p **
    store_ktask_stack d.(tdBaseInfo).(tbStackStart) d.(tdBaseInfo).(tbStackDepth) d.(tdStackRaw) d.(tdStackContext))%sac).
  assert (Hdescsplit : (forall p d, store_published_task p d |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> d.(tdExstatus) ** Drest p d)%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hdescnew : (forall p d,
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> value ** Drest p d
    |-- store_published_task p (set_task_desc_exstatus d value))%sac).
  { intros p d. unfold Drest, store_published_task, store_task_descriptor, set_task_desc_exstatus; cbn.
    Intros. split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  rename global into sg; rename initial into held; rename target0 into p; rename descriptor into desc; rename Htarget into Hlookup.
  unfold mutex_task_status. rewrite Hlookup.
  fold (up p desc held).
  set (R := (“ os_world_wf sg held /\ task_world_wf held ” &&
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
  assert (Hcut : (os_inv sg held |--
    (CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> desc.(tdExstatus) ** R)%sac).
  { unfold R, os_inv, task_inv. Intros.
    sep_apply_l_atomic (store_map_split store_published_task p desc
      (task_desc_map (os_tasks held)) Hlookup).
    sep_apply_l_atomic (Hdescsplit p desc).
    split_pure_spatial; [cancel|]. split_pures; dump_pre_spatial; tauto. }
  assert (Hrestore : ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> value ** R
    |-- os_inv sg (up p desc held))%sac).
  { unfold R. Intros.
    assert (How : os_world_wf sg (up p desc held)).
    { apply Hworld; auto; tauto. }
    assert (Htw : task_world_wf (up p desc held)).
    { apply Htaskwf; auto; tauto. }
      assert (Hlook : update_task_desc_map p (set_task_desc_exstatus desc value)
        (task_desc_map (os_tasks held)) p = Some (set_task_desc_exstatus desc value)).
      { unfold update_task_desc_map. destruct (Z.eq_dec p p); congruence. }

      assert (Hmiss : (store_map_missing_i store_published_task (task_desc_map (os_tasks held)) p |--
        store_map_missing_i store_published_task
          (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) p)%sac).
      { assert (Heq : forall q, q <> p -> task_desc_map (os_tasks held) q =
          update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)) q).
        { intros q Hq. unfold update_task_desc_map; destruct (Z.eq_dec q p); [contradiction|reflexivity]. }
        exact (proj1 (store_map_missing_i_equiv store_published_task
          (task_desc_map (os_tasks held))
          (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))
          p Heq)). }

      sep_apply_l_atomic Hmiss.

      sep_apply_l_atomic (Hdescnew p desc ).
      sep_apply_l_atomic (store_map_merge store_published_task p (set_task_desc_exstatus desc value)
        (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) Hlook).

      sep_apply_l_atomic (Howned (task_desc_map (os_tasks held)) p desc
        (sched_owned_tasks (os_tasks held)) Hlookup).

      sep_apply_l_atomic (Hassign sg held p desc   Hlookup).

      sep_apply_l_atomic (Hzombie (task_desc_map (os_tasks held)) p desc
        (os_zombie_head sg) (zombie_queue held) Hlookup).

      assert (Hwait : (forall l q, pure_suspend_sched_link (task_desc_map (os_tasks held)) l q |--
        pure_suspend_sched_link
          (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) l q)%sac).
      { intros; apply Hpub; exact Hlookup. }
      sep_apply_l_atomic (Hsemmono _ _ Hwait (os_semaphore_stable sg) (os_semaphores held)).
      sep_apply_l_atomic (Hmutexmono _ _ Hwait (os_mutex_stable sg) (os_mutexes held)).
      sep_apply_l_atomic (Heventmono _ _ Hwait (os_event_stable sg) (os_events held)).

      sep_apply_l_atomic (Hdelay sg held p desc Hlookup).
      unfold os_inv, task_inv. cbv beta iota zeta. split_pure_spatial.
      + match goal with |- (?L |-- _)%sac => change (L |--
IDNode.store_idmanager sg.(os_task_stable).(task_stable_ids)
    held.(os_tasks).(task_idmanager_abs)
    sg.(os_task_stable).(task_idmanager_ptr) **
  DLL.store_dll pure_task_link_member sg.(os_task_stable).(task_list_head)
    (task_link_nodes held.(os_tasks).(task_ptr_list)) **
  store_map store_published_task (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held))) **
  store_owned_sched_nodes (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))
    held.(os_tasks).(sched_owned_tasks) **
  store_task_done sg.(os_task_stable).(task_done_ptr)
    sg.(os_task_stable).(task_done_abs) **
tick_inv sg held **
  delay_inv sg (up p desc held) **
  assign_inv sg (up p desc held) **
  store_prio_lookup_table **
  store_zombie_queue (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))
    sg.(os_zombie_head) held.(zombie_queue) **
  sg.(os_recycler_slot) # Int |-> held.(os_recycle).(service_id) **
  IntArray.full sg.(os_idle_array) CORE_COUNT (map service_id held.(os_idle)) **
  isrmanager_inv sg.(os_isr_stable) held.(os_isr) **
  exstatus_inv sg held **
  semaphore_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))) sg.(os_semaphore_stable) held.(os_semaphores) **
  mutex_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))) sg.(os_mutex_stable) held.(os_mutexes) **
  event_inv (pure_suspend_sched_link (update_task_desc_map p (set_task_desc_exstatus desc value) (task_desc_map (os_tasks held)))) sg.(os_event_stable) held.(os_events) **
  dataqueue_inv held.(os_semaphores) held.(os_dataqueues))%sac end.
        sepcon_assoc_change; cancel.
      + split_pures; dump_pre_spatial; tauto.
  }
  sep_apply_l_atomic Hcut.
  cancel (((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (p) (CNotation.FET_alias "TaskDescriptor"%string)) "exstatus"%string))) # Int |-> tdExstatus desc)%sac).
  apply_sepcon_adjoint. sep_apply_l_atomic Hrestore. cancel.
Qed.


Lemma safe_failure__rollback : forall sg p msec cached seen held m X suspended sd ticks dp rc delayed dd woken,
  ticks = mutex_wait_ticks msec ->
  mutex_delete_find_addr p (os_mutexes held) = Some m ->
  mutex_holder m <> cached ->
  mutex_value m = 0 ->
  0 < ticks ->
  linklist_mutex_suspend_prio p cached (mutex_task_status cached KOK held) suspended ->
  task_desc_map (os_tasks suspended) cached = Some sd ->
  ktask_set_delay_step cached sd ticks dp suspended rc delayed ->
  rc <> KOK ->
  task_desc_map (os_tasks delayed) cached = Some dd ->
  ktask_wakeup_step cached dd delayed woken ->
  Crtos_RTrans seen held ->
  current_task_running held ->
  safeExec (LastSeen seen) (mutex_obtain_after_get sg p msec cached) X ->
  safeExec (LastSeen (mutex_task_status cached rc woken)) (ret rc) X.
Proof.
  intros sg p msec cached seen held m X suspended sd ticks dp rc delayed dd woken
    Hticks Hfind Howner Hval Hpositive Hsuspend Hlookup Hdelay Hfailure Hdd Hwake Hrely Hrunning Hsafe.
  subst ticks.
  unfold mutex_obtain_after_get in Hsafe.
  apply safeExec_assertS_seq in Hsafe.
  set (final := mutex_task_status cached rc woken).
  eapply (highstependret_derive _ _ rc (fun _ => LastSeen final)); [ | exact Hsafe].
  intros states [_ Hseen].
  exists (Crtos_RTrans final).
  split.
  2: { change (forall s, Crtos_RTrans final s <-> Crtos_RTrans final s). intro s; split; exact (fun H => H). }
  cbn [Monad.bind MonadErr.bind MonadErr.nrm MonadErr.nrm_nrm].
  exists (MutexObtainReturn rc), (Crtos_RTrans final).
  split; [|cbn [Monad.ret MonadErr.ret MonadErr.nrm]; split; reflexivity].
  apply task_atomic_cmd_intro with (before := held).
  - unfold LastSeen in Hseen. apply (proj2 (Hseen held)). exact Hrely.
  - exact Hrunning.
  - cbn [mutex_obtain_locked MonadErr.nrm].
    exists m. split; [exact Hfind|].
    right. split; [exact Howner|].
    right. split; [exact Hval|].
    right. split; [lia|].
    unfold mutex_obtain_wait_setup.
    exists suspended. split; [exact Hsuspend|].
    right. split; [exact Hpositive|].
    exists sd, dp, rc, delayed. split; [exact Hlookup|].
    split; [exact Hdelay|].
    right. split; [exact Hfailure|]. split; [reflexivity|].
    exists dd, woken. split; [exact Hdd|]. split; [exact Hwake|reflexivity].
Qed.
