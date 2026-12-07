#ifndef CRTOS_CHECK_TASK_DELAY_LOGIC_H
#define CRTOS_CHECK_TASK_DELAY_LOGIC_H
#include "m_semaphore.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.delay.CheckTaskDelay */
/*@ Import Coq Import DLL */
/*@ Extern Coq addr := Z */
/*@ Extern Coq (StableGlobalState :: *) (VarGlobalState :: *) (TaskState :: *)
 (TaskDescriptorAbs :: *) (option :: * => *) (DL_Node :: * => *) */
/*@ Extern Coq Record TaskDescriptorAbs { tdDelay: addr; } */
/*@ Extern Coq Record TaskState { task_desc_map: addr -> option TaskDescriptorAbs; } */
/*@ Extern Coq Record VarGlobalState { os_tasks: TaskState; os_tick: Z; } */
/*@ Extern Coq
 (Some : {A} -> A -> option A) (None : {A} -> option A)
 (nil : {A} -> list A)
 (os_heap : StableGlobalState -> VarGlobalState -> Assertion)
 (os_inv : StableGlobalState -> VarGlobalState -> Assertion)
 (os_global_context : StableGlobalState -> Prop)
 (delay_inv : StableGlobalState -> VarGlobalState -> Assertion)
 (tick_inv : StableGlobalState -> VarGlobalState -> Assertion)
 (task_timeout_wf_adapted : StableGlobalState -> VarGlobalState -> Prop)
 (clock_timeout_step : addr -> VarGlobalState -> VarGlobalState -> Prop)
 (delay_scan_wf_adapted : StableGlobalState -> VarGlobalState -> Prop)
 (wakeup_timeout_delays : VarGlobalState -> VarGlobalState -> Prop)
 (ktask_unset_delay_step : addr -> VarGlobalState -> VarGlobalState -> Prop)
 (store_dll : {A} -> (addr -> A -> Assertion) -> addr -> list(DL_Node A) -> Assertion)
*/

/* Reused boundary: crtosverify/annotated_C/src/headers/clock_timeout.h,
 * ktask_timeout_ic; local representation adaptation in lib/task/KTaskTimeout.v.
 * No local implementation proof is claimed. See the Stage 1 design report. */
void KTaskTimeout(void *parameter)
/*@ ktask_timeout_ic
 With (sg : StableGlobalState) (st : VarGlobalState)
 Require st.os_tasks.task_desc_map(parameter) != None &&
   task_timeout_wf_adapted(sg, st) && os_heap(sg, st)
 Ensure exists timed, clock_timeout_step(parameter, st, timed) &&
   task_timeout_wf_adapted(sg, timed) && os_heap(sg, timed)
*/;

/* Reused boundary: crtosverify/annotated_C/src/headers/ktask_unset_delay.h,
 * all_case_delay, exact local ktask_unset_delay_step and Delay predicate.
 * st_before can be reindexed at the old tick: delay_inv owns no heartbeat. */
x_err_t KTaskUnSetDelay(struct TaskDescriptor *task)
/*@ all_case_delay
 With (sg : StableGlobalState) (st_before : VarGlobalState) (desc : TaskDescriptorAbs)
 Require os_global_context(sg) &&
   st_before.os_tasks.task_desc_map(task) == Some(desc) &&
   store(&(task->task_dync_sched_member.delay), void *, desc.tdDelay) * delay_inv(sg, st_before)
 Ensure __return == 0 && exists st_after,
   ktask_unset_delay_step(desc.tdDelay, st_before, st_after) &&
   store(&(task->task_dync_sched_member.delay), void *, desc.tdDelay) * delay_inv(sg, st_after)
*/;

/* Reused boundary: IsDoubleLinkListEmpty.c, unchanged generic DLL contract. */
int IsDoubleLinkListEmpty(const DoubleLinklistType *head)
/*@ With {A} (storeA : addr -> A -> Assertion) (nodes : list(DL_Node A))
 Require store_dll(storeA, head, nodes)
 Ensure ((__return == 1 && nodes == nil) || (__return == 0 && nodes != nil)) &&
   store_dll(storeA, head, nodes)
*/;

/* TB-API CONTAINER_OF: no dereference permission is manufactured. */
struct Delay *CONTAINER_OF_DELAY_LINK(DoubleLinklistType *link)
/*@ With delay Require link == field_addr(delay, struct Delay, link) && emp
 Ensure __return == delay && link == &(__return->link) && emp
*/;

x_ticks_t CurrentTicksGain(void)
/*@ current_ticks_ic
 With (sg : StableGlobalState) (st : VarGlobalState)
 Require os_global_context(sg) && tick_inv(sg, st)
 Ensure __return == st.os_tick && tick_inv(sg, st)
*/;
#endif
