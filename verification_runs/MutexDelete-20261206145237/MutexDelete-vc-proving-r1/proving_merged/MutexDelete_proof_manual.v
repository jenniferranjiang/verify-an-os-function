From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexDelete_goal.
From CRTOS_Verify.VC.mutex Require Import MutexDelete_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.MutexDelete_lib.
Local Open Scope sac.

Lemma proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1 : _MutexDelete_entail_wit_1_nonnull_oc_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
Qed.

Lemma proof_of__MutexDelete_entail_wit_1_nonnull_oc : _MutexDelete_entail_wit_1_nonnull_oc.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1.
Qed.

Lemma proof_of__MutexDelete_entail_wit_2_null_split_goal_1 : _MutexDelete_entail_wit_2_null_split_goal_1.
Proof.
  LLM_pre_process ltac:(reflexivity || lia || int_auto).
Qed.

Lemma proof_of__MutexDelete_entail_wit_2_null : _MutexDelete_entail_wit_2_null.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexDelete_entail_wit_2_null_split_goal_1.
Qed.

Lemma proof_of__MutexDelete_entail_wit_3_nonnull_oc : _MutexDelete_entail_wit_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists (fun (_ : Z) states => safe states (mutex_delete_after_resume sg mutex) X).
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + change (safeExec (LastSeen before)
        (_ <- abs_linklist_resume_all sg mutex ;; mutex_delete_after_resume sg mutex) X) in PreH4.
      destruct PreH4 as [states [Hseen Hsafe]].
      exists states. split; [exact Hseen |].
      unfold safe in Hsafe. now rewrite MonadErrHoare.wp_bind in Hsafe.
    + intros seen rc [states [Hseen Hsafe]].
      exists states. split; [exact Hseen |].
      unfold safe, MonadErrHoare.weakestpre in Hsafe.
      destruct Hsafe as [_ Hret].
      apply (Hret rc states). split; reflexivity.
Qed.

Lemma proof_of__MutexDelete_entail_wit_4_nonnull_oc : _MutexDelete_entail_wit_4_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; eauto.
Qed.

Lemma proof_of__MutexDelete_entail_wit_5_nonnull_oc : _MutexDelete_entail_wit_5_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof PreH5 as [states [Hseen Hsafe]].
  unfold mutex_delete_after_resume, safe in Hsafe.
  rewrite MonadErrHoare.wp_bind in Hsafe.
  pose proof (MonadErrHoare.wp_spec_err _ _ _ Hsafe) as Hnoerr.
  change (~ ~ mutex_detach_entry_condition sg mutex states) in Hnoerr.
  assert (Hentry : mutex_detach_entry_condition sg mutex states).
  { apply Classical_Prop.NNPP. exact Hnoerr. }
  assert (Hin : states current).
  { apply (proj2 (Hseen current)). exact PreH1. }
  prop_apply_p (Hentry current Hin PreH2).
  Intros_p Hfound.
  destruct Hfound as [original [Hfind Hempty]].
  assert (Hparts : exists prefix suffix,
      os_mutexes current = prefix ++ original :: suffix /\ mutex_addr original = mutex).
  { revert Hfind.
    induction (os_mutexes current) as [|m rest IH]; simpl; intros Hfind.
    - discriminate.
    - destruct (Z.eq_dec (mutex_addr m) mutex) as [Heq|Hneq].
      + inversion Hfind; subst. exists nil, rest. auto.
      + destruct (IH Hfind) as [prefix [suffix [Hrest Haddr]]].
        exists (m :: prefix), suffix. simpl. rewrite Hrest. auto. }
  destruct Hparts as [prefix [suffix [Hparts Haddr]]].
  Exists current original prefix suffix.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; eauto.
Qed.

Lemma proof_of__MutexDelete_entail_wit_6_1_nonnull_oc : _MutexDelete_entail_wit_6_1_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto || congruence).
Qed.

Lemma proof_of__MutexDelete_entail_wit_6_2_nonnull_oc : _MutexDelete_entail_wit_6_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (HidNo : ~ In (mutex_id original) (map mutex_id (prefix ++ suffix))).
  { rewrite map_app. apply nodup_middle__detach.
    rewrite PreH13, map_app in PreH7. exact PreH7. }
  assert (HaddrNo : ~ In (mutex_addr original) (map mutex_addr prefix)).
  { assert (H : ~ In (mutex_addr original) (map mutex_addr prefix ++ map mutex_addr suffix)).
    { apply nodup_middle__detach.
      rewrite PreH13, map_app in PreH8. exact PreH8. }
    intro Hin. apply H. apply in_or_app. now left. }
  pose proof PreH6 as Hctx.
  unfold mutex_context in Hctx.
  destruct Hctx as (Hmanager & _ & Hoffset & _ & _ & Hhead & _).
  assert (Hidnode : idnode = idnode_addr (mutex_idnode original)).
  { apply (idnode_membership__detach (mutex_manager_stable (os_mutex_stable sg))
      prefix suffix original); try assumption. now rewrite <- PreH13. }
  assert (HmanagerStep : idmanager_remove (mutex_manager_stable (os_mutex_stable sg))
      (mutex_manager (os_mutexes held)) (mutex_id original) =
      mutex_manager (prefix ++ suffix)).
  { rewrite PreH13. now apply manager_drop_middle__detach. }
  Exists (replace_mutexes (prefix ++ suffix) held).
  split_pure_spatial.
  - subst idnode mutex. cbn [mutex_idnode idnode_addr].
    set (p := mutex_addr original) in *.
    set (q := &(p # "Mutex" ->ₛ "id")) in *.
    assert (Hraw :
      store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks held)))
        (&(p # "Mutex" ->ₛ "link")) original **
      store_node_self_linked (&(p # "Mutex" ->ₛ "link")) **
      &(q # "IdNode" ->ₛ "id") # UShort |-> 65535 **
      &(q # "IdNode" ->ₛ "link" .ₛ "node_prev") # Ptr |->
        &(q # "IdNode" ->ₛ "link") **
      &(q # "IdNode" ->ₛ "link" .ₛ "node_next") # Ptr |->
        &(q # "IdNode" ->ₛ "link")
      |-- MutexRaw p).
    { unfold store_mutex. fold p. Intros_p Hobject.
      destruct Hobject as [Hpos [Halign Hlink]].
      change (addr_aligned p 4) in Halign.
      rewrite PreH16. cbn [map].
      unfold store_dll. Intros h t.
      cbn [dllseg]. Intros_p Hends.
      destruct Hends as [He1 He2]. subst h t.
      unfold MutexRaw, store_idnode_insert_ready, NodeStorage, MutexPadding, store_node_self_linked.
      pose proof (mutex_field_offset_axiom p Halign) as Hlayout.
      unfold mutex_field_offset_ok in Hlayout.
      destruct Hlayout as (HidField & HidSlot & HidLink & _ & _ & _ & _ & _ & HlinkField & _).
      unfold q. rewrite !HidField, HidSlot.
      rewrite idnode_link_node_prev_addr, idnode_link_node_next_addr.
      cbn zeta.
      prop_apply_p (valid_store_ushort p 65535).
      Intros_p Hvalid.
      assert (Hbase : 0 <= p).
      { destruct Hvalid as [_ Hvalid].
        unfold valid_object, Arch.valid_addr_range in Hvalid. lia. }
      assert (HlinkNZ : &(p # "Mutex" ->ₛ "link") <> 0).
      { rewrite HlinkField. lia. }
      assert (HidLinkNZ : &(p # "IdNode" ->ₛ "link") <> 0).
      { rewrite HidLink. lia. }
      split_pure_spatial.
      - sep_apply_l_atomic (CharArray.full_to_undef_full (p+2) 2 (repeat_Z 0 2)).
      do 2 lazymatch goal with
      | |- context[?a # UShort |-> ?v] => sep_apply_l_atomic (store_ushort_undef_store_ushort a v)
      end.
      do 2 lazymatch goal with
      | |- context[?a # UChar |-> ?v] => sep_apply_l_atomic (store_uchar_undef_store_uchar a v)
      end.
      do 7 lazymatch goal with
      | |- context[?a # Ptr |-> ?v] => sep_apply_l_atomic (store_ptr_undef_store_ptr a v)
      end.
      cancel.
      - split_pures; dump_pre_spatial.
        all: repeat match goal with |- _ /\ _ => split end.
        all: first [exact Hpos | exact Halign | exact HlinkNZ | exact HidLinkNZ | exact (proj1 H)].
    }
    sep_apply_l_atomic Hraw.
    unfold mutex_create_frame. Intros_p Hworld.
    unfold os_inv, mutex_inv, task_inv. Intros_p Htask.
    assert (HtaskAfter : task_world_wf (replace_mutexes (prefix ++ suffix) held)).
    { destruct Htask; constructor; assumption. }
    cbn [replace_mutexes os_mutexes os_tasks os_recycle os_idle os_isr zombie_queue os_semaphores os_events os_dataqueues].
    rewrite Hhead, Hmanager, HmanagerStep, map_app.
    change (tick_inv sg (replace_mutexes (prefix ++ suffix) held)) with (tick_inv sg held).
    change (delay_inv sg (replace_mutexes (prefix ++ suffix) held)) with (delay_inv sg held).
    change (assign_inv sg (replace_mutexes (prefix ++ suffix) held)) with (assign_inv sg held).
    change (exstatus_inv sg (replace_mutexes (prefix ++ suffix) held)) with (exstatus_inv sg held).
    split_pure_spatial.
    + sepcon_right_assoc. cancel.
    + split_pures; dump_pre_spatial.
      all: first [exact (detach_world__detach sg held prefix suffix original PreH13 PreH16 Hworld)
                 | exact HtaskAfter | exact PreH6].
  - split_pures; dump_pre_spatial.
    all: lazymatch goal with
      | |- Crtos_GTrans _ _ => exact I
      | |- _ <> NULL_PTR => exact PreH10
      | |- _ = _ => reflexivity
      | |- _ => idtac
    end.
    lazymatch type of PreH17 with
    | safeExec _ (mutex_delete_after_resume _ ?p) _ =>
        apply (detach_safe__detach sg p seen held (replace_mutexes (prefix ++ suffix) held) original X)
    end;
      [exact PreH11 | exact PreH12 | | exact PreH17].
    simpl. split; [exact PreH14|]. split; [exact PreH16|].
    exists original. split; [exact PreH14|]. split; [exact PreH16|].
    rewrite PreH13. try rewrite PreH5.
    f_equal. symmetry. now apply remove_mutex_middle__detach.
Qed.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (valid_store_ptr ((eval_addr_expr (RE_addr_of (LE_var "mutex"%string)))) mutex).
  Intros_p Hvalid.
  dump_pre_spatial.
  unfold NULL_PTR.
  intros Hhead.
  assert (Haligned : addr_aligned (-20) ALIGN_SIZE) by reflexivity.
  destruct (mutex_field_offset_axiom (-20) Haligned)
    as [_ [_ [_ [_ [_ [_ [_ [Hzero _]]]]]]]].
  change (eval_addr_expr (RE_addr_of
    (LE_arrow_field (RE_const (-20) (FET_alias "Mutex"%string)) "pend_list"%string)) = 0) in Hzero.
  pose proof (eq_trans Hhead (eq_sym Hzero)) as Hfield.
  apply CNotation.addr_of_arrow_field_inv in Hfield.
  assert (Hconst : forall p,
      eval_addr_expr (RE_const p (FET_alias "Mutex"%string)) = p).
  { intro p.
    pose proof (proj1 (assign_field_offset_axiom p)) as Hrepr.
    lazymatch type of Hrepr with
    | eval_addr_expr ?R = _ =>
        pose proof (StructFieldOffsetAxiom.KTaskCNotation.eval_addr R
          (FET_alias "Mutex"%string)) as Hcast
    end.
    rewrite Hrepr in Hcast.
    apply eval_addr_expr_congr in Hcast.
    now rewrite Hrepr in Hcast. }
  rewrite !Hconst in Hfield.
  destruct Hvalid as [_ Hrange].
  lazymatch type of Hrange with ?range _ => unfold range in Hrange end.
  lia.
Qed.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; unfold mutex_pending_head; reflexivity).
Qed.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
  - Goal_apply proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2.
Qed.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  all: (dump_pre_spatial; apply CNotation.addr_of_LE_var_not_zero).
Qed.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (store_ushort_range ((eval_addr_expr (RE_addr_of (LE_var "delete_mutex_id"%string)))) (mutex_id original)).
  Intros_p Hrange.
  dump_pre_spatial.
  lia.
Qed.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (store_ushort_range ((eval_addr_expr (RE_addr_of (LE_var "delete_mutex_id"%string)))) (mutex_id original)).
  Intros_p Hrange.
  dump_pre_spatial.
  lia.
Qed.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1.
  - Goal_apply proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2.
  - Goal_apply proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3.
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_1 : _MutexDelete_which_implies_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply id_in_ids_true_iff.
  cbn [mutex_manager idlist].
  apply in_map. rewrite PreH1. apply in_or_app. right. simpl. auto.
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_2 : _MutexDelete_which_implies_wit_1_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  assert (dllseg_prev_excludes__manager_open : forall (A : Type) (payload : addr -> A -> Assertion) l x px y py p q,
    In p (map getPtr l) ->
    (( &(p # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> q) **
    DLL.dllseg payload x px y py l |-- “ False ”)%sac).
  {
    intros A payload l.
  induction l as [|a l IH]; intros x px y py p q Hin.
  - inversion Hin.
  - cbn [map In] in Hin. cbn [DLL.dllseg]. Intros z.
    fold (DLL.dllseg payload z x y py l).
    match goal with H : x = getPtr a |- _ => rename H into Hx end.
    destruct Hin as [Hp | Hin].
    + subst p. rewrite <- Hx.
      sep_apply_l_atomic (store_ptr_undef_store_ptr
        (&(x # "SysDoubleLinklistNode" ->ₛ "node_prev")) q).
      sep_apply_l_atomic (store_ptr_undef_store_ptr
        (&(x # "SysDoubleLinklistNode" ->ₛ "node_prev")) px).
      sep_apply_l_atomic (dup_undef_store_ptr
        (&(x # "SysDoubleLinklistNode" ->ₛ "node_prev"))).
      Intros_p Hfalse. contradiction.
    + sep_apply_l_atomic (IH z x y py p q Hin).
      Intros_p Hfalse. contradiction.
  }
  assert (dllseg_unique_links__manager_open : forall (A : Type) (payload : addr -> A -> Assertion) l x px y py,
    (DLL.dllseg payload x px y py l |-- “ NoDup (map getPtr l) ”)%sac).
  {
    intros A payload l.
  induction l as [|a l IH]; intros x px y py.
  - cbn [DLL.dllseg map]. Intros. dump_pre_spatial. constructor.
  - cbn [DLL.dllseg map]. Intros z.
    fold (DLL.dllseg payload z x y py l).
    match goal with H : x = getPtr a |- _ => rename H into Hx end.
    destruct (in_dec Z.eq_dec (getPtr a) (map getPtr l)) as [Hin | Hnotin].
    + assert (In x (map getPtr l)) as Hin' by (rewrite Hx; assumption).
      sep_apply_l_atomic (dllseg_prev_excludes__manager_open A payload l z x y py x px Hin').
      Intros_p Hfalse. contradiction.
    + prop_apply_p (IH z x y py).
      Intros_p Htail. dump_pre_spatial. constructor; assumption.
  }
  assert (mutex_unique_addrs_from_links__manager_open : forall st,
    NoDup (map getPtr (map mutex_link_node st)) -> NoDup (map mutex_addr st)).
  {
    induction st as [|m st IH]; simpl; intro H.
  - constructor.
  - inversion H as [| a l Hnotin Htail]; subst.
    constructor.
    + intro Hin. apply in_map_iff in Hin as [m' [Haddr Hin]].
      apply Hnotin. apply in_map_iff. exists (mutex_link_node m').
      split.
      * unfold mutex_link_node. cbn [getPtr]. now rewrite Haddr.
      * apply in_map. exact Hin.
    + apply IH. exact Htail.
  }
  unfold os_inv, mutex_inv. Intros.
  unfold store_dll. Intros hnode pnode.
  match goal with
  | |- context [DLL.dllseg (store_mutex ?w) ?x ?px ?y ?py (map mutex_link_node ?st)] =>
      prop_apply_p (dllseg_unique_links__manager_open MutexAbs (store_mutex w)
        (map mutex_link_node st) x px y py)
  end.
  Intros_p Hlinks. dump_pre_spatial.
  apply mutex_unique_addrs_from_links__manager_open. exact Hlinks.
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_3 : _MutexDelete_which_implies_wit_1_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, mutex_inv, store_idmanager.
  Intros.
  match goal with Hb : idbuckets_ok _ _ _ _ |- _ =>
    pose proof (proj2 (proj1 (proj2 (proj2 Hb)))) as Hdup
  end.
  dump_pre_spatial. exact Hdup.
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_4 : _MutexDelete_which_implies_wit_1_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, mutex_inv. Intros. dump_pre_spatial. assumption.
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial : _MutexDelete_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  set (node := mutex_idnode original).
  set (cell := (&(((idnode_addr node)) # "IdNode" ->ₛ "id") # UShort |-> idnode_id node)).
  assert (Hseg : forall nodes x px y py,
    In node nodes ->
    DLL.dllseg store_idnode x px y py (map idnode_to_dll nodes) |--
    cell ** (cell -* DLL.dllseg store_idnode x px y py (map idnode_to_dll nodes))).
  {
    induction nodes as [|a nodes IH]; intros x px y py Hmem.
    - inversion Hmem.
    - simpl in Hmem. cbn [map DLL.dllseg idnode_to_dll getPtr getData].
      Intros z.
      fold (DLL.dllseg store_idnode z x y py (map idnode_to_dll nodes)).
      destruct Hmem as [Ha | Hmem].
      + subst a. unfold store_idnode at 1. Intros.
        fold cell. cancel cell. apply_sepcon_adjoint.
        Exists z. unfold store_idnode. unfold cell.
        split_pure_spatial.
        * let prev := constr:(&(x # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> px) in
          let next := constr:(&(x # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> z) in
          let tail := constr:(DLL.dllseg store_idnode z x y py (map idnode_to_dll nodes)) in
          change ((prev ** (next ** tail)) ** cell |-- cell ** prev ** next ** tail);
          sepcon_right_assoc; cancel.
        * split_pures; dump_pre_spatial; assumption.
      + sep_apply_l_atomic (IH z x y py Hmem).
        cancel cell. apply_sepcon_adjoint.
        sep_apply_l_atomic (derivable1_wand_elim2 cell (DLL.dllseg store_idnode z x y py (map idnode_to_dll nodes))).
        Exists z. split_pure_spatial.
        * fold (DLL.dllseg store_idnode z x y py (map idnode_to_dll nodes)). sepcon_right_assoc; cancel.
        * split_pures; dump_pre_spatial; assumption.
  }
  assert (Hbucket : forall head nodes, In node nodes ->
     store_idnodes head nodes |-- cell ** (cell -* store_idnodes head nodes)).
  {
    intros head nodes Hmem. unfold store_idnodes, DLL.store_dll, idnodes_to_dll.
    Intros h pt.
    sep_apply_l_atomic (Hseg nodes h head head pt Hmem).
    cancel cell. apply_sepcon_adjoint.
    sep_apply_l_atomic (derivable1_wand_elim2 cell (DLL.dllseg store_idnode h head head pt (map idnode_to_dll nodes))).
    Exists h pt. split_pure_spatial; [sepcon_right_assoc; cancel | split_pures; dump_pre_spatial; assumption].
  }
  set (sid := mutex_manager_stable (os_mutex_stable sg)).
  set (idm := mutex_manager (os_mutexes held)).
  set (idx := original.(mutex_id) mod 16).
  set (buckets := idbuckets idm).
  set (bucket := Znth idx buckets nil).
  assert (Hidx : 0 <= idx < 16) by (unfold idx; apply Z.mod_pos_bound; lia).
  assert (Hrange : 0 <= idx < Zlength buckets).
  {
    unfold buckets, idm. cbn [mutex_manager idbuckets].
    rewrite Zlength_map. change (0 <= idx < 16). exact Hidx.
  }
  assert (Hmem : In node bucket).
  {
    pose (bucket_at := fun i : nat =>
      map mutex_idnode (filter (fun m => Z.eqb (mutex_id m mod 16) (Z.of_nat i))
        (os_mutexes held))).
    change (In node (nth (Z.to_nat idx) (map bucket_at (seq 0 16)) nil)).
    rewrite (@nth_indep (list IdNodeAbs) (map bucket_at (seq 0 16))
                (Z.to_nat idx) nil (bucket_at 0%nat))
      by (rewrite length_map, length_seq; lia).
    rewrite (@map_nth nat (list IdNodeAbs) bucket_at (seq 0 16) 0%nat (Z.to_nat idx)).
    rewrite (@seq_nth 16 0 (Z.to_nat idx) 0%nat) by lia.
    unfold bucket_at. rewrite ?Nat.add_0_l, Z2Nat.id by lia.
    unfold node. apply in_map. apply filter_In. split.
    - rewrite PreH1. apply in_or_app. right. simpl. auto.
    - unfold idx. apply Z.eqb_refl.
  }
  unfold os_inv at 1. Intros.
  unfold mutex_inv. Intros.
  assert (Hmgr : mutex_manager_ptr (os_mutex_stable sg) = &("k_mutex_id_manager"))
    by (unfold mutex_context in *; tauto).
  assert (Hlist : mutex_list_head (os_mutex_stable sg) = &("k_mutex_list"))
    by (unfold mutex_context in *; tauto).
  rewrite Hmgr, Hlist.
  unfold mutex_create_frame.
  split_pure_spatial; [|split_pures; dump_pre_spatial; assumption].
  assert (Hlinks : map mutex_link_node (os_mutexes held) =
    map mutex_link_node prefix ++ Build_DL_Node original (&(mutex # "Mutex" ->ₛ "link")) ::
      map mutex_link_node suffix).
  { rewrite PreH1, map_app. cbn [map]. now rewrite <- PreH2. }
  rewrite <- Hlinks.
  match goal with |- ?P |-- _ =>
    let D := constr:(DLL.store_dll (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks held))))
                          (&("k_mutex_list")) (map mutex_link_node (os_mutexes held))) in
    cancel D
  end.
  unfold store_idmanager at 1. fold sid idm buckets.
  Intros.
  sep_apply_l_atomic (store_idbuckets_split (htable sid) (hoffset sid) idx buckets Hrange).
  Intros bk.
  assert (Hbk : bk = bucket) by assumption. subst bk.
  assert (Hnotempty : bucket <> nil) by (intro E; rewrite E in Hmem; inversion Hmem).
  assert (Hnonempty : store_idbucket (htable sid + idx * sizeof("SysDoubleLinklistNode")) bucket =
                       store_idnodes (htable sid + idx * sizeof("SysDoubleLinklistNode")) bucket).
  { destruct bucket; [contradiction|reflexivity]. }
  try fold bucket.
  rewrite Hnonempty.
  sep_apply_l_atomic (Hbucket (htable sid + idx * sizeof("SysDoubleLinklistNode")) bucket Hmem).
  sepcon_right_assoc; cancel.
  assert (Haddr :
    (&(((idnode_addr node)) # "IdNode" ->ₛ "id")) =
    (&(((mutex_addr original)) # "Mutex" ->ₛ "id" .ₛ "id"))).
  { unfold node, mutex_idnode. cbn [idnode_addr]. csimpl. reflexivity. }
  rewrite <- Haddr.
  match goal with |- ?P |-- _ =>
    change (P |-- cell ** (cell -* store_idmanager sid idm (&("k_mutex_id_manager")))%sac)
  end.
  cancel cell. apply_sepcon_adjoint.
  sep_apply_l_atomic (derivable1_wand_elim2 cell
    (store_idnodes (htable sid + idx * sizeof("SysDoubleLinklistNode")) bucket)).
  sep_apply_l_atomic (store_idbuckets_replace (htable sid) (hoffset sid) idx bucket bucket buckets
     ltac:(lia) eq_refl).
  unfold bucket in *. rewrite replace_Znth_Znth.
  unfold store_idmanager. fold sid idm buckets.
  split_pure_spatial; [sepcon_right_assoc; cancel | split_pures; dump_pre_spatial; assumption].
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_1 : _MutexDelete_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial.
  - Goal_apply proof_of__MutexDelete_which_implies_wit_1_split_goal_1.
  - Goal_apply proof_of__MutexDelete_which_implies_wit_1_split_goal_2.
  - Goal_apply proof_of__MutexDelete_which_implies_wit_1_split_goal_3.
  - Goal_apply proof_of__MutexDelete_which_implies_wit_1_split_goal_4.
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial : _MutexDelete_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexDelete_which_implies_wit_2 : _MutexDelete_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial.
Qed.

Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists sg before (ResumeMutex p) X.
  cbn [resume_all_queue_head].
  unfold abs_linklist_resume_all.
  split_pure_spatial.
  - cancel (OutsideCritical sg before).
    Intros_r retval.
    apply_sepcon_adjoint.
    Intros after.
    Exists after.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; assumption.
  - split_pures; dump_pre_spatial; eauto.
Qed.

