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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct H as [Hrange _]. lia.
Qed.

Lemma proof_of__MutexCreate_entail_wit_1_1 : _MutexCreate_entail_wit_1_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexCreate_entail_wit_1_1_split_goal_1.
Qed.

Lemma proof_of__MutexCreate_entail_wit_1_2_split_goal_1 : _MutexCreate_entail_wit_1_2_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexCreate_entail_wit_1_2 : _MutexCreate_entail_wit_1_2.
Proof. Admitted.

Lemma proof_of__MutexCreate_return_wit_2 : _MutexCreate_return_wit_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_lock.
  split_pure_spatial.
  - cancel (OutsideCritical sg st_lock).
  - split_pures; dump_pre_spatial; unfold NOMEMORY in *; auto.
Qed.

Lemma proof_of__MutexCreate_return_wit_3 : _MutexCreate_return_wit_3.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  pose proof (malloc_addr_positive _ _ PreH3).
  exfalso; lia.
Qed.

Lemma proof_of__MutexCreate_return_wit_4 : _MutexCreate_return_wit_4.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists before.
  split_pure_spatial.
  - cancel (OutsideCritical sg before).
  - split_pures; dump_pre_spatial; try reflexivity.
    unfold abs_mutex_create in PreH4 at 1.
    prog_nf in PreH4.
    safe_choice_l PreH4.
    exact PreH4.
Qed.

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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_2 : _MutexCreate_which_implies_wit_3_split_goal_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  dump_pre_spatial.
  unfold abs_mutex_create in PreH5 at 1.
  prog_nf in PreH5.
  safe_choice_r PreH5.
  eapply (highstependret_derive (task_atomic_cmd (abs_mutex_create_locked sg))
    (LastSeen before) (-NOMEMORY) (fun _ => LastSeen st_lock)); [| exact PreH5].
  intros states Hseen.
  exists (Crtos_RTrans st_lock).
  split; [|unfold LastSeen; reflexivity].
  eapply task_atomic_cmd_intro with (before := st_lock).
  - unfold LastSeen in Hseen. apply (proj2 (Hseen st_lock)). exact PreH6.
  - exact PreH7.
  - left. auto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial : _MutexCreate_which_implies_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  unfold mutex_create_frame.
  Intros_p Hwf.
  pose proof (proj1 (proj2 (os_wf_context _ _ Hwf))) as Hctx.
  pose proof Hctx as Hroots.
  unfold mutex_context in Hroots.
  destruct Hroots as [Hm [_ [_ [_ [_ [Hl _]]]]]].
  unfold os_inv, mutex_inv, MutexRaw.
  rewrite Hm, Hl.
  split_pure_spatial.
  - unfold NodeZero, NodeStorage, MutexPadding.
    split_pure_spatial.
    + rewrite (store_ushort_undef_store_ushort (&(mutex # "Mutex" ->ₛ "val")) 0) at 1.
      rewrite (store_uchar_undef_store_uchar (&(mutex # "Mutex" ->ₛ "recursive_cnt")) 0) at 1.
      rewrite (store_uchar_undef_store_uchar (&(mutex # "Mutex" ->ₛ "origin_prio")) 0) at 1.
      rewrite (store_ptr_undef_store_ptr (&(mutex # "Mutex" ->ₛ "holder")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "pend_list")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_prev")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "pend_list")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_next")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "link")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_prev")) 0) at 1.
      let p := constr:(&(mutex # "Mutex" ->ₛ "link")) in rewrite (store_ptr_undef_store_ptr (&(p # "SysDoubleLinklistNode" ->ₛ "node_next")) 0) at 1.
      rewrite (CharArray.full_to_undef_full (mutex+2) 2 (repeat_Z 0 2)) at 1.
      sepcon_right_assoc. cancel.
    + split_pures; dump_pre_spatial; auto.
  - split_pures; dump_pre_spatial; auto.
Qed.

Lemma proof_of__MutexCreate_which_implies_wit_3 : _MutexCreate_which_implies_wit_3.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial.
  - Goal_apply proof_of__MutexCreate_which_implies_wit_3_split_goal_2.
Qed.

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

