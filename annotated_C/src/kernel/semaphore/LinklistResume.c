#include "crtos_constants.h"
#include "m_semaphore.h"
#include "semaphore_runtime_logic.h"

/* Source: crtoslatest 531ac18e2, kernel/thread/linklist.c:134-153.
 * IC adaptation removes nested lock/unlock; diagnostic NULL_PARAM_CHECK and
 * SYS_KDEBUG_LOG are omitted under the source-processing rules.
 * There is no empty-list guard and the KTaskWakeup result is ignored. */
struct TaskDescriptor *CONTAINER_OF_TASK_SCHED(DoubleLinklistType *sched_link_ptr)
/*@ With task_ptr
    Require addr_aligned(task_ptr, ALIGN_SIZE) &&
            sched_link_ptr == sched_link_of(task_ptr) && emp
    Ensure __return == task_ptr && addr_aligned(__return, ALIGN_SIZE) &&
           sched_link_ptr == &(__return->task_dync_sched_member.sched_link)
 */;

/* Reused-spec: semaphore/LinklistResumeAll.c, wakeup_by_id_ic and
 * semaphore_pending_head_ic. These are dependency contracts, not new proofs.
 * Their shared ktask_wakeup_step now includes clearing pending metadata. */
x_err_t KTaskWakeup(int32 id)
/*@ wakeup_by_id_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require id < 65536 && os_inv(sg, before)
    Ensure exists (task : Z) (desc : TaskDescriptorAbs) (after : VarGlobalState),
      task != 0 && get_task_with_idnode_success(sg, before, id, task) &&
      before.os_tasks.task_desc_map(task) == Some(desc) &&
      ((desc.tdSchedMember.tsmStat != TSK_SUSPEND && __return == -KERROR && after == before)
       ||
       (desc.tdSchedMember.tsmStat == TSK_SUSPEND && __return == KOK &&
        ktask_wakeup_step(task, desc, before, after))) && os_inv(sg, after)
 */
/*@ registered_suspended_ic <= wakeup_by_id_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
      (task : Z) (desc : TaskDescriptorAbs)
    Require id < 65536 && get_task_with_idnode_success(sg, before, id, task) &&
      before.os_tasks.task_desc_map(task) == Some(desc) &&
      desc.tdSchedMember.tsmStat == TSK_SUSPEND && os_inv(sg, before)
    Ensure __return == KOK && exists after,
      ktask_wakeup_step(task, desc, before, after) && os_inv(sg, after)
 */

/*@ semaphore_pending_head_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
      (sem task : Z) (rest : list(DL_Node Z))
    Require id < 65536 && get_task_with_idnode_success(sg, before, id, task) &&
      semaphore_pending_nodes(sem, before, cons(sched_link_node(task), rest)) &&
      os_inv(sg, before)
    Ensure exists (desc : TaskDescriptorAbs) (after : VarGlobalState),
      __return == KOK && task != 0 &&
      before.os_tasks.task_desc_map(task) == Some(desc) &&
      desc.tdSchedMember.tsmStat == TSK_SUSPEND &&
      wakeup_semaphore_head(sem, task, desc, before, after) &&
      semaphore_pending_nodes(sem, after, rest) && os_inv(sg, after)
 */
;

x_err_t LinklistResume(DoubleLinklistType *list)
/*@ general_ic
    With (sg : StableGlobalState) (before : VarGlobalState) (waiting : list Z)
    Require list != NULL_PTR && waiting != nil &&
      linklist_pending_nodes(list, before, waiting) && os_inv(sg, before)
    Ensure __return == KOK && exists after,
      linklist_resume_head_effect(list, before, after) && os_inv(sg, after)
 */
/*@ null_ic
    Require list == NULL_PTR && emp
    Ensure __return == -INVALID && emp
 */
/*@ mutex_head_ic <= general_ic
    With (sg : StableGlobalState) (before : VarGlobalState) (waiting : list Z) (mutex : addr)
    Require list != NULL_PTR && list == mutex_pending_head(mutex) &&
      waiting != nil && linklist_pending_nodes(list, before, waiting) && os_inv(sg, before)
    Ensure __return == KOK && exists after,
      linklist_resume_head_effect(list, before, after) && os_inv(sg, after)
 */
/*@ semaphore_head_ic <= general_ic
    With (sg : StableGlobalState) (before : VarGlobalState) (sem : Z) (waiting : list Z)
    Require list != NULL_PTR && list == semaphore_pending_head(sem) && waiting != nil &&
      semaphore_pending_nodes(sem, before, map(sched_link_node, waiting)) && os_inv(sg, before)
    Ensure __return == KOK && exists after, semaphore_resume_head_effect(sem, before, after) && os_inv(sg, after)
 */
{
    struct TaskDescriptor *task = NONE;
    if (list == NONE)
        return -10; /* -EINVALED */
    task = CONTAINER_OF_TASK_SCHED(list->node_next);
    KTaskWakeup(task->id.id) /*@ where (registered_suspended_ic) sg = sg */;
    return 0;
}
