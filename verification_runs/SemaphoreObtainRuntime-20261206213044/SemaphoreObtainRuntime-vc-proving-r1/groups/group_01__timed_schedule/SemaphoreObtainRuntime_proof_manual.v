From SimpleC.Verification Require Import VCPrelude.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreObtainRuntime_goal.
From CRTOS_Verify.VC.semaphore Require Import SemaphoreObtainRuntime_proof_auto.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import CRTOS_Verify.lib.id.IdModuleSpec.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreDelete CRTOS_Verify.lib.delay.KTaskUnSetDelay.
Require Import CRTOS_Verify.lib.list.DoubleLinkListSpec CRTOS_Verify.lib.task.TaskStatusMemory CRTOS_Verify.lib.task.KTaskParseInfo.
Import IDNode DLL.
From MonadLib.MonadErr Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.pendlist.LinklistResume.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreAbandon.
Require Import CRTOS_Verify.lib.semaphore.KSemaphoreObtain.
Require Import CRTOS_Verify.lib.mutex.MutexDeleteState.
Local Open Scope sac.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_1 : _SemaphoreObtain_entail_wit_1_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_2 : _SemaphoreObtain_entail_wit_1_1_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_3 : _SemaphoreObtain_entail_wit_1_1_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1_split_goal_4 : _SemaphoreObtain_entail_wit_1_1_split_goal_4.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_1 : _SemaphoreObtain_entail_wit_1_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_1 : _SemaphoreObtain_entail_wit_1_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_2 : _SemaphoreObtain_entail_wit_1_2_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_3 : _SemaphoreObtain_entail_wit_1_2_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2_split_goal_4 : _SemaphoreObtain_entail_wit_1_2_split_goal_4.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_2 : _SemaphoreObtain_entail_wit_1_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_1 : _SemaphoreObtain_entail_wit_1_3_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_2 : _SemaphoreObtain_entail_wit_1_3_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_3 : _SemaphoreObtain_entail_wit_1_3_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3_split_goal_4 : _SemaphoreObtain_entail_wit_1_3_split_goal_4.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_1_3 : _SemaphoreObtain_entail_wit_1_3.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_1 : _SemaphoreObtain_entail_wit_3_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_2 : _SemaphoreObtain_entail_wit_3_1_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1_split_goal_spatial : _SemaphoreObtain_entail_wit_3_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_1 : _SemaphoreObtain_entail_wit_3_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_1 : _SemaphoreObtain_entail_wit_3_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_2 : _SemaphoreObtain_entail_wit_3_2_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2_split_goal_spatial : _SemaphoreObtain_entail_wit_3_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_3_2 : _SemaphoreObtain_entail_wit_3_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_4_1 : _SemaphoreObtain_entail_wit_4_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_4_2 : _SemaphoreObtain_entail_wit_4_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_4_3 : _SemaphoreObtain_entail_wit_4_3.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_1 : _SemaphoreObtain_entail_wit_5_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_2 : _SemaphoreObtain_entail_wit_5_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_5_split_goal_spatial : _SemaphoreObtain_entail_wit_5_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_5 : _SemaphoreObtain_entail_wit_5.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_6_split_goal_1 : _SemaphoreObtain_entail_wit_6_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_6_split_goal_2 : _SemaphoreObtain_entail_wit_6_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_6 : _SemaphoreObtain_entail_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_7 : _SemaphoreObtain_entail_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_8 : _SemaphoreObtain_entail_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_1 : _SemaphoreObtain_entail_wit_9_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_2 : _SemaphoreObtain_entail_wit_9_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_9_split_goal_spatial : _SemaphoreObtain_entail_wit_9_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_9 : _SemaphoreObtain_entail_wit_9.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_10 : _SemaphoreObtain_entail_wit_10.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_11_1 : _SemaphoreObtain_entail_wit_11_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_11_2 : _SemaphoreObtain_entail_wit_11_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_1 : _SemaphoreObtain_entail_wit_12_1_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1_split_goal_spatial : _SemaphoreObtain_entail_wit_12_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_1 : _SemaphoreObtain_entail_wit_12_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_1 : _SemaphoreObtain_entail_wit_12_2_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2_split_goal_spatial : _SemaphoreObtain_entail_wit_12_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_12_2 : _SemaphoreObtain_entail_wit_12_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_13_1 : _SemaphoreObtain_entail_wit_13_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_13_2 : _SemaphoreObtain_entail_wit_13_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_14_1 : _SemaphoreObtain_entail_wit_14_1.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_after
    (fun (_ : unit) => weakestpre
      (assertS (semaphore_status_entry sg task) ;;
       task_atomic_cmd (semaphore_read_status task)) X).
  split_pure_spatial.
  - cancel (InsideCritical sg held).
    exact (PreH23 st_after delay_after retval PreH2).
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + assert (Hguard : ~ (semaphore_id_invalid id \/
          (msec < 0 /\ msec <> KWAIT_FOREVER))).
      { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
      assert (Hstep : (abs_semaphore_obtain_locked id wait_time).(MonadErr.nrm)
          held (ObtainWait task) st_after).
      { apply (semaphore_obtain_wait id wait_time held st_after original task).
        - change ((In original (os_semaphores held) /\
            semaphore_id original = id) /\ held = held).
          auto.
        - exact PreH16.
        - lia.
        - unfold semaphore_obtain_wait_setup.
          split; [exact PreH9|]. split; [exact PreH10|].
          exists desc, suspended.
          split; [exact PreH11|].
          split; [rewrite <- PreH12; exact PreH17|].
          right. split; [exact PreH7|].
          exists sd, delay_after, retval, st_after.
          split; [exact PreH18|]. split; [exact PreH2|].
          left. repeat split; assumption || reflexivity. }
      unfold abs_semaphore_obtain in PreH26 at 1.
      rewrite (if_pure_cond_false _ _ _ Hguard), <- PreH6 in PreH26.
      prog_nf in PreH26.
      apply safeExec_assertS_seq in PreH26.
      pose proof (highstepbind_derive
        (task_atomic_cmd (abs_semaphore_obtain_locked id wait_time))
        (fun action => match action with
         | ObtainMissing => ret (-KERROR)
         | ObtainAcquired => ret KOK
         | ObtainTimeout => ret (-KTIMEOUT)
         | ObtainNoMemory => ret (-NOMEMORY)
         | ObtainWait t => abs_ktask_assign ;;
             assertS (semaphore_status_entry sg t) ;;
             task_atomic_cmd (semaphore_read_status t)
         end)
         (fun states => semaphore_obtain_entry sg id wait_time states /\ LastSeen before states)
         (ObtainWait task) (LastSeen st_after)) as Hadvance.
      specialize (Hadvance ltac:(
        intros states [_ Hseen];
        exists (Crtos_RTrans st_after); split;
        [eapply task_atomic_cmd_intro; [apply Hseen; exact PreH24|exact PreH25|exact Hstep]
        |unfold LastSeen; reflexivity]) X PreH26).
      cbn beta iota in Hadvance.
      destruct Hadvance as [states [Hseen Hwp]].
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      apply (proj1 (wp_bind _ _ _ states)) in Hwp.
      exact Hwp.
    + intros st [states [Hseen Hwp]].
      apply (proj1 (semaphore_obtain_status_continuation sg task st X)).
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      exact (proj1 (wp_ret tt
        (fun (_ : unit) => weakestpre
          (assertS (semaphore_status_entry sg task) ;;
           task_atomic_cmd (semaphore_read_status task)) X) states) Hwp).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_14_2 : _SemaphoreObtain_entail_wit_14_2.
Proof.
  LLM_pre_process ltac:(lia || int_auto).
  Exists st_after
    (fun (_ : unit) => weakestpre
      (assertS (semaphore_status_entry sg task) ;;
       task_atomic_cmd (semaphore_read_status task)) X).
  split_pure_spatial.
  - cancel (InsideCritical sg held).
    exact (PreH23 st_after delay_after retval PreH2).
  - split_pures; dump_pre_spatial; try assumption; try reflexivity.
    + assert (Hguard : ~ (semaphore_id_invalid id \/
          (msec < 0 /\ msec <> KWAIT_FOREVER))).
      { unfold semaphore_id_invalid, KWAIT_FOREVER in *. lia. }
      assert (Hstep : (abs_semaphore_obtain_locked id wait_time).(MonadErr.nrm)
          held (ObtainWait task) st_after).
      { apply (semaphore_obtain_wait id wait_time held st_after original task).
        - change ((In original (os_semaphores held) /\
            semaphore_id original = id) /\ held = held).
          auto.
        - exact PreH16.
        - lia.
        - unfold semaphore_obtain_wait_setup.
          split; [exact PreH9|]. split; [exact PreH10|].
          exists desc, suspended.
          split; [exact PreH11|].
          split; [rewrite <- PreH12; exact PreH17|].
          right. split; [exact PreH7|].
          exists sd, delay_after, retval, st_after.
          split; [exact PreH18|]. split; [exact PreH2|].
          left. repeat split; assumption || reflexivity. }
      unfold abs_semaphore_obtain in PreH26 at 1.
      rewrite (if_pure_cond_false _ _ _ Hguard), <- PreH6 in PreH26.
      prog_nf in PreH26.
      apply safeExec_assertS_seq in PreH26.
      pose proof (highstepbind_derive
        (task_atomic_cmd (abs_semaphore_obtain_locked id wait_time))
        (fun action => match action with
         | ObtainMissing => ret (-KERROR)
         | ObtainAcquired => ret KOK
         | ObtainTimeout => ret (-KTIMEOUT)
         | ObtainNoMemory => ret (-NOMEMORY)
         | ObtainWait t => abs_ktask_assign ;;
             assertS (semaphore_status_entry sg t) ;;
             task_atomic_cmd (semaphore_read_status t)
         end)
         (fun states => semaphore_obtain_entry sg id wait_time states /\ LastSeen before states)
         (ObtainWait task) (LastSeen st_after)) as Hadvance.
      specialize (Hadvance ltac:(
        intros states [_ Hseen];
        exists (Crtos_RTrans st_after); split;
        [eapply task_atomic_cmd_intro; [apply Hseen; exact PreH24|exact PreH25|exact Hstep]
        |unfold LastSeen; reflexivity]) X PreH26).
      cbn beta iota in Hadvance.
      destruct Hadvance as [states [Hseen Hwp]].
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      apply (proj1 (wp_bind _ _ _ states)) in Hwp.
      exact Hwp.
    + intros st [states [Hseen Hwp]].
      apply (proj1 (semaphore_obtain_status_continuation sg task st X)).
      exists states. split; [exact Hseen|].
      unfold safe in Hwp |- *.
      exact (proj1 (wp_ret tt
        (fun (_ : unit) => weakestpre
          (assertS (semaphore_status_entry sg task) ;;
           task_atomic_cmd (semaphore_read_status task)) X) states) Hwp).
Qed.

Lemma proof_of__SemaphoreObtain_entail_wit_14_3 : _SemaphoreObtain_entail_wit_14_3.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_14_4 : _SemaphoreObtain_entail_wit_14_4.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_15 : _SemaphoreObtain_entail_wit_15.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_16 : _SemaphoreObtain_entail_wit_16.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_1 : _SemaphoreObtain_entail_wit_17_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_2 : _SemaphoreObtain_entail_wit_17_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_17_split_goal_spatial : _SemaphoreObtain_entail_wit_17_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_entail_wit_17 : _SemaphoreObtain_entail_wit_17.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_2 : _SemaphoreObtain_return_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_4 : _SemaphoreObtain_return_wit_4.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_5 : _SemaphoreObtain_return_wit_5.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_6 : _SemaphoreObtain_return_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_7 : _SemaphoreObtain_return_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_return_wit_8 : _SemaphoreObtain_return_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_2.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3 : _SemaphoreObtain_partial_solve_wit_19_pure_split_goal_3.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_partial_solve_wit_19_pure : _SemaphoreObtain_partial_solve_wit_19_pure.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_1_split_goal_spatial : _SemaphoreObtain_which_implies_wit_1_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_1 : _SemaphoreObtain_which_implies_wit_1.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_2_split_goal_spatial : _SemaphoreObtain_which_implies_wit_2_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_2 : _SemaphoreObtain_which_implies_wit_2.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_3_split_goal_spatial : _SemaphoreObtain_which_implies_wit_3_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_3 : _SemaphoreObtain_which_implies_wit_3.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_4 : _SemaphoreObtain_which_implies_wit_4.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_6_split_goal_spatial : _SemaphoreObtain_which_implies_wit_6_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_6 : _SemaphoreObtain_which_implies_wit_6.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_7_split_goal_spatial : _SemaphoreObtain_which_implies_wit_7_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_7 : _SemaphoreObtain_which_implies_wit_7.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_8_split_goal_spatial : _SemaphoreObtain_which_implies_wit_8_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_8 : _SemaphoreObtain_which_implies_wit_8.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_10_split_goal_1 : _SemaphoreObtain_which_implies_wit_10_split_goal_1.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_10 : _SemaphoreObtain_which_implies_wit_10.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_11 : _SemaphoreObtain_which_implies_wit_11.
Proof. Admitted.

Lemma proof_of__SemaphoreObtain_which_implies_wit_12_split_goal_spatial : _SemaphoreObtain_which_implies_wit_12_split_goal_spatial.
Proof. Abort.

Lemma proof_of__SemaphoreObtain_which_implies_wit_12 : _SemaphoreObtain_which_implies_wit_12.
Proof. Admitted.

