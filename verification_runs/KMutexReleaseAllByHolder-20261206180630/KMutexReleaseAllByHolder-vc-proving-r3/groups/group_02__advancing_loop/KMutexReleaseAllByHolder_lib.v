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

Lemma release_snoc_nonholder__advancing_loop task before released prefix original :
  mutex_holder original <> task ->
  mutex_release_all_by_holder_effect task (replace_mutexes prefix before) released ->
  mutex_release_all_by_holder_effect task
    (replace_mutexes (prefix ++ [original]) before)
    (replace_mutexes (os_mutexes released ++ [original]) released).
Proof.
  intros Hholder Hrel.
  unfold mutex_release_all_by_holder_effect in *.
  cbn [replace_mutexes os_tasks os_mutexes os_assign os_delays] in *.
  assert (Hw : mutex_release_waiters task (prefix ++ [original]) =
    mutex_release_waiters task prefix).
  { unfold mutex_release_waiters.
    destruct (Z.eq_dec task NULL_PTR); [reflexivity|].
    rewrite flat_map_app. cbn [flat_map].
    destruct (Z.eq_dec (mutex_holder original) task); [contradiction|].
    cbn [app]. now rewrite app_nil_r. }
  assert (Hm : forall tasks, mutex_release_object task tasks original = original).
  { intros. unfold mutex_release_object.
    destruct (Z.eq_dec task NULL_PTR); [reflexivity|].
    destruct (Z.eq_dec (mutex_holder original) task); [contradiction|reflexivity]. }
  rewrite Hw, map_app. cbn [map]. rewrite Hm.
  destruct Hrel as [ready [Hr ->]].
  exists ready. split; [exact Hr|reflexivity].
Qed.

Lemma release_reappend_nonholder__advancing_loop (released : VarGlobalState) original tail :
  replace_mutexes
    (os_mutexes (replace_mutexes (os_mutexes released ++ [original]) released) ++ tail)
    (replace_mutexes (os_mutexes released ++ [original]) released) =
  replace_mutexes (os_mutexes released ++ original :: tail) released.
Proof.
  cbn [replace_mutexes os_mutexes].
  repeat rewrite <- app_assoc. reflexivity.
Qed.

Lemma release_next_tail__advancing_loop {A : Type} (P : addr -> A -> Assertion)
  next mid hd hn pt (tail : list (DL_Node A)) :
  (&(hd # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> hn)
    ** dllseg P next mid hd pt tail |--
  “ next = match tail with [] => hd | front :: _ => getPtr front end /\
    (tail <> [] -> next <> hd) ”.
Proof.
  destruct tail as [|[front fp] rest].
  - simpl dllseg. Intros_p Heq. destruct Heq.
    dump_pre_spatial. split; [assumption | tauto].
  - simpl dllseg. Intros z.
    assert (Hfp : next = fp) by assumption.
    destruct (Z.eq_dec next hd) as [He|Hne].
    + subst next. subst fp.
      sep_apply_l_atomic (dup_store_ptr
        (&(hd # "SysDoubleLinklistNode" ->ₛ "node_next")) hn z).
      Intros_p Hfalse. contradiction.
    + dump_pre_spatial. split; [exact Hfp | tauto].
Qed.

Lemma release_next_segment__advancing_loop {A : Type} (P : addr -> A -> Assertion)
  hd (prefix : list (DL_Node A)) payload mid tail :
  store_dll P hd (prefix ++ Build_DL_Node payload mid :: tail) |--
  EX next,
    “ next = match tail with [] => hd | front :: _ => getPtr front end /\
      (tail <> [] -> next <> hd) ” &&
    (&(mid # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next) **
    wand (store_ptr (&(mid # "SysDoubleLinklistNode" ->ₛ "node_next")) next)
      (store_dll P hd (prefix ++ Build_DL_Node payload mid :: tail)).
Proof.
  unfold store_dll at 1. Intros hn pt.
  assert (Hvalid : hd <> 0 /\ pt <> 0 /\ hn <> 0 /\
    dll_nodes_nonzero (prefix ++ Build_DL_Node payload mid :: tail)) by assumption.
  sep_apply_l_atomic (dllseg_split P hn hd hd pt prefix
    (Build_DL_Node payload mid :: tail)).
  Intros m mp.
  change (dllseg P m mp hd pt (Build_DL_Node payload mid :: tail)) with
    (EX next : addr, “ m = mid ” &&
       P m payload **
       (&(m # "SysDoubleLinklistNode" ->ₛ "node_prev") # Ptr |-> mp) **
       (&(m # "SysDoubleLinklistNode" ->ₛ "node_next") # Ptr |-> next) **
       dllseg P next m hd pt tail).
  Intros next. subst m.
  prop_apply_p (release_next_tail__advancing_loop P next mid hd hn pt tail).
  Intros_p Hnext. Exists next.
  split_pure_spatial.
  - cancel ((&(mid # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr |-> next).
    apply_sepcon_adjoint.
    sep_apply_l_atomic (dllseg_head_insert A P mp mid next hd pt payload tail).
    sep_apply_l_atomic (dllseg_concat P hn hd mid mp hd pt prefix
       (Build_DL_Node payload mid :: tail)).
    unfold store_dll. Exists hn pt.
    split_pure_spatial; [cancel|dump_pre_spatial; exact Hvalid].
  - dump_pre_spatial. exact Hnext.
Qed.

Lemma release_borrow_inv_next__advancing_loop
  (sg : StableGlobalState) (st : VarGlobalState) prefix middle tail node :
  node = &(((mutex_addr middle)) # "Mutex" ->ₛ "link") ->
  os_mutexes st = prefix ++ middle :: tail ->
  os_inv sg st |--
  EX next,
    “ next = (match tail with
               | [] => &("k_mutex_list")
               | front :: _ => &(((mutex_addr front)) # "Mutex" ->ₛ "link")
               end) /\
       (tail <> [] -> next <> &("k_mutex_list")) ” &&
    (store_ptr (&(node # "SysDoubleLinklistNode" ->ₛ "node_next")) next) **
    wand (store_ptr (&(node # "SysDoubleLinklistNode" ->ₛ "node_next")) next)
      (os_inv sg st).
Proof.
  intros Hnode Hlist.
  unfold os_inv at 1.
  Intros_p Hwf.
  unfold mutex_inv at 1.
  Intros_p Hctx.
  assert (Hhead : mutex_list_head (os_mutex_stable sg) = &("k_mutex_list"))
    by (unfold mutex_context in Hctx; tauto).
  rewrite Hhead at 1.
  rewrite Hlist, map_app. cbn [map].
  change (mutex_link_node middle) with
    (Build_DL_Node middle (&(((mutex_addr middle)) # "Mutex" ->ₛ "link"))).
  rewrite <- Hnode.
  sep_apply_l_atomic (release_next_segment__advancing_loop
    (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st))))
    (&("k_mutex_list")) (map mutex_link_node prefix) middle
    node (map mutex_link_node tail)).
  Intros next.
  match goal with
  | H : (next = _) /\ ((map mutex_link_node tail <> []) -> next <> _) |- _ =>
      destruct H as [Hval Hneq]
  end.
  assert (Hfact : next = (match tail with
               | [] => &("k_mutex_list")
               | front :: _ => &(((mutex_addr front)) # "Mutex" ->ₛ "link")
               end) /\
       (tail <> [] -> next <> &("k_mutex_list"))).
  { destruct tail as [|front rest]; cbn [map getPtr mutex_link_node] in Hval, Hneq |- *.
    - split; [exact Hval | tauto].
    - split; [exact Hval | intros _; apply Hneq; discriminate]. }
  Exists next.
  split_pure_spatial.
  - cancel (store_ptr (&(node # "SysDoubleLinklistNode" ->ₛ "node_next")) next).
    apply_sepcon_adjoint.
    match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    unfold os_inv, mutex_inv.
    rewrite Hhead, Hlist, map_app. cbn [map].
    change (mutex_link_node middle) with
      (Build_DL_Node middle (&(((mutex_addr middle)) # "Mutex" ->ₛ "link"))).
    rewrite <- Hnode.
    split_pure_spatial; [sepcon_right_assoc; cancel|split_pures; dump_pre_spatial; assumption].
  - dump_pre_spatial. exact Hfact.
Qed.
