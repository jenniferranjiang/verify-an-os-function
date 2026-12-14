From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexCreate220_goal.
From CRTOS_Verify.VC.mutex Require Import MutexCreate220_proof_auto.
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
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2 : _MutexCreate_partial_solve_wit_3_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3 : _MutexCreate_partial_solve_wit_3_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_3_pure : _MutexCreate_partial_solve_wit_3_pure.
Proof. Admitted.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1 : _MutexCreate_partial_solve_wit_13_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_partial_solve_wit_13_pure : _MutexCreate_partial_solve_wit_13_pure.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_1 : _MutexCreate_which_implies_wit_1_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_2 : _MutexCreate_which_implies_wit_1_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial : _MutexCreate_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_1 : _MutexCreate_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_1 : _MutexCreate_which_implies_wit_2_split_goal_1.
Proof. LLM_pre_process ltac:(lia || int_auto).
destruct (in_dec Z.eq_dec mutex (map mutex_addr (os_mutexes st_lock))) as [Hin|Hfresh].
2: { dump_pre_spatial. exact Hfresh. }
apply in_map_iff in Hin. destruct Hin as [m [Heq Hin]].
apply in_split in Hin. destruct Hin as [l1 [l2 Hlist]].
unfold os_inv, mutex_inv. rewrite Hlist, map_app. unfold store_dll at 1.
Intros h pt.
sep_apply_l_atomic (dllseg_split (store_mutex (pure_suspend_sched_link (task_desc_map (os_tasks st_lock)))) h (mutex_list_head (os_mutex_stable sg)) (mutex_list_head (os_mutex_stable sg)) pt (map mutex_link_node l1) (map mutex_link_node (m::l2))).
Intros y py.
cbn [map dllseg mutex_link_node]. Intros z.
change (mutex_link_node m).(data) with m.
prop_apply_p (mutex_payload_conflict__invariant_open_failure (pure_suspend_sched_link (task_desc_map (os_tasks st_lock))) y m mutex Heq).
Intros_p Hfalse. contradiction.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_2 : _MutexCreate_which_implies_wit_2_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, mutex_inv.
  Intros_p H.
  Intros_p Hctx.
  dump_pre_spatial.
  exact Hctx.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_3 : _MutexCreate_which_implies_wit_2_split_goal_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold MutexZero.
  Intros_p H.
  dump_pre_spatial.
  tauto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_4 : _MutexCreate_which_implies_wit_2_split_goal_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold MutexZero.
  Intros_p H.
  dump_pre_spatial.
  tauto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial : _MutexCreate_which_implies_wit_2_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold os_inv, mutex_inv, mutex_create_frame, MutexZero.
  Intros_p Hwf.
  Intros_p Hctx.
  Intros_p Hp.
  match goal with H : mutex_context _ |- _ =>
    unfold mutex_context in H; destruct H as [Hm [_ [_ [_ [_ [Hl _]]]]]]
  end.
  rewrite Hm, Hl.
  sep_apply_l_atomic (CRTOS_Verify.lib.semaphore.SemaphoreInv.zero_idnode_insert_ready (&(mutex # "Mutex" ->ₛ "id"))).
  split_pure_spatial.
  - cancel.
  - dump_pre_spatial.
  assumption.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_2 : _MutexCreate_which_implies_wit_2.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_1.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_2.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_3.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_2_split_goal_4.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_1 : _MutexCreate_which_implies_wit_3_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_2 : _MutexCreate_which_implies_wit_3_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial : _MutexCreate_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_3 : _MutexCreate_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_4 : _MutexCreate_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial : _MutexCreate_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexCreate_which_implies_wit_5 : _MutexCreate_which_implies_wit_5.
Proof. Admitted.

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

