#include "crtos_constants.h"
#include "m_semaphore.h"
#include "semaphore_runtime_logic.h"
/*@ Import Coq Import SimpleC.CoreLang.CTypes.SimpleCtypeNotations */
/* Existing logical vocabulary for local ownership views. */
/*@ Extern Coq
 (os_tasks : VarGlobalState -> TaskState)
 (task_desc_map : TaskState -> Z -> option TaskDescriptorAbs)
 (sched_owned_tasks : TaskState -> list Z)
 (ktask_not_os_service : Z -> VarGlobalState -> Prop)
 (sepcon : Assertion -> Assertion -> Assertion)
 (wand : Assertion -> Assertion -> Assertion)
 (store_ushort : Z -> Z -> Assertion)
 (store_ptr : Z -> Z -> Assertion)
 (store_uchar : Z -> Z -> Assertion)
 (cons : {A} -> A -> list A -> list A) (nil : {A} -> list A)
 (app : {A} -> list A -> list A -> list A)
 (linklist_priority_insert : (Z -> option TaskDescriptorAbs) -> Z -> list(DL_Node Z) -> list(DL_Node Z) -> Prop)
 (linklist_semaphore_enqueue : Z -> Z -> Z -> VarGlobalState -> VarGlobalState -> Prop)
 (mutex_pending_nodes : Z -> VarGlobalState -> list(DL_Node Z) -> Prop)
 (linklist_mutex_enqueue : Z -> Z -> Z -> VarGlobalState -> VarGlobalState -> Prop)
 (linklist_mutex_suspend_step : Z -> Z -> Z -> VarGlobalState -> Z -> VarGlobalState -> Prop)
 (linklist_mutex_suspend_prio : Z -> Z -> VarGlobalState -> VarGlobalState -> Prop)
*/
/*@ Extern Coq Record VarGlobalState {
  os_tasks: TaskState;
} */
/*@ Extern Coq Record TaskState {
  task_desc_map: Z -> option TaskDescriptorAbs;
  sched_owned_tasks: list Z;
} */
/* Current crtoslatest linklist.c; IC removes nested lock only. Invalid flag returns before suspension. */
struct TaskDescriptor *CONTAINER_OF_TASK_SCHED(DoubleLinklistType *sched_link_ptr)
/*@ With task_ptr
    Require addr_aligned(task_ptr, ALIGN_SIZE) &&
            sched_link_ptr == sched_link_of(task_ptr) &&
            emp
    Ensure __return == task_ptr &&
           addr_aligned(__return, ALIGN_SIZE) &&
           sched_link_ptr ==
             &(__return->task_dync_sched_member.sched_link)
 */;
/* Reused: VRTOS kernel/pendlist/linklist_suspend.c suspend_by_id_ic.
 * State representation adapted in lib/task/KTaskSuspend.v; proof not imported. */
x_err_t SuspendKTask(int32 id)
/*@ suspend_by_id_ic
 With (sg : StableGlobalState) (before : VarGlobalState)
 Require id < 65536 && os_inv(sg, before)
 Ensure exists (found : Z) (after : VarGlobalState),
   found != 0 && get_task_with_idnode_success(sg, before, id, found) &&
   ktask_suspend_step(found, before, __return, after) && os_inv(sg, after)
*/;

/* Reused canonical kernel/list/DoubleLinkListInsertNodeBefore.c dispatch_case. */
void DoubleLinkListInsertNodeBefore(DoubleLinklistType *linklist, DoubleLinklistType *linklist_node)
/*@ dispatch_case
    With {A} (storeA: Z -> A -> Assertion)
             (head: Z) (nodes: list(DL_Node A)) (inserted_data: A)
    Require dll_insert_anchor(head, nodes, linklist) &&
            linklist_node != 0 &&
            store_dll(storeA, head, nodes) *
            storeA(linklist_node, inserted_data) *
            occupy_dll_node(linklist_node)
    Ensure store_dll(
             storeA, head,
             dll_insert_before_dispatch(
               head, nodes, linklist,
               Build_DL_Node(inserted_data, linklist_node)))
*/;

/* Reused canonical kernel/list/DoubleLinkListInsertNodeAfter.c dispatch_case. */
void DoubleLinkListInsertNodeAfter(DoubleLinklistType *linklist, DoubleLinklistType *linklist_node)
/*@ dispatch_case
    With {A} (storeA: addr -> A -> Assertion)
             (nodes: list(DL_Node A)) (a: A) (head: addr)
    Require dll_insert_anchor(head, nodes, linklist) &&
            linklist_node != 0 &&
            store_dll(storeA, head, nodes) *
            storeA(linklist_node, a) *
            occupy_dll_node(linklist_node)
    Ensure store_dll(
             storeA, head,
             dll_insert_after_dispatch(
               head, nodes, linklist,
               Build_DL_Node(a, linklist_node)))
*/;

/* Derived interface follows QCP native declaration form (bst_insert.c). */
x_err_t LinklistSuspend(DoubleLinklistType *list, struct TaskDescriptor *task, uint8 flag)
/*@ semaphore_prio_ic <= semaphore_ic
 With (sg : StableGlobalState) (before : VarGlobalState) (sem : Z) (waiting : list Z)
 Require list == semaphore_pending_head(sem) && flag == 1 &&
   semaphore_pending_nodes(sem, before, map(sched_link_node, waiting)) &&
   task == before.os_assign.assignRunningTask && current_task_running(before) &&
   linklist_suspend_admissible(task, flag, before) && os_inv(sg, before)
 Ensure __return == KOK && exists after,
   linklist_suspend_prio(sem, task, before, after) && os_inv(sg, after)
*/;

x_err_t LinklistSuspend(DoubleLinklistType *list, struct TaskDescriptor *task, uint8 flag)
/*@ mutex_prio_ic <= mutex_ic
 With (sg : StableGlobalState) (before : VarGlobalState) (mutex : Z) (waiting : list Z)
 Require list == mutex_pending_head(mutex) && flag == 1 &&
   mutex_pending_nodes(mutex, before, map(sched_link_node, waiting)) &&
   task == before.os_assign.assignRunningTask && current_task_running(before) &&
   linklist_suspend_admissible(task, flag, before) && os_inv(sg, before)
 Ensure __return == KOK && exists after,
   linklist_mutex_suspend_prio(mutex, task, before, after) && os_inv(sg, after)
*/;

x_err_t LinklistSuspend(DoubleLinklistType *list, struct TaskDescriptor *task, uint8 flag)
/*@ semaphore_ic
 With (sg : StableGlobalState) (before : VarGlobalState) (sem : Z) (waiting : list Z)
 Require list == semaphore_pending_head(sem) &&
   semaphore_pending_nodes(sem, before, map(sched_link_node, waiting)) &&
   linklist_suspend_admissible(task, flag, before) && os_inv(sg, before)
 Ensure exists after, linklist_suspend_step(sem, task, flag, before, __return, after) &&
   os_inv(sg, after)
*/
/*@ mutex_ic
 With (sg : StableGlobalState) (before : VarGlobalState) (mutex : Z) (waiting : list Z)
 Require list == mutex_pending_head(mutex) &&
   mutex_pending_nodes(mutex, before, map(sched_link_node, waiting)) &&
   linklist_suspend_admissible(task, flag, before) && os_inv(sg, before)
 Ensure exists after,
   linklist_mutex_suspend_step(mutex, task, flag, before, __return, after) &&
   os_inv(sg, after)
*/
/*@ null_ic
 Require (list == NULL_PTR || task == NULL_PTR) && emp
 Ensure __return == -INVALID && emp
*/

/* Updated to 531ac18: LinklistInsertLocked is inlined without changing its
 * branches; nested critical calls and diagnostic-only macros are omitted.
 * Prior body proof annotations require regeneration after metadata writes. */
{
 int32 ret = EOK;
 DoubleLinklistType *node = NONE;
 DoubleLinklistType *tail = NONE;
 struct TaskDescriptor *tmp_task = NONE;
 if (list == NONE || task == NONE) return -10;
 if (flag != 0 && flag != 1) return -10;
 ret = SuspendKTask(task->id.id);
 if (ret != EOK) return ret;
 if (flag == 0) {
  DoubleLinkListInsertNodeBefore(list, &(task->task_dync_sched_member.sched_link));
 } else {
  for (node = list->node_next; node != list; node = node->node_next) {
   tmp_task = CONTAINER_OF_TASK_SCHED(node);
   if (task->task_dync_sched_member.cur_prio > tmp_task->task_dync_sched_member.cur_prio)
    break;
  }
  if (node != list) {
   DoubleLinkListInsertNodeBefore(&(tmp_task->task_dync_sched_member.sched_link),
                                &(task->task_dync_sched_member.sched_link));
  } else {
   tail = list->node_prev;
   DoubleLinkListInsertNodeAfter(tail, &(task->task_dync_sched_member.sched_link));
  }
 }
 task->task_dync_sched_member.pend_list = list;
 task->task_dync_sched_member.pend_flag = flag;
 return ret;
}
