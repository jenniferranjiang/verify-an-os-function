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
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_2 : _MutexDelete_which_implies_wit_1_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_3 : _MutexDelete_which_implies_wit_1_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_4 : _MutexDelete_which_implies_wit_1_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial : _MutexDelete_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_1 : _MutexDelete_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial : _MutexDelete_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexDelete_which_implies_wit_2 : _MutexDelete_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.
Proof. Admitted.

