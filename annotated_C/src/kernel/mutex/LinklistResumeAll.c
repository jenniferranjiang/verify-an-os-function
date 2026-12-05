#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_delete_logic.h"

/* TrustBase ordinary global critical contracts; no delete-specific variant. */
x_base CriticalAreaLock(void)
/*@ ordinary
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require OutsideCritical(sg, before)
    Ensure exists current,
      Crtos_RTrans(before, current) && current_task_running(current) &&
      InsideCritical(sg, current) * os_inv(sg, current)
 */;
void CriticalAreaUnLock(x_base lock)
/*@ ordinary
    With (sg : StableGlobalState) (before after : VarGlobalState)
    Require Crtos_GTrans(before, after) &&
      InsideCritical(sg, before) * os_inv(sg, after)
    Ensure OutsideCritical(sg, after)
 */;

/* TrustBase CONTAINER_OF model; TaskDescriptor.sched_link offset 16. */
struct TaskDescriptor *CONTAINER_OF_TASK_SCHED(DoubleLinklistType *sched_link_ptr)
/*@ With (p : addr)
    Require addr_aligned(p, ALIGN_SIZE) && sched_link_ptr == sched_link_of(p) && emp
    Ensure __return == p && addr_aligned(__return, ALIGN_SIZE) &&
      sched_link_ptr == &(__return->task_dync_sched_member.sched_link)
 */;
/* Reused-spec source: kernel/semaphore/LinklistResumeAll.c,
 * registered_suspended_ic; no new trusted wakeup boundary. */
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
;

/* Published IPC queues: mutex_waiters_oc instantiates published_waiters_oc
 * with queue = ResumeMutex(p). Both contracts share this existing OC body.
 * The public operation denotes the whole batch, not its loop trace. */
x_err_t LinklistResumeAll(DoubleLinklistType *list)
/*@ published_waiters_oc
    With (sg : StableGlobalState) (before : VarGlobalState) (queue : ResumeAllQueue) X
    Require list != NULL_PTR && list == resume_all_queue_head(queue) &&
      safeExec(LastSeen(before), abs_resume_all_queue(sg, queue), X) &&
      OutsideCritical(sg, before)
    Ensure __return == KOK && exists after,
      safeExec(LastSeen(after), return(__return), X) &&
      OutsideCritical(sg, after)
 */
/*@ null_oc
    Require list == NULL_PTR && emp
    Ensure __return == -INVALID && emp
 */
/*@ mutex_waiters_oc <= published_waiters_oc
    With (sg : StableGlobalState) (before : VarGlobalState) (p : addr) X
    Require list != NULL_PTR && list == mutex_pending_head(p) &&
      safeExec(LastSeen(before), abs_linklist_resume_all(sg, p), X) &&
      OutsideCritical(sg, before)
    Ensure __return == KOK && exists after,
      safeExec(LastSeen(after), return(__return), X) &&
      OutsideCritical(sg, after)
 */
{
    x_ubase lock = 0;
    struct TaskDescriptor *task = NONE;
    DoubleLinklistType *node = NONE;
    /* NULL_PARAM_CHECK: diagnostic/test counter omitted by source-processing rule. */
    if (list == NONE)
        return -EINVALED;
    lock = CriticalAreaLock();
    for (;;) {
        node = list->node_next;
        if (node != list) {
            task = CONTAINER_OF_TASK_SCHED(node);
            task->exstatus = -ERROR;
            KTaskWakeup(task->id.id) /*@ where (registered_suspended_ic) sg = sg */;
        } else {
            break;
        }
    }
    CriticalAreaUnLock(lock);
    return EOK;
}
