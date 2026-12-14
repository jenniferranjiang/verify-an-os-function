#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_abandon_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.VC.mutex.MutexAbandon220_lib */
/*@ Extern Coq
 (mutex_abandon_get_post : StableGlobalState -> addr -> (Z -> (VarGlobalState -> Prop) -> Prop) -> addr -> (VarGlobalState -> Prop) -> Prop)
 (mutex_abandon_schedule_post : (Z -> (VarGlobalState -> Prop) -> Prop) -> unit -> (VarGlobalState -> Prop) -> Prop)
 (mutex_abandon_after_get : StableGlobalState -> addr -> addr -> program (VarGlobalState -> Prop) Z)
 (mutex_abandon_write : addr -> Z -> Z -> addr -> Z -> VarGlobalState -> VarGlobalState)
 (mutex_task_status : addr -> Z -> VarGlobalState -> VarGlobalState)
 (wand : Assertion -> Assertion -> Assertion)
 (sepcon : Assertion -> Assertion -> Assertion)
 (store_int : addr -> Z -> Assertion)
 (store_uchar : addr -> Z -> Assertion)
 (store_ushort : addr -> Z -> Assertion)
 (store_ptr : addr -> addr -> Assertion)
 (pure_suspend_sched_link : (addr -> option TaskDescriptorAbs) -> addr -> addr -> Assertion)
 (mutex_wait_node : addr -> DL_Node addr)
 (unsigned_last_nbits : Z -> Z -> Z)
 */
/*@ Extern Coq Record MutexAbs {
 mutex_addr: addr; mutex_value: Z; mutex_recursive_count: Z;
 mutex_holder: addr; mutex_original_priority: Z; mutex_pending_addrs: list addr;
} */

/* Source: crtoslatest 531ac18e2, kernel/thread/mutex.c:196-251. */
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

/* Reused-spec: canonical task/GetKTaskDescriptor.c, outside_critical. */
struct TaskDescriptor *GetKTaskDescriptor(void)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_get_ktask_descriptor, X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(__return), X) && OutsideCritical(sg, after)
 */;
/* TrustBase CONTAINER_OF model; same contract as mutex/LinklistResumeAll.c. */
struct TaskDescriptor *CONTAINER_OF_TASK_SCHED(DoubleLinklistType *sched_link_ptr)
/*@ With (p : addr)
    Require addr_aligned(p, ALIGN_SIZE) && sched_link_ptr == sched_link_of(p) && emp
    Ensure __return == p && addr_aligned(__return, ALIGN_SIZE) &&
      sched_link_ptr == &(__return->task_dync_sched_member.sched_link)
 */;
int IsDoubleLinkListEmpty(const DoubleLinklistType *linklist)
/*@ dll
    With {A} (storeA : Z -> A -> Assertion)
             (nodes : list(DL_Node A))
    Require store_dll(storeA, linklist, nodes)
    Ensure
      ((__return == 1 && nodes == nil) ||
       (__return == 0 && nodes != nil)) &&
      store_dll(storeA, linklist, nodes)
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
;
/* DO_KTASK_ASSIGN_ON_WAKE equals DO_KTASK_ASSIGN: KERNEL_DEFER_IPC_SCHED
 * is not defined by this project's selected configuration. */
void KTASK_ASSIGN(void)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_ktask_assign, X) && OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(tt), X) && OutsideCritical(sg, after)
 */;
int32 _MutexAbandon(struct Mutex *mutex)
/*@ nonnull_oc
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require mutex != NULL_PTR && safeExec(LastSeen(before), abs_mutex_abandon(sg, mutex), X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(__return), X) && OutsideCritical(sg, after)
 */
/*@ null
    Require mutex == NULL_PTR && emp
    Ensure __return == -INVALID && emp
 */
{
    int resched = 0;
    x_base lock = 0;
    struct TaskDescriptor *task = NONE;

    /* NULL_PARAM_CHECK(mutex): diagnostics/test count omitted under source rules. */
    /*@ NULL_PTR == 0 by local */
    if (mutex == NONE)
        return -EINVALED;

    task = GetKTaskDescriptor() /*@ where (outside_critical) sg = sg, before = before,
      X = mutex_abandon_get_post(sg, mutex, X) $ (nonnull_oc) nonnull_oc */;
    /*@ Assert exists (seen : VarGlobalState) (cached : addr),
      mutex == mutex@pre && mutex != NULL_PTR && resched == 0 && lock == 0 && task == cached &&
      safeExec(LastSeen(seen), mutex_abandon_after_get(sg, mutex, cached), X) &&
      OutsideCritical(sg, seen) $ (nonnull_oc) nonnull_oc */
    /*@ Given seen cached $ (nonnull_oc) nonnull_oc */
    lock = CriticalAreaLock();
    /*@ Assert exists (held : VarGlobalState) (original : MutexAbs) saved,
      mutex == mutex@pre && mutex != NULL_PTR && resched == 0 && lock == saved && task == cached &&
      Crtos_RTrans(seen, held) && current_task_running(held) &&
      mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) &&
      original.mutex_addr == mutex &&
      safeExec(LastSeen(seen), mutex_abandon_after_get(sg, mutex, cached), X) &&
      InsideCritical(sg, held) * os_inv(sg, held) $ (nonnull_oc) nonnull_oc */
    /*@ Given held original saved $ (nonnull_oc) nonnull_oc */
    /*@ mutex == original.mutex_addr && os_inv(sg, held) && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
      which implies mutex == original.mutex_addr && store_ptr(&mutex->holder, original.mutex_holder) *
      wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, held)) $ (nonnull_oc) nonnull_oc */
    /*@ mutex == original.mutex_addr && store_ptr(&mutex->holder, original.mutex_holder) which implies mutex == original.mutex_addr && mutex->holder == original.mutex_holder $ (nonnull_oc) nonnull_oc */

    if (task != mutex->holder) {
        /*@ mutex == original.mutex_addr && store_ptr(&mutex->holder, original.mutex_holder) *
          wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, held))
          which implies mutex == original.mutex_addr && os_inv(sg, held) $ (nonnull_oc) nonnull_oc */
        /*@ mutex == original.mutex_addr && safeExec(LastSeen(seen), mutex_abandon_after_get(sg, mutex, cached), X) &&
          Crtos_RTrans(seen, held) && current_task_running(held) && task == cached && os_inv(sg, held)
          which implies mutex == original.mutex_addr && exists (desc : TaskDescriptorAbs),
          store_int(&task->exstatus, desc.tdExstatus) *
          wand(store_int(&task->exstatus, -KERROR), os_inv(sg, mutex_task_status(cached, -KERROR, held))) $ (nonnull_oc) nonnull_oc */
        task->exstatus = -ERROR;
        /*@ Assert mutex == mutex@pre && task == cached && lock == saved && resched == 0 &&
          safeExec(LastSeen(mutex_task_status(cached, -KERROR, held)), return(-KERROR), X) &&
          Crtos_GTrans(held, mutex_task_status(cached, -KERROR, held)) &&
          InsideCritical(sg, held) * os_inv(sg, mutex_task_status(cached, -KERROR, held)) $ (nonnull_oc) nonnull_oc */
        CriticalAreaUnLock(lock);
        return -ERROR;
    }

    /*@ mutex == original.mutex_addr && store_ptr(&mutex->holder, original.mutex_holder) *
      wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, held))
      which implies mutex == original.mutex_addr && os_inv(sg, held) $ (nonnull_oc) nonnull_oc */
    /*@ mutex == original.mutex_addr && os_inv(sg, held) && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
      which implies mutex == original.mutex_addr && store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count) *
      wand(store_uchar(&mutex->recursive_cnt, unsigned_last_nbits(original.mutex_recursive_count - 1, 8)),
        os_inv(sg, mutex_abandon_write(mutex, original.mutex_value,
          unsigned_last_nbits(original.mutex_recursive_count - 1, 8), original.mutex_holder, original.mutex_original_priority, held))) $ (nonnull_oc) nonnull_oc */
    /*@ mutex == original.mutex_addr && store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count)
      which implies mutex == original.mutex_addr && mutex->recursive_cnt == original.mutex_recursive_count $ (nonnull_oc) nonnull_oc */

    mutex->recursive_cnt--;
    if (mutex->recursive_cnt == 0) {
        /*@ mutex == original.mutex_addr && store_uchar(&mutex->recursive_cnt, 0) *
          wand(store_uchar(&mutex->recursive_cnt, unsigned_last_nbits(original.mutex_recursive_count - 1, 8)),
            os_inv(sg, mutex_abandon_write(mutex, original.mutex_value,
              unsigned_last_nbits(original.mutex_recursive_count - 1, 8), original.mutex_holder, original.mutex_original_priority, held))) &&
          unsigned_last_nbits(original.mutex_recursive_count - 1, 8) == 0
          which implies mutex == original.mutex_addr && os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
            original.mutex_holder, original.mutex_original_priority, held)) $ (nonnull_oc) nonnull_oc */
        /*@ mutex == original.mutex_addr && os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
            original.mutex_holder, original.mutex_original_priority, held)) &&
          mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
          which implies mutex == original.mutex_addr &&
          store_dll(pure_suspend_sched_link(held.os_tasks.task_desc_map), &mutex->pend_list,
            map(mutex_wait_node, original.mutex_pending_addrs)) *
          wand(store_dll(pure_suspend_sched_link(held.os_tasks.task_desc_map), &mutex->pend_list,
            map(mutex_wait_node, original.mutex_pending_addrs)),
            os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
              original.mutex_holder, original.mutex_original_priority, held))) $ (nonnull_oc) nonnull_oc */
        /* Source priority-restoration code is commented out. */
        if (!IsDoubleLinkListEmpty(&mutex->pend_list) /*@ where (dll) {A = Z} $ (nonnull_oc) nonnull_oc */) {
            /*@ mutex == original.mutex_addr && store_dll(pure_suspend_sched_link(held.os_tasks.task_desc_map), &mutex->pend_list,
                map(mutex_wait_node, original.mutex_pending_addrs)) *
              wand(store_dll(pure_suspend_sched_link(held.os_tasks.task_desc_map), &mutex->pend_list,
                map(mutex_wait_node, original.mutex_pending_addrs)),
                os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
                  original.mutex_holder, original.mutex_original_priority, held))) &&
              map(mutex_wait_node, original.mutex_pending_addrs) != nil
              which implies mutex == original.mutex_addr && exists (waiter : addr) (rest : list addr) (desc : TaskDescriptorAbs),
              original.mutex_pending_addrs == cons(waiter, rest) &&
              held.os_tasks.task_desc_map(waiter) == Some(desc) && addr_aligned(waiter, ALIGN_SIZE) &&
              store_ptr(&mutex->pend_list.node_next, sched_link_of(waiter)) *
              wand(store_ptr(&mutex->pend_list.node_next, sched_link_of(waiter)),
                os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
                  original.mutex_holder, original.mutex_original_priority, held))) $ (nonnull_oc) nonnull_oc */
            /*@ Given waiter rest desc $ (nonnull_oc) nonnull_oc */
            /*@ mutex == original.mutex_addr && store_ptr(&mutex->pend_list.node_next, sched_link_of(waiter))
              which implies mutex == original.mutex_addr && mutex->pend_list.node_next == sched_link_of(waiter) $ (nonnull_oc) nonnull_oc */
            task = CONTAINER_OF_TASK_SCHED(mutex->pend_list.node_next);
            /*@ mutex == original.mutex_addr && store_ptr(&mutex->pend_list.node_next, sched_link_of(waiter)) *
              wand(store_ptr(&mutex->pend_list.node_next, sched_link_of(waiter)),
                os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
                  original.mutex_holder, original.mutex_original_priority, held)))
              which implies mutex == original.mutex_addr && os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
                  original.mutex_holder, original.mutex_original_priority, held)) $ (nonnull_oc) nonnull_oc */
            /*@ mutex == original.mutex_addr && os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
                original.mutex_holder, original.mutex_original_priority, held)) &&
              mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) &&
              task == waiter && held.os_tasks.task_desc_map(waiter) == Some(desc)
              which implies mutex == original.mutex_addr &&
              store_ptr(&mutex->holder, original.mutex_holder) *
              store_uchar(&mutex->origin_prio, original.mutex_original_priority) *
              store_uchar(&mutex->recursive_cnt, 0) *
              store_uchar(&task->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio) *
              wand(sepcon(store_ptr(&mutex->holder, waiter),
                sepcon(store_uchar(&mutex->origin_prio, desc.tdSchedMember.tsmCurPrio),
                sepcon(store_uchar(&mutex->recursive_cnt, 1),
                store_uchar(&task->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio)))),
                os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 1,
                  waiter, desc.tdSchedMember.tsmCurPrio, held))) $ (nonnull_oc) nonnull_oc */
            /*@ store_uchar(&task->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio)
              which implies task->task_dync_sched_member.cur_prio == desc.tdSchedMember.tsmCurPrio $ (nonnull_oc) nonnull_oc */
            mutex->holder = task;
            mutex->origin_prio = task->task_dync_sched_member.cur_prio;
            mutex->recursive_cnt++;
            /*@ mutex == original.mutex_addr && task == waiter && store_ptr(&mutex->holder, waiter) *
              store_uchar(&mutex->origin_prio, desc.tdSchedMember.tsmCurPrio) *
              store_uchar(&mutex->recursive_cnt, 1) *
              store_uchar(&task->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio) *
              wand(sepcon(store_ptr(&mutex->holder, waiter),
                sepcon(store_uchar(&mutex->origin_prio, desc.tdSchedMember.tsmCurPrio),
                sepcon(store_uchar(&mutex->recursive_cnt, 1),
                store_uchar(&task->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio)))),
                os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 1,
                  waiter, desc.tdSchedMember.tsmCurPrio, held)))
              which implies mutex == original.mutex_addr && task == waiter && os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 1,
                waiter, desc.tdSchedMember.tsmCurPrio, held)) $ (nonnull_oc) nonnull_oc */
            LinklistResume(&mutex->pend_list) /*@ where (mutex_head_ic) sg = sg,
              before = mutex_abandon_write(mutex, original.mutex_value, 1, waiter, desc.tdSchedMember.tsmCurPrio, held),
              waiting = original.mutex_pending_addrs, mutex = mutex $ (nonnull_oc) nonnull_oc */;
            resched = 1;
        } else {
            /*@ mutex == original.mutex_addr && store_dll(pure_suspend_sched_link(held.os_tasks.task_desc_map), &mutex->pend_list,
                map(mutex_wait_node, original.mutex_pending_addrs)) *
              wand(store_dll(pure_suspend_sched_link(held.os_tasks.task_desc_map), &mutex->pend_list,
                map(mutex_wait_node, original.mutex_pending_addrs)),
                os_inv(sg, mutex_abandon_write(mutex, original.mutex_value, 0,
                  original.mutex_holder, original.mutex_original_priority, held))) &&
              map(mutex_wait_node, original.mutex_pending_addrs) == nil &&
              mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
              which implies mutex == original.mutex_addr && original.mutex_pending_addrs == nil &&
              store_ushort(&mutex->val, original.mutex_value) *
              store_ptr(&mutex->holder, original.mutex_holder) *
              store_uchar(&mutex->origin_prio, original.mutex_original_priority) *
              wand(sepcon(store_ushort(&mutex->val, unsigned_last_nbits(original.mutex_value + 1, 16)),
                sepcon(store_ptr(&mutex->holder, 0), store_uchar(&mutex->origin_prio, 255))),
                os_inv(sg, mutex_abandon_write(mutex, unsigned_last_nbits(original.mutex_value + 1, 16), 0, 0, 255, held))) $ (nonnull_oc) nonnull_oc */
            /*@ mutex == original.mutex_addr && store_ushort(&mutex->val, original.mutex_value) which implies mutex == original.mutex_addr && mutex->val == original.mutex_value $ (nonnull_oc) nonnull_oc */
            mutex->val++;
            mutex->holder = NONE;
            mutex->origin_prio = 0xff;
        }
    }

    /*@ Assert exists (released : VarGlobalState) (final_task : addr),
      mutex == mutex@pre && lock == saved && task == final_task &&
      ((resched == 0 && safeExec(LastSeen(released), return(KOK), X)) ||
       (resched == 1 && safeExec(LastSeen(released), abs_ktask_assign, mutex_abandon_schedule_post(X)))) &&
      Crtos_GTrans(held, released) && InsideCritical(sg, held) * os_inv(sg, released) $ (nonnull_oc) nonnull_oc */
    /*@ Given released final_task $ (nonnull_oc) nonnull_oc */
    CriticalAreaUnLock(lock);
    if (resched == 1)
        KTASK_ASSIGN() /*@ where (outside_critical) sg = sg, before = released, X = mutex_abandon_schedule_post(X) $ (nonnull_oc) nonnull_oc */;
    return EOK;
}
