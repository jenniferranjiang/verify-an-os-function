From Coq Require Import ZArith List.
Import ListNotations.
Local Open Scope Z_scope.

From Coq Require Import Strings.String.
From SimpleC.SL Require Import Mem SeparationLogic CNotation.
Require Import Logic.LogicGenerator.demo932.Interface.
Require Import CRTOS_Verify.lib.pendlist.LinklistResume.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreAbandon.
Import IDNode DLL KTaskCNotation.
Local Open Scope string_scope.
Local Open Scope sac.

From Coq Require Import Lia.

Lemma same_id_in_bucket__wakeup_spec :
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

Lemma task_id_lookup_unique__wakeup_spec :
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
  pose proof (same_id_in_bucket__wakeup_spec _ _ _ _ Hnd HinP HinQ) as Heq.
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
