#include "crtos_constants.h"
#include "m_semaphore.h"
#include "semaphore_runtime_logic.h"

/*@ Import Coq Require Import CRTOS_Verify.VC.semaphore.LinklistResume_lib */

/*@ Extern Coq
    (store_ptr : addr -> addr -> Assertion)
    (store_ushort : addr -> Z -> Assertion)
    (wand : Assertion -> Assertion -> Assertion)
    (os_world_wf : StableGlobalState -> VarGlobalState -> Prop)
 */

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
    /*@ NULL_PTR == 0 by local */
    if (list == NONE)
        return -10; /* -EINVALED */

    /*@ list == semaphore_pending_head(sem) &&
        semaphore_pending_nodes(sem, before, map(sched_link_node, waiting))
        which implies linklist_pending_nodes(list, before, waiting)
        $ (semaphore_head_ic) */
    /*@ list == list@pre && waiting != nil && linklist_pending_nodes(list, before, waiting) && os_inv(sg, before)
        which implies exists (target : addr) (rest : list addr) (desc : TaskDescriptorAbs),
        list == list@pre && waiting == cons(target, rest) && addr_aligned(target, ALIGN_SIZE) &&
        os_world_wf(sg, before) &&
        before.os_tasks.task_desc_map(target) == Some(desc) &&
        desc.tdSchedMember.tsmStat == TSK_SUSPEND &&
        store_ptr(&list->node_next, sched_link_of(target)) *
        wand(store_ptr(&list->node_next, sched_link_of(target)), os_inv(sg, before))
        $ (general_ic mutex_head_ic semaphore_head_ic) */
    /*@ Given target rest desc $ (general_ic mutex_head_ic semaphore_head_ic) */
    /*@ list == list@pre && store_ptr(&list->node_next, sched_link_of(target))
        which implies list == list@pre && list->node_next == sched_link_of(target)
        $ (general_ic mutex_head_ic semaphore_head_ic) */
    task = CONTAINER_OF_TASK_SCHED(list->node_next)
        /*@ where task_ptr = target $ (general_ic mutex_head_ic semaphore_head_ic) */;
    /*@ list == list@pre && store_ptr(&list->node_next, sched_link_of(target)) *
        wand(store_ptr(&list->node_next, sched_link_of(target)), os_inv(sg, before))
        which implies list == list@pre && os_inv(sg, before)
        $ (general_ic mutex_head_ic semaphore_head_ic) */
    /*@ task == target && before.os_tasks.task_desc_map(target) == Some(desc) &&
        desc.tdSchedMember.tsmStat == TSK_SUSPEND && os_inv(sg, before)
        which implies exists (task_id : Z), task == target && 0 <= task_id && task_id < 65536 &&
        get_task_with_idnode_success(sg, before, task_id, target) &&
        store_ushort(&task->id.id, task_id) *
        wand(store_ushort(&task->id.id, task_id), os_inv(sg, before))
        $ (general_ic mutex_head_ic semaphore_head_ic) */
    /*@ Given task_id $ (general_ic mutex_head_ic semaphore_head_ic) */
    /*@ task == target && store_ushort(&task->id.id, task_id)
        which implies task == target && task->id.id == task_id
        $ (general_ic mutex_head_ic semaphore_head_ic) */
    int32 resume_task_id = task->id.id;
    /*@ task == target && store_ushort(&task->id.id, task_id) *
        wand(store_ushort(&task->id.id, task_id), os_inv(sg, before))
        which implies task == target && os_inv(sg, before)
        $ (general_ic mutex_head_ic semaphore_head_ic) */
    KTaskWakeup(resume_task_id) /*@ where (registered_suspended_ic) sg = sg, before = before,
        task = target, desc = desc $ (general_ic mutex_head_ic semaphore_head_ic) */;
    return 0;
}
