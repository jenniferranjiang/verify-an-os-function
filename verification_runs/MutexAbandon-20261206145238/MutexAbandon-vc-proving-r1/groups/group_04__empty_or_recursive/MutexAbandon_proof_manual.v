From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexAbandon_goal.
From CRTOS_Verify.VC.mutex Require Import MutexAbandon_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexAbandon.
Require Import CRTOS_Verify.VC.mutex.MutexAbandon_lib.
Local Open Scope sac.

Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc : _MutexAbandon_entail_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_2_null_split_goal_1 : _MutexAbandon_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_2_null : _MutexAbandon_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_3_nonnull_oc : _MutexAbandon_entail_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_4_nonnull_oc : _MutexAbandon_entail_wit_4_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc : _MutexAbandon_entail_wit_5_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc : _MutexAbandon_entail_wit_6_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc : _MutexAbandon_entail_wit_6_2_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  Exists (mutex_abandon_write (mutex_addr original) (unsigned_last_nbits (mutex_value original + 1) 16) 0 0 255 held).
  split_pure_spatial.
  - sepcon_right_assoc.
    match goal with
    | |- context [wand ?P ?Q] =>
      sep_apply_r_atomic (derivable1_wand_elim2 P Q)
    end.
    sepcon_right_assoc; cancel.
  - split_pures; dump_pre_spatial; try lia; try exact I.
    eapply safe_noschedule__empty_or_recursive; [eassumption|eassumption|eassumption|].
    exists original. split; [assumption|].
    right. split; [congruence|]. split; [reflexivity|].
    right. split; [assumption|].
    left. split; [assumption|]. split; [reflexivity|].
    unfold mutex_abandon_write, mutex_runtime_write.
    f_equal.
    eapply runtime_fields_agree__empty_or_recursive; [eassumption|reflexivity].
Qed.

Lemma proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc : _MutexAbandon_entail_wit_6_3_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  Exists (mutex_abandon_write (mutex_addr original) (mutex_value original) (unsigned_last_nbits (mutex_recursive_count original - 1) 8) (mutex_holder original) (mutex_original_priority original) held).
  split_pure_spatial.
  - sepcon_right_assoc.
    match goal with
    | |- context [wand ?P ?Q] =>
      sep_apply_r_atomic (derivable1_wand_elim2 P Q)
    end.
    sepcon_right_assoc; cancel.
  - split_pures; dump_pre_spatial; try lia; try exact I.
    eapply safe_noschedule__empty_or_recursive; [eassumption|eassumption|eassumption|].
    exists original. split; [assumption|].
    right. split; [congruence|]. split; [reflexivity|].
    left. split; [assumption|]. split; [reflexivity|].
    unfold mutex_abandon_write, mutex_runtime_write.
    f_equal.
    eapply runtime_fields_agree__empty_or_recursive; [eassumption|reflexivity].
Qed.

Lemma proof_of__MutexAbandon_return_wit_1_nonnull_oc : _MutexAbandon_return_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_return_wit_2_nonnull_oc : _MutexAbandon_return_wit_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_return_wit_3_nonnull_oc : _MutexAbandon_return_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexAbandon_return_wit_4_null_split_goal_1 : _MutexAbandon_return_wit_4_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_return_wit_4_null : _MutexAbandon_return_wit_4_null.
Proof. Admitted.

Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial : _MutexAbandon_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_1 : _MutexAbandon_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial : _MutexAbandon_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_3 : _MutexAbandon_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_4 : _MutexAbandon_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial : _MutexAbandon_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_5 : _MutexAbandon_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial : _MutexAbandon_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_6 : _MutexAbandon_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial : _MutexAbandon_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_8 : _MutexAbandon_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial : _MutexAbandon_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_9 : _MutexAbandon_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_10 : _MutexAbandon_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial : _MutexAbandon_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_12 : _MutexAbandon_which_implies_wit_12.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial : _MutexAbandon_which_implies_wit_13_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_13 : _MutexAbandon_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial : _MutexAbandon_which_implies_wit_15_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_15 : _MutexAbandon_which_implies_wit_15.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_1 : _MutexAbandon_which_implies_wit_16_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  first [ apply map_eq_nil in PreH2; exact PreH2
        | destruct (mutex_pending_addrs original) eqn:Hpending; [reflexivity|simpl in *; discriminate] ].
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial : _MutexAbandon_which_implies_wit_16_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  set (st0 := mutex_abandon_write mutex (mutex_value original) 0
    (mutex_holder original) (mutex_original_priority original) held).
  set (m0 := mutex_runtime_fields original (mutex_value original) 0
    (mutex_holder original) (mutex_original_priority original)).
  set (newval := unsigned_last_nbits (mutex_value original + 1) 16).
  assert (Hfind :
    mutex_delete_find_addr mutex (os_mutexes st0) = Some m0).
  { unfold st0, m0, mutex_abandon_write, mutex_runtime_write.
    cbn [replace_mutexes os_mutexes].
    apply triple_find__empty_or_recursive. assumption. }
  assert (Hupdate :
    mutex_runtime_write mutex
      (fun a => mutex_runtime_fields a newval (mutex_recursive_count a) 0 255) st0 =
    mutex_abandon_write mutex newval 0 0 255 held).
  { unfold st0, mutex_abandon_write, mutex_runtime_write.
    cbn [replace_mutexes os_mutexes].
    rewrite triple_update_twice__empty_or_recursive.
    destruct held; reflexivity. }
  pose proof (triple_os_borrow__empty_or_recursive sg st0 mutex m0 newval 0 255 Hfind) as Hb.
  rewrite Hupdate in Hb.
  match goal with
  | |- context [wand ?P (os_inv sg ?st)] =>
    sep_apply_l_atomic (derivable1_wand_elim2 P (os_inv sg st))
  end.
  sep_apply_l_atomic Hb.
  unfold m0, newval.
  cbn [mutex_runtime_fields mutex_value mutex_holder mutex_original_priority].
  sepcon_right_assoc; cancel.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_16 : _MutexAbandon_which_implies_wit_16.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial.
  - Goal_apply proof_of__MutexAbandon_which_implies_wit_16_split_goal_1.
Qed.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof. Admitted.

