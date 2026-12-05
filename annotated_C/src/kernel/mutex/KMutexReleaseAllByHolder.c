#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_release_logic.h"

/* Trusted CONTAINER_OF layout model, Mutex.link offset 28 (ILP32). */
struct Mutex *CONTAINER_OF_MUTEX_LINK(DoubleLinklistType *link)
/*@ With (p : addr)
    Require link == field_addr(p, struct Mutex, link) && addr_aligned(p, ALIGN_SIZE) && emp
    Ensure __return == p && link == &(__return->link) &&
      addr_aligned(__return, ALIGN_SIZE)
 */;
/* Trusted CONTAINER_OF model, same contract as mutex/LinklistResumeAll.c. */
struct TaskDescriptor *CONTAINER_OF_TASK_SCHED(DoubleLinklistType *sched_link_ptr)
/*@ With (p : addr)
    Require addr_aligned(p, ALIGN_SIZE) && sched_link_ptr == sched_link_of(p) && emp
    Ensure __return == p && addr_aligned(__return, ALIGN_SIZE) &&
      sched_link_ptr == &(__return->task_dync_sched_member.sched_link)
 */;

/* Reused-spec: kernel/list/IsDoubleLinkListEmpty.c, dll. */
int IsDoubleLinkListEmpty(const DoubleLinklistType *linklist)
/*@ dll
    With {A} (storeA : Z -> A -> Assertion) (nodes : list(DL_Node A))
    Require store_dll(storeA, linklist, nodes)
    Ensure ((__return == 1 && nodes == nil) ||
            (__return == 0 && nodes != nil)) &&
      store_dll(storeA, linklist, nodes)
 */;
/* Canonical: kernel/semaphore/LinklistResume.c, general_ic.
 * The nested Lock/Unlock of the original helper are removed for this IC call. */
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
 */;

/* Source: crtoslatest 531ac18e2, kernel/thread/mutex.c.
 * Caller holds critical area throughout; its InsideCritical token is framed.
 * Diagnostics/test counter and KPrintf are omitted under source-processing.
 * FOR_EACH expands to the same node_next traversal; no object is deleted. */
void KMutexReleaseAllByHolder(struct TaskDescriptor *task)
/*@ nonnull_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require task != NULL_PTR && os_inv(sg, before)
    Ensure exists after,
      mutex_release_all_by_holder_effect(task, before, after) && os_inv(sg, after)
 */
/*@ null
    Require task == NULL_PTR && emp
    Ensure emp
 */
{
    struct SysDoubleLinklistNode *node = NONE;
    struct Mutex *mutex = NONE;
    struct TaskDescriptor *waiter = NONE;
    if (task == NONE)
        return;
    for (node = k_mutex_list.node_next; node != &k_mutex_list; node = node->node_next) {
        mutex = CONTAINER_OF_MUTEX_LINK(node);
        if (mutex->holder != task)
            continue;
        mutex->recursive_cnt = 0;
        if (!IsDoubleLinkListEmpty(&mutex->pend_list) /*@ where (dll) {A = Z} */) {
            waiter = CONTAINER_OF_TASK_SCHED(mutex->pend_list.node_next);
            mutex->holder = waiter;
            mutex->origin_prio = waiter->task_dync_sched_member.cur_prio;
            mutex->recursive_cnt++;
            LinklistResume(&mutex->pend_list) /*@ where (mutex_head_ic) sg = sg, mutex = mutex */;
        } else {
            mutex->val++;
            mutex->holder = NONE;
            mutex->origin_prio = 0xff;
        }
    }
}
