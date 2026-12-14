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

From Coq Require Import Logic.FunctionalExtensionality.

Lemma release_replace_same__entry_and_exit : forall s,
  replace_mutexes (os_mutexes s) s = s.
Proof. intros []; reflexivity. Qed.

Lemma release_replace_twice__entry_and_exit : forall xs ys s,
  replace_mutexes xs (replace_mutexes ys s) = replace_mutexes xs s.
Proof. reflexivity. Qed.

Lemma release_empty_identity__entry_and_exit : forall holder s,
  mutex_release_all_by_holder_effect holder
    (replace_mutexes nil s) (replace_mutexes nil s).
Proof.
  intros holder s.
  unfold mutex_release_all_by_holder_effect.
  cbn [replace_mutexes os_mutexes os_tasks os_assign os_delays].
  assert (Hw : mutex_release_waiters holder nil = nil).
  { unfold mutex_release_waiters. destruct (Z.eq_dec holder NULL_PTR); reflexivity. }
  rewrite Hw. exists (assignReadyVector (os_assign s)).
  split.
  - reflexivity.
  - assert (Hmap : mutex_release_task_map (task_desc_map (os_tasks s)) nil =
                  task_desc_map (os_tasks s)).
    { apply functional_extensionality. intro p.
      unfold mutex_release_task_map. destruct (task_desc_map (os_tasks s) p); reflexivity. }
    assert (Hd : resume_all_delays (task_desc_map (os_tasks s)) nil (os_delays s) = os_delays s).
    { destruct (os_delays s) as [inactive active].
      unfold resume_all_delays. cbn.
      replace (filter (fun _ : DL_Node TaskDelayAbs => true) active) with active.
      - reflexivity.
      - induction active as [|x xs IH]; simpl; congruence. }
    rewrite Hmap, Hd.
    destruct s as [qs ev ms sem ts tick ds av zb rc idle isr ex].
    destruct ts, av; reflexivity.
Qed.
