From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import KMutexReleaseAllByHolder_goal.
From CRTOS_Verify.VC.mutex Require Import KMutexReleaseAllByHolder_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.KMutexReleaseAllByHolder.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.VC.mutex.KMutexReleaseAllByHolder_lib.
Local Open Scope sac.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1 : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1 : KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null : KMutexReleaseAllByHolder_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live : KMutexReleaseAllByHolder_entail_wit_3_1_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live : KMutexReleaseAllByHolder_entail_wit_3_2_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_4_live : KMutexReleaseAllByHolder_entail_wit_4_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live : KMutexReleaseAllByHolder_entail_wit_5_1_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live : KMutexReleaseAllByHolder_entail_wit_5_2_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live : KMutexReleaseAllByHolder_entail_wit_6_1_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Right.
  Exists (prefix ++ [original]) tail post committed front rest next.
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live : KMutexReleaseAllByHolder_entail_wit_6_2_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Left.
  Exists (prefix ++ [original]) tail post committed.
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    rewrite PreH2.
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live : KMutexReleaseAllByHolder_entail_wit_6_3_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (release_snoc_nonholder__advancing_loop task before released prefix original
       ltac:(assumption) ltac:(assumption)) as Hnew.
  pose proof (release_reappend_nonholder__advancing_loop released original tail) as Happend.
  assert (Hstate : current =
    replace_mutexes
      (os_mutexes (replace_mutexes (os_mutexes released ++ [original]) released) ++ tail)
      (replace_mutexes (os_mutexes released ++ [original]) released)).
  { rewrite Happend. congruence. }
  Right.
  Exists (prefix ++ [original]) tail current (replace_mutexes (os_mutexes released ++ [original]) released) front rest next.
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live : KMutexReleaseAllByHolder_entail_wit_6_4_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (release_snoc_nonholder__advancing_loop task before released prefix original
       ltac:(assumption) ltac:(assumption)) as Hnew.
  pose proof (release_reappend_nonholder__advancing_loop released original tail) as Happend.
  assert (Hstate : current =
    replace_mutexes
      (os_mutexes (replace_mutexes (os_mutexes released ++ [original]) released) ++ tail)
      (replace_mutexes (os_mutexes released ++ [original]) released)).
  { rewrite Happend. congruence. }
  Left.
  Exists (prefix ++ [original]) tail current (replace_mutexes (os_mutexes released ++ [original]) released).
  split_pure_spatial.
  - match goal with
    | |- context [wand ?P ?Q] => sep_apply_l_atomic (derivable1_wand_elim2 P Q)
    end.
    rewrite PreH2.
    cancel.
  - split_pures; dump_pre_spatial; try assumption; try reflexivity;
    rewrite <- app_assoc; cbn [app]; congruence.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_return_wit_2_live : KMutexReleaseAllByHolder_return_wit_2_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_1 : KMutexReleaseAllByHolder_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2 : KMutexReleaseAllByHolder_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_4 : KMutexReleaseAllByHolder_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_5 : KMutexReleaseAllByHolder_which_implies_wit_5.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (release_borrow_inv_next__advancing_loop sg current
    (os_mutexes released) original tail node PreH2 ltac:(rewrite PreH3, <- app_assoc; reflexivity)).
  Intros next.
  match goal with
  | H : (next = _) /\ (tail <> [] -> _) |- _ => destruct H as [Hval Hnz]
  end.
  destruct tail as [|front rest].
  - Right. Exists next.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto.
  - Left. Exists next front rest.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto; apply Hnz; discriminate.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7 : KMutexReleaseAllByHolder_which_implies_wit_7.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_8 : KMutexReleaseAllByHolder_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9 : KMutexReleaseAllByHolder_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10 : KMutexReleaseAllByHolder_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_11 : KMutexReleaseAllByHolder_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13 : KMutexReleaseAllByHolder_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_14 : KMutexReleaseAllByHolder_which_implies_wit_14.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16 : KMutexReleaseAllByHolder_which_implies_wit_16.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17 : KMutexReleaseAllByHolder_which_implies_wit_17.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18 : KMutexReleaseAllByHolder_which_implies_wit_18.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20 : KMutexReleaseAllByHolder_which_implies_wit_20.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_21 : KMutexReleaseAllByHolder_which_implies_wit_21.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (release_borrow_inv_next__advancing_loop sg post
    (os_mutexes released) finished tail node
    ltac:(rewrite PreH2, PreH3; reflexivity) ltac:(rewrite PreH4, <- app_assoc; reflexivity)).
  Intros next.
  match goal with
  | H : (next = _) /\ (tail <> [] -> _) |- _ => destruct H as [Hval Hnz]
  end.
  destruct tail as [|front rest].
  - Right. Exists next.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto.
  - Left. Exists next front rest.
    split_pure_spatial.
    + cancel.
    + split_pures; dump_pre_spatial; auto; apply Hnz; discriminate.
Qed.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof. Admitted.

