From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import LinklistResumeAll_goal.
From CRTOS_Verify.VC.mutex Require Import LinklistResumeAll_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.VC.mutex.LinklistResumeAll_lib.
Local Open Scope sac.

Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc : LinklistResumeAll_entail_wit_1_published_waiters_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1 : LinklistResumeAll_entail_wit_2_null_oc_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc : LinklistResumeAll_entail_wit_2_null_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc : LinklistResumeAll_entail_wit_3_mutex_waiters_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc : LinklistResumeAll_entail_wit_4_published_waiters_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc : LinklistResumeAll_entail_wit_5_mutex_waiters_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_6_live : LinklistResumeAll_entail_wit_6_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_7_live : LinklistResumeAll_entail_wit_7_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_8_live : LinklistResumeAll_entail_wit_8_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_9_live : LinklistResumeAll_entail_wit_9_live.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_entail_wit_10_live : LinklistResumeAll_entail_wit_10_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists current.
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) next).
    cancel.
  - split_pures.
    + dump_pre_spatial.
      eapply resume_empty_exec__batch_exit; [exact PreH9|exact PreH10| |exact PreH13].
      eapply resume_empty_effect__batch_exit; [exact PreH3|exact PreH12|].
      replace (resume_all_queue_head selected) with next at 2 by congruence.
      exact PreH6.
Qed.

Lemma proof_of_LinklistResumeAll_entail_wit_11_live : LinklistResumeAll_entail_wit_11_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists current.
  split_pure_spatial.
  - sep_apply_l_atomic (store_ptr_undef_store_ptr (&("node")) next).
    cancel.
  - split_pures.
    + dump_pre_spatial.
      eapply resume_empty_exec__batch_exit; [exact PreH9|exact PreH10| |exact PreH13].
      eapply resume_empty_effect__batch_exit; [exact PreH3|exact PreH12|].
      replace (resume_all_queue_head selected) with next at 2 by congruence.
      exact PreH6.
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_1_live : LinklistResumeAll_return_wit_1_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity; exact PreH2.
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_2_live : LinklistResumeAll_return_wit_2_live.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists after.
  split_pure_spatial.
  - cancel.
  - split_pures; dump_pre_spatial; try reflexivity; exact PreH2.
Qed.

Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1 : LinklistResumeAll_return_wit_3_null_oc_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc : LinklistResumeAll_return_wit_3_null_oc.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure : LinklistResumeAll_partial_solve_wit_15_live_pure.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure : LinklistResumeAll_partial_solve_wit_16_live_pure.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_1 : LinklistResumeAll_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_2 : LinklistResumeAll_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial : LinklistResumeAll_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_5 : LinklistResumeAll_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial : LinklistResumeAll_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_6 : LinklistResumeAll_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_7 : LinklistResumeAll_which_implies_wit_7.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_8 : LinklistResumeAll_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial : LinklistResumeAll_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_9 : LinklistResumeAll_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial : LinklistResumeAll_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_10 : LinklistResumeAll_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial : LinklistResumeAll_which_implies_wit_11_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_11 : LinklistResumeAll_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial : LinklistResumeAll_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_12 : LinklistResumeAll_which_implies_wit_12.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_13 : LinklistResumeAll_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_14 : LinklistResumeAll_which_implies_wit_14.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial : LinklistResumeAll_which_implies_wit_17_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_17 : LinklistResumeAll_which_implies_wit_17.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial : LinklistResumeAll_which_implies_wit_18_split_goal_spatial.
Proof. Abort.

Lemma proof_of_LinklistResumeAll_which_implies_wit_18 : LinklistResumeAll_which_implies_wit_18.
Proof. Admitted.

Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.
Proof. Admitted.

Lemma proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.
Proof. Admitted.

