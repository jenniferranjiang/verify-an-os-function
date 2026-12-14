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
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live : KMutexReleaseAllByHolder_entail_wit_6_2_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live : KMutexReleaseAllByHolder_entail_wit_6_3_live.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live : KMutexReleaseAllByHolder_entail_wit_6_4_live.
Proof. Admitted.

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
Proof. Admitted.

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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  apply map_eq_nil in PreH2. exact PreH2.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  sep_apply_l_atomic (derivable1_wand_elim2
    (@store_dll Z (pure_suspend_sched_link current.(os_tasks).(task_desc_map))
       &((mutex) # "Mutex" ->ₛ "pend_list") (map mutex_wait_node original.(mutex_pending_addrs)))
    (os_inv sg zero_state)).
  subst mutex zero_state zeroed.
  sep_apply_l_atomic (triple_os_borrow__empty_payload sg
     (replace_mutexes (os_mutexes released ++
       mutex_runtime_fields original (mutex_value original) 0
          (mutex_holder original) (mutex_original_priority original) :: tail) current)
     (os_mutexes released)
     (mutex_runtime_fields original (mutex_value original) 0
          (mutex_holder original) (mutex_original_priority original)) tail
     (unsigned_last_nbits (mutex_value original + 1) 16) 0 255 eq_refl).
  cbn [mutex_runtime_fields mutex_addr mutex_value mutex_recursive_count mutex_holder
    mutex_original_priority replace_mutexes os_mutexes].
  sepcon_right_assoc; cancel.
  lazymatch goal with
  | |- wand _ (os_inv sg ?updated) |-- wand _ (os_inv sg ?cleared) =>
      replace updated with cleared by reflexivity
  end.
  cancel.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18 : KMutexReleaseAllByHolder_which_implies_wit_18.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial.
  - Goal_apply proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1.
Qed.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial.
Proof. Abort.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20 : KMutexReleaseAllByHolder_which_implies_wit_20.
Proof. Admitted.

Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_21 : KMutexReleaseAllByHolder_which_implies_wit_21.
Proof. Admitted.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof. Admitted.

