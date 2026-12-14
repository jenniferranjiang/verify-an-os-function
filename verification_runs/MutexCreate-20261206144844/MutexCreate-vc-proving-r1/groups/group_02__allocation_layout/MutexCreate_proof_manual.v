From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexCreate_goal.
From CRTOS_Verify.VC.mutex Require Import MutexCreate_proof_auto.
Require Import CRTOS_Verify.lib.common.AllocationAddress.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.mutex.KMutexCreate.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec.
Require Import CRTOS_Verify.lib.task.KTaskWakeup.
Import DLL IDNode.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Local Open Scope sac.

Lemma proof_of__MutexCreate_entail_wit_1_1_split_goal_1 : _MutexCreate_entail_wit_1_1_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_entail_wit_1_1 : _MutexCreate_entail_wit_1_1.
Proof. Admitted.

Lemma proof_of__MutexCreate_entail_wit_1_2_split_goal_1 : _MutexCreate_entail_wit_1_2_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_entail_wit_1_2 : _MutexCreate_entail_wit_1_2.
Proof. Admitted.

Lemma proof_of__MutexCreate_return_wit_2 : _MutexCreate_return_wit_2.
Proof. Admitted.

Lemma proof_of__MutexCreate_return_wit_3 : _MutexCreate_return_wit_3.
Proof. Admitted.

Lemma proof_of__MutexCreate_return_wit_4 : _MutexCreate_return_wit_4.
Proof. Admitted.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1 : _MutexCreate_partial_solve_wit_3_pure_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. subst retval. exact (malloc_addr_positive _ _ PreH5).
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2 : _MutexCreate_partial_solve_wit_3_pure_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. subst retval. exact (malloc_addr_bound _ _ PreH5).
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3 : _MutexCreate_partial_solve_wit_3_pure_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial. subst retval. exact (malloc_addr_aligned _ _ PreH5).
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure : _MutexCreate_partial_solve_wit_3_pure.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2.
  Goal_apply proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3.
Qed.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1 : _MutexCreate_partial_solve_wit_13_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure : _MutexCreate_partial_solve_wit_13_pure.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_1 : _MutexCreate_which_implies_wit_1_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (mutex_field_offset_axiom mutex PreH3) as Hlayout.
  unfold mutex_field_offset_ok in Hlayout.
  destruct Hlayout as [_ [_ [_ [_ [_ [_ [_ [_ [Hlink _]]]]]]]]].
  rewrite Hlink. dump_pre_spatial. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_2 : _MutexCreate_which_implies_wit_1_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (mutex_field_offset_axiom mutex PreH3) as Hlayout.
  unfold mutex_field_offset_ok in Hlayout.
  destruct Hlayout as [_ [_ [_ [_ [_ [_ [_ [Hpend _]]]]]]]].
  rewrite Hpend. dump_pre_spatial. lia.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial : _MutexCreate_which_implies_wit_1_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply (mutex_zero_bytes__zero_bytes mutex PreH1 PreH2 PreH3).
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_1 : _MutexCreate_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial.
  Goal_apply proof_of__MutexCreate_which_implies_wit_1_split_goal_1.
  Goal_apply proof_of__MutexCreate_which_implies_wit_1_split_goal_2.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_1 : _MutexCreate_which_implies_wit_2_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_2 : _MutexCreate_which_implies_wit_2_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_3 : _MutexCreate_which_implies_wit_2_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_4 : _MutexCreate_which_implies_wit_2_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial : _MutexCreate_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_2 : _MutexCreate_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_1 : _MutexCreate_which_implies_wit_3_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_2 : _MutexCreate_which_implies_wit_3_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial : _MutexCreate_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3 : _MutexCreate_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_4 : _MutexCreate_which_implies_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold NodeZero. simpl.
  repeat rewrite addr_of_arrow_field.
  repeat rewrite eval_addr.
  match goal with
  | |- store_ptr ?p 0 ** store_ptr ?q 0 |-- _ =>
      sep_apply_l_atomic (store_ptr_undef_store_ptr p 0);
      sep_apply_l_atomic (store_ptr_undef_store_ptr q 0)
  end.
  cancel.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial : _MutexCreate_which_implies_wit_5_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold store_mutex, mutex_created.
  cbn [mutex_addr mutex_value mutex_recursive_count mutex_original_priority
       mutex_holder mutex_pending_addrs map].
  unfold occupy_dll_node, NodeZero.
  Exists 0 0.
  split_pure_spatial.
  - cancel.
    unfold store_node_self_linked, store_dll.
    Exists (&(mutex # "Mutex" ->ₛ "pend_list"))
           (&(mutex # "Mutex" ->ₛ "pend_list")).
    cbn [dllseg dll_nodes_nonzero].
    split_pure_spatial.
    + repeat progress cancel.
    + prop_apply_p (valid_store_ptr (&(mutex # "Mutex" ->ₛ "holder")) 0).
      Intros_p Hvalid.
      pose proof (mutex_field_offset_axiom mutex PreH2) as Hlayout.
      unfold mutex_field_offset_ok in Hlayout.
      split_pures; dump_pre_spatial.
      * unfold Arch.valid_object, Arch.valid_addr_range in Hvalid. unfold dll_nodes_nonzero.
        repeat split; try constructor; lia.
      * auto.
  - dump_pre_spatial. auto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_5 : _MutexCreate_which_implies_wit_5.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_1 : _MutexCreate_which_implies_wit_6_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_2 : _MutexCreate_which_implies_wit_6_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_3 : _MutexCreate_which_implies_wit_6_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_4 : _MutexCreate_which_implies_wit_6_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial : _MutexCreate_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_6 : _MutexCreate_which_implies_wit_6.
Proof. Admitted.

