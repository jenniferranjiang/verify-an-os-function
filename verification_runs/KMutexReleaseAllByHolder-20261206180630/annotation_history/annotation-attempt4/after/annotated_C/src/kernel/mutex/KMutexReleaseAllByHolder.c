#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_release_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.mutex.MutexRuntime */
/*@ Import Coq Require Import CRTOS_Verify.VC.mutex.KMutexReleaseAllByHolder_lib */
/*@ Extern Coq
 (os_world_wf : StableGlobalState -> VarGlobalState -> Prop)
 (map : {A} {B} -> (A -> B) -> list A -> list B)
 (wand : Assertion -> Assertion -> Assertion)
 (sepcon : Assertion -> Assertion -> Assertion)
 (store_ptr : addr -> addr -> Assertion)
 (store_uchar : addr -> Z -> Assertion)
 (store_ushort : addr -> Z -> Assertion)
 (unsigned_last_nbits : Z -> Z -> Z)
 (replace_mutexes : list MutexAbs -> VarGlobalState -> VarGlobalState)
 (mutex_runtime_fields : MutexAbs -> Z -> Z -> addr -> Z -> MutexAbs)
 (pure_suspend_sched_link : (addr -> option TaskDescriptorAbs) -> addr -> addr -> Assertion)
 (mutex_wait_node : addr -> DL_Node addr)
*/
/*@ Extern Coq Record MutexAbs {
 mutex_addr: addr; mutex_value: Z; mutex_recursive_count: Z;
 mutex_holder: addr; mutex_original_priority: Z; mutex_pending_addrs: list addr;
} */
/*@ Extern Coq Record TaskSchedMemberAbs { tsmCurPrio: Z; } */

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
    /*@ NULL_PTR == 0 by local */
    if (task == NONE)
        return;
    /*@ os_inv(sg, before)
      which implies exists (first : addr),
        os_world_wf(sg, before) &&
        ((before.os_mutexes == nil && first == &k_mutex_list) ||
         (exists (front : MutexAbs) (tail : list MutexAbs),
          before.os_mutexes == cons(front, tail) &&
          first == field_addr(front.mutex_addr, struct Mutex, link) && first != &k_mutex_list)) &&
        store_ptr(&k_mutex_list.node_next, first) *
        wand(store_ptr(&k_mutex_list.node_next, first), os_inv(sg, before)) $ (nonnull_ic) */
    /*@ Given first $ (nonnull_ic) */
    /*@ Inv $ (nonnull_ic) live: Assert exists (prefix : list MutexAbs) (suffix : list MutexAbs)
        (current : VarGlobalState) (released : VarGlobalState) (carry_mutex : addr) (carry_waiter : addr),
       task == task@pre && task != 0 && os_world_wf(sg, before) &&
       before.os_mutexes == app(prefix, suffix) &&
       mutex_release_all_by_holder_effect(task, replace_mutexes(prefix, before), released) &&
       current == replace_mutexes(app(released.os_mutexes, suffix), released) &&
       ((suffix == nil && node == &k_mutex_list) ||
        (exists (original : MutexAbs) (tail : list MutexAbs),
          suffix == cons(original, tail) &&
          node == field_addr(original.mutex_addr, struct Mutex, link) && node != &k_mutex_list)) &&
       mutex == carry_mutex && waiter == carry_waiter && os_inv(sg, current);
       $ (null) dead: Assert 0 == 1
       with all ==> live */
    for (node = k_mutex_list.node_next; node != &k_mutex_list; node = node->node_next) {
        /*@ Given prefix suffix current released carry_mutex carry_waiter $ (nonnull_ic) */
        /*@ Assert exists (original : MutexAbs) (tail : list MutexAbs),
          task == task@pre && task != 0 && os_world_wf(sg, before) &&
          before.os_mutexes == app(prefix, suffix) &&
          mutex_release_all_by_holder_effect(task, replace_mutexes(prefix, before), released) &&
          current == replace_mutexes(app(released.os_mutexes, suffix), released) &&
          suffix == cons(original, tail) &&
          node == field_addr(original.mutex_addr, struct Mutex, link) && node != &k_mutex_list &&
          addr_aligned(original.mutex_addr, ALIGN_SIZE) &&
          mutex == carry_mutex && waiter == carry_waiter && os_inv(sg, current) $ (nonnull_ic) */
        /*@ Given original tail $ (nonnull_ic) */
        mutex = CONTAINER_OF_MUTEX_LINK(node) /*@ where p = original.mutex_addr $ (nonnull_ic) */;
        /*@ mutex == original.mutex_addr && os_inv(sg, current) &&
           current.os_mutexes == app(released.os_mutexes, cons(original, tail))
          which implies mutex == original.mutex_addr &&
            store_ptr(&mutex->holder, original.mutex_holder) *
              wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, current)) $ (nonnull_ic) */
        /*@ store_ptr(&mutex->holder, original.mutex_holder)
          which implies mutex->holder == original.mutex_holder $ (nonnull_ic) */
        if (mutex->holder != task) {
            /*@ store_ptr(&mutex->holder, original.mutex_holder) *
              wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, current)) &&
              mutex == original.mutex_addr
              which implies mutex == original.mutex_addr &&
              os_inv(sg, current) $ (nonnull_ic) */
            /*@ node != &k_mutex_list && node == field_addr(original.mutex_addr, struct Mutex, link) &&
               os_inv(sg, current) &&
               current.os_mutexes == app(app(released.os_mutexes, cons(original, nil)), tail)
              which implies exists (next : addr),
                ((tail == nil && next == &k_mutex_list) ||
                 (exists (front : MutexAbs) (rest : list MutexAbs), tail == cons(front, rest) &&
                   next == field_addr(front.mutex_addr, struct Mutex, link) && next != &k_mutex_list)) &&
                store_ptr(&node->node_next, next) *
                wand(store_ptr(&node->node_next, next), os_inv(sg, current)) $ (nonnull_ic) */
            /*@ Given next $ (nonnull_ic) */
            /*@ store_ptr(&node->node_next, next) which implies node->node_next == next $ (nonnull_ic) */
            continue;
        }
        /*@ store_ptr(&mutex->holder, original.mutex_holder) *
          wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, current)) &&
          mutex == original.mutex_addr
          which implies mutex == original.mutex_addr &&
          os_inv(sg, current) $ (nonnull_ic) */
        /*@ mutex == original.mutex_addr && os_inv(sg, current) &&
           current.os_mutexes == app(released.os_mutexes, cons(original, tail))
          which implies exists (zeroed : MutexAbs) (zero_state : VarGlobalState),
            zeroed == mutex_runtime_fields(original, original.mutex_value, 0, original.mutex_holder, original.mutex_original_priority) &&
            zero_state == replace_mutexes(app(released.os_mutexes, cons(zeroed, tail)), current) &&
            store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count) *
            wand(store_uchar(&mutex->recursive_cnt, 0), os_inv(sg, zero_state)) $ (nonnull_ic) */
        /*@ Given zeroed zero_state $ (nonnull_ic) */
        mutex->recursive_cnt = 0;
        /*@ store_uchar(&mutex->recursive_cnt, 0) *
           wand(store_uchar(&mutex->recursive_cnt, 0), os_inv(sg, zero_state)) && mutex == original.mutex_addr
          which implies mutex == original.mutex_addr && os_inv(sg, zero_state) $ (nonnull_ic) */
        /*@ mutex == original.mutex_addr &&
          zeroed == mutex_runtime_fields(original, original.mutex_value, 0, original.mutex_holder, original.mutex_original_priority) &&
           zero_state == replace_mutexes(app(released.os_mutexes, cons(zeroed, tail)), current) && os_inv(sg, zero_state)

            which implies store_dll(pure_suspend_sched_link(current.os_tasks.task_desc_map), &mutex->pend_list, map(mutex_wait_node, original.mutex_pending_addrs)) *
            wand(store_dll(pure_suspend_sched_link(current.os_tasks.task_desc_map), &mutex->pend_list, map(mutex_wait_node, original.mutex_pending_addrs)), os_inv(sg, zero_state)) $ (nonnull_ic) */
        if (!IsDoubleLinkListEmpty(&mutex->pend_list) /*@ where (dll) {A = Z} $ (nonnull_ic) */) {
            /*@ mutex == original.mutex_addr &&
              store_dll(pure_suspend_sched_link(current.os_tasks.task_desc_map), &mutex->pend_list, map(mutex_wait_node, original.mutex_pending_addrs)) *
               wand(store_dll(pure_suspend_sched_link(current.os_tasks.task_desc_map), &mutex->pend_list, map(mutex_wait_node, original.mutex_pending_addrs)), os_inv(sg, zero_state)) &&
               map(mutex_wait_node, original.mutex_pending_addrs) != nil
              which implies exists (target : addr) (rest : list addr),
                original.mutex_pending_addrs == cons(target, rest) &&
                addr_aligned(target, ALIGN_SIZE) && store_ptr(&mutex->pend_list.node_next, sched_link_of(target)) *
                wand(store_ptr(&mutex->pend_list.node_next, sched_link_of(target)), os_inv(sg, zero_state)) $ (nonnull_ic) */
            /*@ Given target rest $ (nonnull_ic) */
            /*@ store_ptr(&mutex->pend_list.node_next, sched_link_of(target))
              which implies mutex->pend_list.node_next == sched_link_of(target) $ (nonnull_ic) */
            waiter = CONTAINER_OF_TASK_SCHED(mutex->pend_list.node_next) /*@ where p = target $ (nonnull_ic) */;
            /*@ store_ptr(&mutex->pend_list.node_next, sched_link_of(target)) *
              wand(store_ptr(&mutex->pend_list.node_next, sched_link_of(target)), os_inv(sg, zero_state)) &&
              mutex == original.mutex_addr
              which implies mutex == original.mutex_addr &&
              os_inv(sg, zero_state) $ (nonnull_ic) */
            /*@ mutex == original.mutex_addr && waiter == target &&
               original.mutex_pending_addrs == cons(target, rest) &&
               zeroed == mutex_runtime_fields(original, original.mutex_value, 0, original.mutex_holder, original.mutex_original_priority) &&
                 zero_state == replace_mutexes(app(released.os_mutexes, cons(zeroed, tail)), current) &&
                 os_inv(sg, zero_state)
              which implies exists (desc : TaskDescriptorAbs) (chosen : MutexAbs) (handover : VarGlobalState),
                mutex == original.mutex_addr && waiter == target &&
                current.os_tasks.task_desc_map(target) == Some(desc) &&
                0 <= desc.tdSchedMember.tsmCurPrio && desc.tdSchedMember.tsmCurPrio <= 255 &&
                chosen == mutex_runtime_fields(original, original.mutex_value, 1, target, desc.tdSchedMember.tsmCurPrio) && handover == replace_mutexes(app(released.os_mutexes, cons(chosen, tail)), current) &&
                linklist_pending_nodes(&mutex->pend_list, handover, original.mutex_pending_addrs) &&
                store_ptr(&mutex->holder, original.mutex_holder) *
                  store_uchar(&mutex->origin_prio, original.mutex_original_priority) *
                  store_uchar(&mutex->recursive_cnt, 0) *
                  store_uchar(&waiter->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio) *
                  wand(sepcon(
                  store_ptr(&mutex->holder, target), sepcon(
                  store_uchar(&mutex->origin_prio, desc.tdSchedMember.tsmCurPrio), sepcon(
                  store_uchar(&mutex->recursive_cnt, 1), store_uchar(&waiter->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio)))), os_inv(sg, handover)) $ (nonnull_ic) */
            /*@ Given desc chosen handover $ (nonnull_ic) */
            /*@ waiter == target && store_uchar(&waiter->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio)
              which implies waiter == target && waiter->task_dync_sched_member.cur_prio == desc.tdSchedMember.tsmCurPrio $ (nonnull_ic) */
            mutex->holder = waiter;
            mutex->origin_prio = waiter->task_dync_sched_member.cur_prio;
            mutex->recursive_cnt++;
            /*@ store_ptr(&mutex->holder, target) *
              store_uchar(&mutex->origin_prio, desc.tdSchedMember.tsmCurPrio) *
              store_uchar(&mutex->recursive_cnt, 1) *
              store_uchar(&waiter->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio) *
              wand(sepcon(
              store_ptr(&mutex->holder, target), sepcon(
              store_uchar(&mutex->origin_prio, desc.tdSchedMember.tsmCurPrio), sepcon(
              store_uchar(&mutex->recursive_cnt, 1), store_uchar(&waiter->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio)))), os_inv(sg, handover)) &&
              mutex == original.mutex_addr && waiter == target
              which implies mutex == original.mutex_addr && waiter == target &&
              os_inv(sg, handover) $ (nonnull_ic) */
            /*@ mutex == original.mutex_addr && os_inv(sg, handover) &&
                linklist_pending_nodes(&mutex->pend_list, handover, original.mutex_pending_addrs)
              which implies mutex == original.mutex_addr && os_world_wf(sg, handover) &&
                (forall (observed : list addr), linklist_pending_nodes(&mutex->pend_list, handover, observed) =>
                  observed == original.mutex_pending_addrs) && os_inv(sg, handover) $ (nonnull_ic) */
            LinklistResume(&mutex->pend_list) /*@ where (mutex_head_ic) sg = sg,
              before = handover, waiting = original.mutex_pending_addrs, mutex = mutex $ (nonnull_ic) */;
        } else {
            /*@ mutex == original.mutex_addr &&
              store_dll(pure_suspend_sched_link(current.os_tasks.task_desc_map), &mutex->pend_list, map(mutex_wait_node, original.mutex_pending_addrs)) *
                wand(store_dll(pure_suspend_sched_link(current.os_tasks.task_desc_map), &mutex->pend_list, map(mutex_wait_node, original.mutex_pending_addrs)), os_inv(sg, zero_state)) &&
                map(mutex_wait_node, original.mutex_pending_addrs) == nil &&
                zeroed == mutex_runtime_fields(original, original.mutex_value, 0, original.mutex_holder, original.mutex_original_priority) && zero_state == replace_mutexes(app(released.os_mutexes, cons(zeroed, tail)), current)
              which implies exists (cleared : MutexAbs) (empty_state : VarGlobalState),
                original.mutex_pending_addrs == nil &&
                cleared == mutex_runtime_fields(original, unsigned_last_nbits(original.mutex_value + 1, 16), 0, 0, 255) && empty_state == replace_mutexes(app(released.os_mutexes, cons(cleared, tail)), current) &&
                store_ushort(&mutex->val, original.mutex_value) *
                  store_ptr(&mutex->holder, original.mutex_holder) *
                  store_uchar(&mutex->origin_prio, original.mutex_original_priority) *
                  wand(sepcon(
                  store_ushort(&mutex->val, unsigned_last_nbits(original.mutex_value + 1, 16)), sepcon(
                  store_ptr(&mutex->holder, 0), store_uchar(&mutex->origin_prio, 255))), os_inv(sg, empty_state)) $ (nonnull_ic) */
            /*@ Given cleared empty_state $ (nonnull_ic) */
            /*@ store_ushort(&mutex->val, original.mutex_value)
              which implies mutex->val == original.mutex_value $ (nonnull_ic) */
            mutex->val++;
            mutex->holder = NONE;
            mutex->origin_prio = 0xff;
            /*@ mutex == original.mutex_addr && store_ushort(&mutex->val, unsigned_last_nbits(original.mutex_value + 1, 16)) *
              store_ptr(&mutex->holder, 0) *
              store_uchar(&mutex->origin_prio, 255) *
              wand(sepcon(
              store_ushort(&mutex->val, unsigned_last_nbits(original.mutex_value + 1, 16)), sepcon(
              store_ptr(&mutex->holder, 0), store_uchar(&mutex->origin_prio, 255))), os_inv(sg, empty_state))
              which implies mutex == original.mutex_addr && os_inv(sg, empty_state) $ (nonnull_ic) */
        }
        /*@ Assert exists (post : VarGlobalState) (committed : VarGlobalState) (finished : MutexAbs) (saved_waiter : addr),
           task == task@pre && task != 0 && os_world_wf(sg, before) &&
           before.os_mutexes == app(prefix, cons(original, tail)) &&
           node == field_addr(original.mutex_addr, struct Mutex, link) && node != &k_mutex_list &&
           mutex_release_all_by_holder_effect(task,
             replace_mutexes(app(prefix, cons(original, nil)), before), committed) &&
           committed.os_mutexes == app(released.os_mutexes, cons(finished, nil)) &&
           finished.mutex_addr == original.mutex_addr &&
           post == replace_mutexes(app(committed.os_mutexes, tail), committed) &&
           mutex == original.mutex_addr && waiter == saved_waiter && os_inv(sg, post) $ (nonnull_ic) */
        /*@ Given post committed finished $ (nonnull_ic) */
        /*@ node != &k_mutex_list && node == field_addr(original.mutex_addr, struct Mutex, link) &&
           os_inv(sg, post) &&
           finished.mutex_addr == original.mutex_addr &&
           post.os_mutexes == app(app(released.os_mutexes, cons(finished, nil)), tail)
          which implies exists (next : addr),
            ((tail == nil && next == &k_mutex_list) ||
             (exists (front : MutexAbs) (rest : list MutexAbs), tail == cons(front, rest) &&
               next == field_addr(front.mutex_addr, struct Mutex, link) && next != &k_mutex_list)) &&
            store_ptr(&node->node_next, next) *
            wand(store_ptr(&node->node_next, next), os_inv(sg, post)) $ (nonnull_ic) */
        /*@ Given next $ (nonnull_ic) */
        /*@ store_ptr(&node->node_next, next) which implies node->node_next == next $ (nonnull_ic) */
    }
}
