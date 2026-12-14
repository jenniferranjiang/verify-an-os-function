From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.mutex Require Import MutexObtain_goal.
From CRTOS_Verify.VC.mutex Require Import MutexObtain_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.lib.mutex.KMutexObtain.
Require Import CRTOS_Verify.VC.mutex.MutexObtain_lib.
Local Open Scope sac.

Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_1_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc : _MutexObtain_entail_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_2_null_split_goal_1 : _MutexObtain_entail_wit_2_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_2_null : _MutexObtain_entail_wit_2_null.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_3_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc : _MutexObtain_entail_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_4_null_split_goal_1 : _MutexObtain_entail_wit_4_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_4_null : _MutexObtain_entail_wit_4_null.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_5_nonnull_oc : _MutexObtain_entail_wit_5_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc : _MutexObtain_entail_wit_6_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc : _MutexObtain_entail_wit_6_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc : _MutexObtain_entail_wit_6_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_7_nonnull_oc : _MutexObtain_entail_wit_7_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc : _MutexObtain_entail_wit_8_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_9_nonnull_oc : _MutexObtain_entail_wit_9_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_10_nonnull_oc : _MutexObtain_entail_wit_10_nonnull_oc.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  Exists held
    (mutex_obtain_write (mutex_addr original) (mutex_value original - 1)
       (unsigned_last_nbits (mutex_recursive_count original + 1) 8)
       cached (tsmCurPrio (tdSchedMember desc))
       (mutex_task_status cached KOK held)).
  split_pure_spatial.
  - cancel (InsideCritical sg held).
    match goal with
    | |- context [wand ?A ?B] => sep_apply_r_atomic (derivable1_wand_elim2 A B)
    end.
    sepcon_right_assoc. repeat progress cancel.
  - split_pures; dump_pre_spatial; try lia.
    all: first [
      solve [eapply (acquire_safe__positive_acquire sg (mutex_addr original) msec cached
          seen held original desc X); eassumption || lia]
      | exact I].
Qed.



Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc : _MutexObtain_entail_wit_11_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_3.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_4.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_5.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_6.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc : _MutexObtain_entail_wit_12_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_13_nonnull_oc : _MutexObtain_entail_wit_13_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_14_1_nonnull_oc : _MutexObtain_entail_wit_14_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_14_2_nonnull_oc : _MutexObtain_entail_wit_14_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_15_1_nonnull_oc : _MutexObtain_entail_wit_15_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_15_2_nonnull_oc : _MutexObtain_entail_wit_15_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_16_nonnull_oc : _MutexObtain_entail_wit_16_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_17_nonnull_oc : _MutexObtain_entail_wit_17_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc : _MutexObtain_entail_wit_18_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_19_1_nonnull_oc : _MutexObtain_entail_wit_19_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_19_2_nonnull_oc : _MutexObtain_entail_wit_19_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_19_3_nonnull_oc : _MutexObtain_entail_wit_19_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_20_nonnull_oc : _MutexObtain_entail_wit_20_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_21_nonnull_oc : _MutexObtain_entail_wit_21_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc : _MutexObtain_entail_wit_22_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_23_nonnull_oc : _MutexObtain_entail_wit_23_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc : _MutexObtain_entail_wit_24_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_25_nonnull_oc : _MutexObtain_entail_wit_25_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_2.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc : _MutexObtain_entail_wit_26_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_entail_wit_27_nonnull_oc : _MutexObtain_entail_wit_27_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_1_nonnull_oc : _MutexObtain_return_wit_1_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_2_nonnull_oc : _MutexObtain_return_wit_2_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_3_nonnull_oc : _MutexObtain_return_wit_3_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_4_nonnull_oc : _MutexObtain_return_wit_4_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_7_nonnull_oc : _MutexObtain_return_wit_7_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_8_nonnull_oc : _MutexObtain_return_wit_8_nonnull_oc.
Proof. Admitted.

Lemma proof_of__MutexObtain_return_wit_9_null_split_goal_1 : _MutexObtain_return_wit_9_null_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_return_wit_9_null : _MutexObtain_return_wit_9_null.
Proof. Admitted.

Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial : _MutexObtain_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_1 : _MutexObtain_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial : _MutexObtain_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_2 : _MutexObtain_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial : _MutexObtain_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_3 : _MutexObtain_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial : _MutexObtain_which_implies_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_5 : _MutexObtain_which_implies_wit_5.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial : _MutexObtain_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_6 : _MutexObtain_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial : _MutexObtain_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_8 : _MutexObtain_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial : _MutexObtain_which_implies_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_9 : _MutexObtain_which_implies_wit_9.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial : _MutexObtain_which_implies_wit_10_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_10 : _MutexObtain_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial : _MutexObtain_which_implies_wit_11_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_11 : _MutexObtain_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial : _MutexObtain_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_12 : _MutexObtain_which_implies_wit_12.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial : _MutexObtain_which_implies_wit_13_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_13 : _MutexObtain_which_implies_wit_13.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_1 : _MutexObtain_which_implies_wit_15_split_goal_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  prop_apply_p (valid_store_ushort (&(mutex # "Mutex" ->ₛ "val")) (mutex_value original)).
  Intros_p Hrange.
  dump_pre_spatial. lia.
Qed.


Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial : _MutexObtain_which_implies_wit_15_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  apply derivable1_wand_elim2.
Qed.


Lemma proof_of__MutexObtain_which_implies_wit_15 : _MutexObtain_which_implies_wit_15.
Proof.
  aggressive_pre_process.
  - Goal_apply proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial.
  - Goal_apply proof_of__MutexObtain_which_implies_wit_15_split_goal_1.
Qed.


Lemma proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial : _MutexObtain_which_implies_wit_16_split_goal_spatial.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  subst mutex.
  set (p := mutex_addr original).
  set (st := mutex_task_status cached KOK held).
  set (v := mutex_value original - 1).
  set (c := unsigned_last_nbits (mutex_recursive_count original + 1) 8).
  set (q := tsmCurPrio (tdSchedMember desc)).
  set (f := fun a => mutex_runtime_fields a v c cached q).
  set (wait := pure_suspend_sched_link (task_desc_map (os_tasks st))).
  set (ms := os_mutexes st).
  set (newms := mutex_runtime_update p f ms).
  set (stable := os_mutex_stable sg).
  assert (Hms : mutex_delete_find_addr p ms = Some original).
  { unfold ms, st, p, mutex_task_status. rewrite PreH3. exact PreH2. }
  assert (Hdesc : task_desc_map (os_tasks st) cached = Some (set_task_desc_exstatus desc KOK)).
  { apply acquire_cleared_lookup__positive_acquire. exact PreH3. }
  pose proof (acquire_update_projections__positive_acquire p v c cached q ms)
    as [Hids [Hbucket Hpending]].
  fold f newms in Hids, Hbucket, Hpending.
  assert (Hmanager : mutex_manager newms = mutex_manager ms).
  { unfold mutex_manager. rewrite Hids. f_equal.
    apply map_ext. intro i. apply Hbucket. }
  lazymatch goal with |- _ |-- ?R => change (os_inv sg st |-- R) end.
  unfold os_inv at 1. fold wait ms stable.
  Intros_p Hworld.
  unfold mutex_inv at 1. Intros.
  unfold store_dll at 1. Intros firstnode lastnode.
  sep_apply_l_atomic (acquire_dllseg__positive_acquire wait ms original p v c cached q
    firstnode (mutex_list_head stable) (mutex_list_head stable) lastnode Hms).
  sep_apply_l_atomic (acquire_task_inv__positive_acquire sg st cached (set_task_desc_exstatus desc KOK) Hdesc).
  cbn [set_task_desc_exstatus tdSchedMember].
  fold p q.
  cancel (&(p # "Mutex" ->ₛ "val") # UShort |-> mutex_value original).
  cancel (&(p # "Mutex" ->ₛ "holder") # Ptr |-> mutex_holder original).
  cancel (&(p # "Mutex" ->ₛ "origin_prio") # UChar |-> mutex_original_priority original).
  cancel (&(p # "Mutex" ->ₛ "recursive_cnt") # UChar |-> mutex_recursive_count original).
  cancel (&(cached # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio") # UChar |-> q).
  apply_sepcon_adjoint.
  unfold os_inv.
  cbn [mutex_obtain_write mutex_runtime_write replace_mutexes os_tasks os_semaphores os_events os_dataqueues
    os_mutexes os_tick os_delays os_assign zombie_queue os_recycle os_idle os_isr os_exstatus].
  fold f newms wait stable.
  split_pure_spatial.
  - unfold mutex_inv.
    split_pure_spatial.
    + lazymatch goal with
      | |- _ |-- ?R => lazymatch R with context [mutex_manager ?M] => change (mutex_manager M) with (mutex_manager newms) end
      end.
      rewrite Hmanager.
      unfold store_dll at 1.
      Exists firstnode lastnode.
      split_pure_spatial.
      * sepcon_right_assoc.
        lazymatch goal with
        | |- _ |-- ?R => lazymatch R with context [task_inv ?SG ?S] =>
            change (task_inv SG S) with (task_inv sg (replace_mutexes newms st))
          end
        end.
        sep_apply_r_atomic (acquire_preserve_task_inv__positive_acquire sg st newms).
        sepcon_right_assoc.
        match goal with
        | |- context [wand ?A (task_inv _ _)] => sep_apply_r_atomic (derivable1_wand_elim2 A (task_inv sg st))
        end.
        sepcon_right_assoc.
        lazymatch goal with
        | |- ?L |-- ?R =>
          lazymatch L with context [wand ?A (dllseg ?F ?x ?px ?y ?py ?l)] =>
            let B := constr:(dllseg F x px y py l) in
            lazymatch R with context [dllseg ?F' ?x' ?px' ?y' ?py' ?l'] =>
                  change (dllseg F' x' px' y' py' l') with B
            end;
            sep_apply_r_atomic (derivable1_wand_elim2 A B)
          end
        end.
        change (tick_inv sg (mutex_obtain_write p v c cached q st)) with (tick_inv sg st).
        change (delay_inv sg (mutex_obtain_write p v c cached q st)) with (delay_inv sg st).
        change (assign_inv sg (mutex_obtain_write p v c cached q st)) with (assign_inv sg st).
        change (exstatus_inv sg (mutex_obtain_write p v c cached q st)) with (exstatus_inv sg st).
        sepcon_right_assoc. repeat progress cancel.
      * dump_pre_spatial.
        destruct H0 as [Hhead [Hlast [Hfirst Hall]]].
        repeat split; try assumption.
        exact (acquire_dll_nodes_nonzero__positive_acquire p v c cached q ms Hall).
    + dump_pre_spatial. assumption.
  - dump_pre_spatial. apply acquire_world_wf__positive_acquire. exact Hworld.
Qed.



Lemma proof_of__MutexObtain_which_implies_wit_16 : _MutexObtain_which_implies_wit_16.
Proof.
  aggressive_pre_process.
  Goal_apply proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial.
Qed.



Lemma proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial : _MutexObtain_which_implies_wit_17_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_17 : _MutexObtain_which_implies_wit_17.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial : _MutexObtain_which_implies_wit_18_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_18 : _MutexObtain_which_implies_wit_18.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial : _MutexObtain_which_implies_wit_19_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_19 : _MutexObtain_which_implies_wit_19.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial : _MutexObtain_which_implies_wit_20_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_20 : _MutexObtain_which_implies_wit_20.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial : _MutexObtain_which_implies_wit_21_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_21 : _MutexObtain_which_implies_wit_21.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial : _MutexObtain_which_implies_wit_23_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_23 : _MutexObtain_which_implies_wit_23.
Proof. Admitted.

Lemma proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial : _MutexObtain_which_implies_wit_24_split_goal_spatial.
Proof. Abort.

Lemma proof_of__MutexObtain_which_implies_wit_24 : _MutexObtain_which_implies_wit_24.
Proof. Admitted.

Lemma proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic : LinklistSuspend_mutex_ic_entail_mutex_prio_ic.
Proof. Admitted.

