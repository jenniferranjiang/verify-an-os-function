#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_delete_logic.h"

/*@ Import Coq Require Import CRTOS_Verify.VC.mutex.LinklistResumeAll_lib */
/*@ Extern Coq
  (resume_next_select : VarGlobalState -> addr -> list addr -> addr -> Prop)
  (resume_queue_pending : ResumeAllQueue -> VarGlobalState -> list addr -> Prop)
  (resume_queue_progress : ResumeAllQueue -> VarGlobalState -> VarGlobalState -> list addr -> Prop)
  (resume_queue_unique : ResumeAllQueue -> VarGlobalState -> Prop)
  (os_world_wf : StableGlobalState -> VarGlobalState -> Prop)
  (mutex_delete_set_exstatus : addr -> TaskDescriptorAbs -> VarGlobalState -> VarGlobalState)
  (set_task_desc_exstatus : TaskDescriptorAbs -> Z -> TaskDescriptorAbs)
  (tdExstatus : TaskDescriptorAbs -> Z)
  (mutex_resume_next_restore : StableGlobalState -> VarGlobalState -> addr -> addr -> Assertion)
  (mutex_resume_exstatus_restore : StableGlobalState -> VarGlobalState -> addr -> Z -> Assertion)
  (mutex_resume_id_restore : StableGlobalState -> VarGlobalState -> addr -> Z -> Assertion)
  (store_ptr : addr -> addr -> Assertion)
  (store_int : addr -> Z -> Assertion)
  (store_ushort : addr -> Z -> Assertion)
 */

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
    /*@ NULL_PTR == 0 by local */
    if (list == NONE)
        return -EINVALED;
    lock = CriticalAreaLock();
    /*@ Assert exists (held : VarGlobalState) (saved : Z) (waiting : list addr) (selected : ResumeAllQueue),
        lock == saved && list == list@pre && list != 0 &&
        selected == queue && list == resume_all_queue_head(selected) &&
        Crtos_RTrans(before, held) && current_task_running(held) &&
        resume_queue_pending(selected, held, waiting) &&
        resume_queue_progress(selected, held, held, waiting) &&
        safeExec(LastSeen(before), abs_resume_all_queue(sg, selected), X) &&
        InsideCritical(sg, held) * os_inv(sg, held) *
        has_permission(&node) * has_permission(&task)
        $ (published_waiters_oc) */
    /*@ Assert exists (held : VarGlobalState) (saved : Z) (waiting : list addr) (selected : ResumeAllQueue),
        lock == saved && list == list@pre && list != 0 &&
        selected == ResumeMutex(p) && list == resume_all_queue_head(selected) &&
        Crtos_RTrans(before, held) && current_task_running(held) &&
        resume_queue_pending(selected, held, waiting) &&
        resume_queue_progress(selected, held, held, waiting) &&
        safeExec(LastSeen(before), abs_resume_all_queue(sg, selected), X) &&
        InsideCritical(sg, held) * os_inv(sg, held) *
        has_permission(&node) * has_permission(&task)
        $ (mutex_waiters_oc) */
    /*@ Given held saved waiting selected $ (published_waiters_oc mutex_waiters_oc) */
    /*@ Inv $ (published_waiters_oc mutex_waiters_oc) live: Assert exists (current : VarGlobalState) (remaining : list addr),
        lock == saved && list == list@pre && list != 0 &&
        list == resume_all_queue_head(selected) &&
        Crtos_RTrans(before, held) && current_task_running(held) &&
        resume_queue_pending(selected, current, remaining) &&
        resume_queue_progress(selected, held, current, remaining) &&
        safeExec(LastSeen(before), abs_resume_all_queue(sg, selected), X) &&
        Crtos_GTrans(held, current) &&
        InsideCritical(sg, held) * os_inv(sg, current) *
        has_permission(&node) * has_permission(&task);
        $ (null_oc) dead: Assert 0 == 1
        with all ==> live */
    for (;;) {
        /*@ Given current remaining $ (published_waiters_oc mutex_waiters_oc) */
        /*@ list != 0 && list == resume_all_queue_head(selected) &&
            resume_queue_pending(selected, current, remaining) && os_inv(sg, current)
            which implies exists (next : addr),
            list != 0 && list == resume_all_queue_head(selected) &&
            resume_queue_pending(selected, current, remaining) &&
            os_world_wf(sg, current) && resume_queue_unique(selected, current) &&
            resume_next_select(current, resume_all_queue_head(selected), remaining, next) &&
            store_ptr(&list->node_next, next) *
            mutex_resume_next_restore(sg, current, resume_all_queue_head(selected), next)
            $ (published_waiters_oc mutex_waiters_oc) */
        /*@ Given next $ (published_waiters_oc mutex_waiters_oc) */
        /*@ list == list@pre && store_ptr(&list->node_next, next)
            which implies list == list@pre && list->node_next == next
            $ (published_waiters_oc mutex_waiters_oc) */
        node = list->node_next;
        /*@ list == list@pre && list == resume_all_queue_head(selected) &&
            store_ptr(&list->node_next, next) *
            mutex_resume_next_restore(sg, current, resume_all_queue_head(selected), next)
            which implies list == list@pre && os_inv(sg, current)
            $ (published_waiters_oc mutex_waiters_oc) */
        if (node != list) {
            /*@ node == next && list == resume_all_queue_head(selected) && node != list &&
                resume_next_select(current, resume_all_queue_head(selected), remaining, next)
                which implies exists (target : addr) (rest : list addr) (desc : TaskDescriptorAbs),
                node == next && list == resume_all_queue_head(selected) &&
                remaining == cons(target, rest) && next == sched_link_of(target) &&
                addr_aligned(target, ALIGN_SIZE) &&
                current.os_tasks.task_desc_map(target) == Some(desc) &&
                desc.tdSchedMember.tsmStat == TSK_SUSPEND
                $ (published_waiters_oc mutex_waiters_oc) */
            /*@ Given target rest desc $ (published_waiters_oc mutex_waiters_oc) */
            task = CONTAINER_OF_TASK_SCHED(node) /*@ where p = target $ (published_waiters_oc mutex_waiters_oc) */;
            /*@ current.os_tasks.task_desc_map(target) == Some(desc) && task == target &&
                os_inv(sg, current)
                which implies current.os_tasks.task_desc_map(target) == Some(desc) && task == target &&
                store_int(&task->exstatus, tdExstatus(desc)) *
                mutex_resume_exstatus_restore(sg, mutex_delete_set_exstatus(target, desc, current), target, -KERROR)
                $ (published_waiters_oc mutex_waiters_oc) */
            task->exstatus = -ERROR;
            /*@ task == target && store_int(&task->exstatus, -KERROR) *
                mutex_resume_exstatus_restore(sg, mutex_delete_set_exstatus(target, desc, current), target, -KERROR)
                which implies task == target && os_inv(sg, mutex_delete_set_exstatus(target, desc, current))
                $ (published_waiters_oc mutex_waiters_oc) */
            /*@ task == target &&
                current.os_tasks.task_desc_map(target) == Some(desc) &&
                desc.tdSchedMember.tsmStat == TSK_SUSPEND &&
                os_inv(sg, mutex_delete_set_exstatus(target, desc, current))
                which implies exists (task_id : Z),
                task == target && current.os_tasks.task_desc_map(target) == Some(desc) &&
                0 <= task_id && task_id < 65536 &&
                get_task_with_idnode_success(sg, mutex_delete_set_exstatus(target, desc, current), task_id, target) &&
                mutex_delete_set_exstatus(target, desc, current).os_tasks.task_desc_map(target) ==
                  Some(set_task_desc_exstatus(desc, -KERROR)) &&
                set_task_desc_exstatus(desc, -KERROR).tdSchedMember.tsmStat == TSK_SUSPEND &&
                store_ushort(&task->id.id, task_id) *
                mutex_resume_id_restore(sg, mutex_delete_set_exstatus(target, desc, current), target, task_id)
                $ (published_waiters_oc mutex_waiters_oc) */
            /*@ Given task_id $ (published_waiters_oc mutex_waiters_oc) */
            /*@ task == target && store_ushort(&task->id.id, task_id)
                which implies task == target && task->id.id == task_id
                $ (published_waiters_oc mutex_waiters_oc) */
            int32 resume_task_id = task->id.id;
            /*@ task == target && store_ushort(&task->id.id, task_id) *
                mutex_resume_id_restore(sg, mutex_delete_set_exstatus(target, desc, current), target, task_id)
                which implies task == target && os_inv(sg, mutex_delete_set_exstatus(target, desc, current))
                $ (published_waiters_oc mutex_waiters_oc) */
            KTaskWakeup(resume_task_id) /*@ where (registered_suspended_ic) sg = sg,
                before = mutex_delete_set_exstatus(target, desc, current),
                task = target, desc = set_task_desc_exstatus(desc, -KERROR)
                $ (published_waiters_oc mutex_waiters_oc) */;
        } else {
            break;
        }
    }
    /*@ Assert exists (after : VarGlobalState),
        lock == saved && list == list@pre && Crtos_GTrans(held, after) &&
        safeExec(LastSeen(after), return(KOK), X) &&
        InsideCritical(sg, held) * os_inv(sg, after) *
        has_permission(&node) * has_permission(&task)
        $ (published_waiters_oc mutex_waiters_oc) */
    /*@ Given after $ (published_waiters_oc mutex_waiters_oc) */
    CriticalAreaUnLock(lock) /*@ where (ordinary) sg = sg, before = held, after = after
        $ (published_waiters_oc mutex_waiters_oc) */;
    return EOK;
}
