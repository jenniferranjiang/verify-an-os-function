#ifndef CRTOS_MUTEX_RUNTIME_LOGIC_H
#define CRTOS_MUTEX_RUNTIME_LOGIC_H
#include "mutex_delete_logic.h"
/* Only shared types and logical vocabulary; contracts stay with each C function. */
/*@ Import Coq Require Import CRTOS_Verify.lib.mutex.MutexRuntime */
/*@ Extern Coq
  (VarAssignAbs :: *) (DelayState :: *) (TaskDelayAbs :: *)
*/
/*@ Extern Coq Record VarGlobalState {
  os_tasks: TaskState; os_assign: VarAssignAbs; os_delays: DelayState; os_tick: Z;
} */
/*@ Extern Coq Record VarAssignAbs { assignRunningTask: addr; } */
/*@ Extern Coq Record TaskDescriptorAbs {
  tdSchedMember: TaskSchedMemberAbs; tdExstatus: Z; tdDelay: addr;
} */
/*@ Extern Coq Record TaskSchedMemberAbs { tsmStat: TaskStatus; tsmCurPrio: Z; } */
/*@ Extern Coq Record DelayState {
  delay_inactive_map: addr -> option TaskDelayAbs;
  delay_active_nodes: list(DL_Node TaskDelayAbs);
} */
/*@ Extern Coq
  (map : {A} {B} -> (A -> B) -> list A -> list B)
  (sched_link_node : addr -> DL_Node addr)
  (TSK_RUNNING : TaskStatus)
  (abs_get_ktask_descriptor : program (VarGlobalState -> Prop) addr)
  (abs_ktask_assign : program (VarGlobalState -> Prop) unit)
  (linklist_pending_nodes : addr -> VarGlobalState -> list addr -> Prop)
  (linklist_resume_head_effect : addr -> VarGlobalState -> VarGlobalState -> Prop)
  (mutex_pending_nodes : addr -> VarGlobalState -> list(DL_Node addr) -> Prop)
  (linklist_suspend_admissible : addr -> Z -> VarGlobalState -> Prop)
  (linklist_mutex_suspend_step : addr -> addr -> Z -> VarGlobalState -> Z -> VarGlobalState -> Prop)
  (linklist_mutex_suspend_prio : addr -> addr -> VarGlobalState -> VarGlobalState -> Prop)
  (os_global_context : StableGlobalState -> Prop)
  (delay_inv : StableGlobalState -> VarGlobalState -> Assertion)
  (tick_inv : StableGlobalState -> VarGlobalState -> Assertion)
  (ktask_set_delay_step : addr -> TaskDescriptorAbs -> Z -> addr -> VarGlobalState -> Z -> VarGlobalState -> Prop)
  (tick_from_time_ms : Z -> Z)
*/
#endif
