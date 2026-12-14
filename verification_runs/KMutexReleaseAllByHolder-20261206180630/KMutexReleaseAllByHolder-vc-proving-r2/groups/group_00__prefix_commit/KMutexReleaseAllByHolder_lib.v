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

Lemma release_empty_snoc__prefix_commit (task : addr) (before released : VarGlobalState)
    (prefix : list MutexAbs) (original : MutexAbs) :
    task <> 0 ->
    mutex_holder original = task ->
    mutex_pending_addrs original = [] ->
    mutex_release_all_by_holder_effect task (replace_mutexes prefix before) released ->
    mutex_release_all_by_holder_effect task (replace_mutexes (prefix ++ [original]) before)
      (replace_mutexes (released.(os_mutexes) ++
        [mutex_runtime_fields original (unsigned_last_nbits (mutex_value original + 1) 16) 0 0 255]) released).
Proof.
  intros Hnn Howner Hnil [ready [Hready Hrelease]].
  unfold mutex_release_all_by_holder_effect.
  cbn [replace_mutexes os_mutexes os_tasks os_delays os_assign] in *.
  unfold mutex_release_waiters in *.
  destruct (Z.eq_dec task NULL_PTR) as [Hnull|Hnon]; [change (task = 0) in Hnull; contradiction|].
  rewrite flat_map_app.
  assert (Hflat : flat_map (fun m => if Z.eq_dec (mutex_holder m) task then
            match mutex_pending_addrs m with [] => [] | t :: _ => [t] end else []) [original] = []).
  { cbn [flat_map]. rewrite Howner, Hnil. destruct (Z.eq_dec task task); reflexivity. }
  rewrite Hflat, app_nil_r.
  exists ready. split; [exact Hready|].
  rewrite map_app, Hrelease. cbn [replace_mutexes].
  replace (map (mutex_release_object task (task_desc_map (os_tasks before))) [original])
    with [mutex_runtime_fields original (unsigned_last_nbits (mutex_value original + 1) 16) 0 0 255].
  - destruct before; reflexivity.
  - cbn [map]. unfold mutex_release_object, mutex_runtime_fields.
    rewrite Howner, Hnil. destruct (Z.eq_dec task NULL_PTR), (Z.eq_dec task task); try contradiction.
    destruct original; cbn in *; subst; reflexivity.
Qed.
