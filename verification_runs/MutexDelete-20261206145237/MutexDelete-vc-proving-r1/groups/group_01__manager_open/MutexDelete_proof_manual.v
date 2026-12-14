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
Proof. Abort.

Lemma proof_of__MutexDelete_entail_wit_1_nonnull_oc : _MutexDelete_entail_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_2_null_split_goal_1 : _MutexDelete_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_entail_wit_2_null : _MutexDelete_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_3_nonnull_oc : _MutexDelete_entail_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_4_nonnull_oc : _MutexDelete_entail_wit_4_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_5_nonnull_oc : _MutexDelete_entail_wit_5_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_6_1_nonnull_oc : _MutexDelete_entail_wit_6_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_entail_wit_6_2_nonnull_oc : _MutexDelete_entail_wit_6_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure.
Proof. Admitted.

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
Proof. Admitted.

