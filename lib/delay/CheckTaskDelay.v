From Coq Require Import ZArith List Strings.String Sorting.Sorted Lia.
From SimpleC.SL Require Import Mem.
From SimpleC.SL Require Import CNotation.
Require Export CRTOS_Verify.lib.task.KTaskTimeout.
Import ListNotations DLL.
Local Open Scope Z_scope.
Local Open Scope string_scope.
Local Open Scope list_scope.

(** 只重索引 heartbeat 抽象值，其他分量和物理资源不变。 *)
Definition set_os_tick (now : Z) (st : VarGlobalState) : VarGlobalState :=
  {| os_tick := now; os_dataqueues := st.(os_dataqueues); os_events := st.(os_events); os_mutexes := st.(os_mutexes); os_semaphores := st.(os_semaphores); os_tasks := st.(os_tasks); os_delays := st.(os_delays); os_assign := st.(os_assign); zombie_queue := st.(zombie_queue); os_recycle := st.(os_recycle); os_idle := st.(os_idle); os_isr := st.(os_isr); os_exstatus := st.(os_exstatus) |}.

(** 入口是稳定状态或刚增加一个 tick 的状态；仅放宽 Delay 时间窗口。
    origin 是纯见证，不是额外时钟；旧窗口可包含等于旧 now 的零延时节点。 *)
Definition delay_scan_wf_adapted (sg : StableGlobalState) (st : VarGlobalState) : Prop :=
  exists origin, tick_sub st.(os_tick) origin <= 1 /\
    objects_world_wf sg (set_os_tick origin st).

(** 返回时保留入口链的最大未到期后缀；相等 deadline 也视为到期。 *)
Record pending_nodes_split (now : Z)
    (nodes expired pending : list (DL_Node TaskDelayAbs)) : Prop := {
  scan_queue_split : nodes = expired ++ pending;
  scan_expired_due : Forall (fun n => tick_due now (getData n).(tdTicks)) expired;
  scan_stop_at_pending : match pending with
    | [] => True
    | head :: _ => ~ tick_due now (getData head).(tdTicks)
    end
}.


(** 按入口到期前缀的原序组合摘 Delay 和 Timeout，精确保留 RRR 顺序。
    不预先要求中间态 os_inv；每个步骤的资源恢复仍由实现证明承担。 *)
Fixpoint timeout_prefix_effect (expired : list (DL_Node TaskDelayAbs))
    (before after : VarGlobalState) : Prop :=
  match expired with
  | [] => after = before
  | node :: rest => exists delay unlinked timed,
      getPtr node = &(delay # "Delay" ->ₛ "link") /\
      unset_linked_delay_step delay (getData node) before unlinked /\
      clock_timeout_step (getData node).(tdTaskPtr) unlinked timed /\
      timeout_prefix_effect rest timed after
  end.

Definition wakeup_timeout_delays (before after : VarGlobalState) : Prop :=
  exists expired,
    pending_nodes_split before.(os_tick) before.(os_delays).(delay_active_nodes)
      expired after.(os_delays).(delay_active_nodes) /\
    timeout_prefix_effect expired before after.

Lemma pending_nodes_split_exists now nodes :
  exists expired pending, pending_nodes_split now nodes expired pending.
Proof.
  induction nodes as [|node tail [expired [pending [Hsplit Hdue Hstop]]]].
  - exists [], []. now constructor.
  - destruct (Z_lt_dec (tick_sub now (getData node).(tdTicks)) KTICK_HALF_RANGE).
    + exists (node :: expired), pending. constructor; simpl; auto using Forall_cons.
      now rewrite Hsplit.
    + exists [], (node :: tail). constructor; simpl; auto.
Qed.

Lemma pending_nodes_split_unique now nodes expired pending expired' pending' :
  pending_nodes_split now nodes expired pending ->
  pending_nodes_split now nodes expired' pending' ->
  expired = expired' /\ pending = pending'.
Proof.
  intros [-> Hdue Hstop] [Heq Hdue' Hstop']. revert expired' Heq Hdue'.
  induction Hdue as [|x xs Hx Hxs IH]; intros [|y ys] Heq Hdue'; simpl in Heq.
  - now subst pending.
  - subst pending. inversion Hdue'. contradiction.
  - subst pending'. contradiction.
  - injection Heq as <- Htail. inversion Hdue'; subst.
    destruct (IH _ Htail ltac:(assumption)) as [-> ->]. auto.
Qed.

(** 当前心跳和入队截止时间位于同一模时间窗时，扫描留下的整个后缀
    都在当前心跳的前向窗口内。这里也涵盖 uint32 回绕。 *)
Lemma pending_nodes_split_window origin now nodes expired pending :
  tick_sub now origin < KTICK_HALF_RANGE ->
  StronglySorted tick_not_after (map (fun n => (getData n).(tdTicks)) nodes) ->
  delay_list_window origin nodes ->
  pending_nodes_split now nodes expired pending ->
  Forall (fun n => ~ tick_due now (getData n).(tdTicks)) pending /\
  delay_list_window now pending.
Proof.
  intros Hinside Hsorted Hwindow [-> _ Hlater].
  unfold delay_list_window in *.
  set (deadline := fun n : DL_Node TaskDelayAbs => (getData n).(tdTicks)) in *.
  induction expired as [|x xs IH]; simpl in Hsorted, Hwindow.
  2: { inversion Hsorted; inversion Hwindow; subst. auto. }
  destruct pending as [|node tail]; [split; constructor|].
  cbn in Hlater. inversion Hsorted as [|? ? Hsorttail Hhead]; subst.
  inversion Hwindow as [|? ? Hnode Hwtail]; subst.
  pose proof (tick_sub_range now origin) as Hnow.
  change (~ tick_not_after (deadline node) now) in Hlater.
  rewrite (tick_not_after_window origin _ _ Hnode Hinside) in Hlater.
  assert (Hall : forall n, In n (node :: tail) ->
    tick_sub now origin < tick_sub (deadline n) origin /\
    tick_sub (deadline n) origin < KTICK_HALF_RANGE).
  { intros n [<- | Hin]; [lia|].
    apply (in_map deadline) in Hin.
    apply (proj1 (Forall_forall _ _) Hhead) in Hin as Horder.
    apply (proj1 (Forall_forall _ _) Hwtail) in Hin as Hn.
    rewrite (tick_not_after_window origin _ _ Hnode Hn) in Horder. lia. }
  split.
  + apply Forall_forall. intros n Hin. destruct (Hall n Hin) as [Hlt Hn].
    change (~ tick_not_after (deadline n) now).
    rewrite (tick_not_after_window origin _ _ Hn Hinside). lia.
  + apply Forall_forall. intros t Hin.
    change (In t (map deadline (node :: tail))) in Hin.
    apply in_map_iff in Hin as [n [<- Hin]].
    destruct (Hall n Hin) as [Hlt Hn].
    rewrite (tick_sub_window origin _ _ Hinside Hn).
    destruct (Z_le_dec _ _); lia.
Qed.

(** 稳定入口是扫描 general spec 的特化；重索引不复制 heartbeat 所有权。 *)
Lemma set_os_tick_same st : set_os_tick st.(os_tick) st = st.
Proof. destruct st; reflexivity. Qed.

Lemma delay_scan_wf_stable sg st :
  objects_world_wf sg st -> delay_scan_wf_adapted sg st.
Proof.
  intro Hwf. exists st.(os_tick). rewrite set_os_tick_same.
  split; [|exact Hwf]. unfold tick_sub. rewrite Z.sub_diag.
  change (0 <= 1). lia.
Qed.
