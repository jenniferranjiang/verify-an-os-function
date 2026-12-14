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
Proof. Admitted.

Lemma proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc : _MutexAbandon_entail_wit_6_3_nonnull_oc.
Proof. Admitted.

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
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct (found_prefix__holder_counter _ _ _ PreH2) as (pre & suf & Hlist & Haddr).
  subst mutex.
  unfold os_inv at 1. unfold mutex_inv at 1.
  Intros.
  rewrite Hlist.
  sep_apply_l_atomic (dll_borrow_field__holder_counter
    (pure_suspend_sched_link (task_desc_map (os_tasks held)))
    (mutex_list_head (os_mutex_stable sg)) pre original original suf _ _
    eq_refl (fun q => holder_payload__holder_counter _ q original)).
  cancel (store_ptr ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex")) "holder")))) (mutex_holder original)).
  apply_sepcon_adjoint.
  match goal with |- context[(?P -* ?R)%sac] =>
    sep_apply_l_atomic (derivable1_wand_elim2 P R) end.
  unfold os_inv, mutex_inv.
  rewrite Hlist.
  split_pure_spatial.
  - sepcon_right_assoc. cancel.
  - apply _derivable1_andp_intros; dump_pre_spatial; assumption.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_1 : _MutexAbandon_which_implies_wit_1.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial : _MutexAbandon_which_implies_wit_3_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_3 : _MutexAbandon_which_implies_wit_3.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_4 : _MutexAbandon_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial : _MutexAbandon_which_implies_wit_5_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_5 : _MutexAbandon_which_implies_wit_5.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial : _MutexAbandon_which_implies_wit_6_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  destruct (found_prefix__holder_counter _ _ _ PreH2) as (pre & suf & Hlist & Haddr & Hpre).
  subst mutex.
  set (count := unsigned_last_nbits (mutex_recursive_count original - 1) 8).
  set (new := mutex_runtime_fields original (mutex_value original) count
    (mutex_holder original) (mutex_original_priority original)).
  assert (Hupdate : mutex_abandon_write (mutex_addr original) (mutex_value original)
    count (mutex_holder original) (mutex_original_priority original) held =
    replace_mutexes (pre ++ new :: suf) held).
  { unfold mutex_abandon_write, mutex_runtime_write. rewrite Hlist.
    rewrite update_prefix__holder_counter by assumption || reflexivity. reflexivity. }
  rewrite Hupdate.
  unfold os_inv at 1. unfold mutex_inv at 1.
  Intros.
  rewrite Hlist.
  sep_apply_l_atomic (dll_borrow_field__holder_counter
    (pure_suspend_sched_link (task_desc_map (os_tasks held)))
    (mutex_list_head (os_mutex_stable sg)) pre original new suf _ _
    eq_refl (fun q => count_payload__holder_counter _ q original count)).
  cancel (store_uchar ((CNotation.eval_addr_expr (CNotation.RE_addr_of (CNotation.LE_arrow_field (CNotation.RE_const (mutex_addr original) (CNotation.FET_alias "Mutex")) "recursive_cnt")))) (mutex_recursive_count original)).
  apply_sepcon_adjoint.
  match goal with |- context[(?P -* ?R)%sac] =>
    sep_apply_l_atomic (derivable1_wand_elim2 P R) end.
  unfold os_inv, mutex_inv.
  sep_apply_l_atomic (task_frame__holder_counter sg held (pre ++ new :: suf)).
  change (tick_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (tick_inv sg held).
  change (delay_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (delay_inv sg held).
  change (assign_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (assign_inv sg held).
  change (exstatus_inv sg (replace_mutexes (pre ++ new :: suf) held)) with (exstatus_inv sg held).
  cbn [replace_mutexes os_mutexes os_tasks os_recycle os_idle os_events os_semaphores
    os_isr os_dataqueues zombie_queue].
  subst new.
  rewrite count_manager__holder_counter.
  split_pure_spatial.
  - sepcon_right_assoc. cancel.
  - apply _derivable1_andp_intros; dump_pre_spatial.
    + apply count_world__holder_counter; assumption.
    + assumption.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_6 : _MutexAbandon_which_implies_wit_6.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial : _MutexAbandon_which_implies_wit_8_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  rewrite PreH2.
  apply derivable1_wand_elim2.
Qed.

Lemma proof_of__MutexAbandon_which_implies_wit_8 : _MutexAbandon_which_implies_wit_8.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial.
Qed.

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
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial : _MutexAbandon_which_implies_wit_16_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexAbandon_which_implies_wit_16 : _MutexAbandon_which_implies_wit_16.
Proof. Admitted.

Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.
Proof. Admitted.

