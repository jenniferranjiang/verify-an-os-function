/* OC verification slice of _SemaphoreCreate; paired with _SemaphoreCreateIC.c.
 * Retains the original critical-region entry/exit and OC contract.
 */
#include "crtos_constants.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.common.AllocationAddress */
/*@ Extern Coq (valid_malloc_addr : Z -> Z -> Prop) */
/* Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c; SHA-256 dafd02bf7c6fa5a7324c6e0f824d9a1ddc1544c43f9e71aabeb902d832f30ab8.
 * Selected 32-bit non-SMP config: KERNEL_STATIC_OBJECTS and KERNEL_DEFER_IPC_SCHED undefined. */


/* OC input: existing contracts/annotations retained; latest-source adaptations marked below. */
#include "m_semaphore.h"
#include "semaphore_create_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.VC.semaphore.SemaphoreCreate_lib */

/* Existing semantic interfaces used only to expose call-site resources. */
/*@ Extern Coq
      (TaskState :: *)
      (TaskDescriptorAbs :: *)
      (RoleSlotAbs :: *)
      (ZombieQueueAbs :: *)
      (MutexStable :: *)
      (MutexState :: *)
      (MsgQueueStable :: *)
      (MsgQueueState :: *)
      (EventStable :: *)
      (EventState :: *)
      (IsrStable :: *)
      (IsrAbs :: *)
*/
/*@ Extern Coq
      (map : {A} {B} -> (A -> B) -> list A -> list B)
      (In : {A} -> A -> list A -> Prop)
      (os_world_wf : StableGlobalState -> VarGlobalState -> Prop)
      (semaphore_context : SemaphoreStable -> Prop)
      (os_tasks : VarGlobalState -> TaskState)
      (task_desc_map : TaskState -> Z -> option TaskDescriptorAbs)
      (pure_suspend_sched_link : (Z -> option TaskDescriptorAbs) -> Z -> Z -> Assertion)
      (os_zombie_head : StableGlobalState -> Z)
      (zombie_queue : VarGlobalState -> ZombieQueueAbs)
      (os_recycler_slot : StableGlobalState -> Z)
      (os_recycle : VarGlobalState -> RoleSlotAbs)
      (role_id : RoleSlotAbs -> Z)
      (os_idle_array : StableGlobalState -> Z)
      (os_idle : VarGlobalState -> list RoleSlotAbs)
      (CORE_COUNT : Z)
      (os_mutex_stable : StableGlobalState -> MutexStable)
      (os_mutexes : VarGlobalState -> MutexState)
      (os_msgqueue_stable : StableGlobalState -> MsgQueueStable)
      (os_msgqueues : VarGlobalState -> MsgQueueState)
      (os_event_stable : StableGlobalState -> EventStable)
      (os_events : VarGlobalState -> EventState)
      (os_isr_stable : StableGlobalState -> IsrStable)
      (os_isr : VarGlobalState -> IsrAbs)
      (store_prio_lookup_table : Assertion)
      (store_zombie_queue : (Z -> option TaskDescriptorAbs) -> Z -> ZombieQueueAbs -> Assertion)
      (mutex_inv : (Z -> Z -> Assertion) -> MutexStable -> MutexState -> Assertion)
      (msgqueue_inv : (Z -> Z -> Assertion) -> MsgQueueStable -> MsgQueueState -> Assertion)
      (event_inv : (Z -> Z -> Assertion) -> EventStable -> EventState -> Assertion)
      (isrmanager_inv : IsrStable -> IsrAbs -> Assertion)
      (NodeZero : Z -> Assertion)
      (SemaphorePadding : Z -> Assertion)
      (semaphore_created : Z -> Z -> Z -> SemaphoreAbs)
      (semaphore_addr : SemaphoreAbs -> Z)
      (semaphore_link_node : SemaphoreAbs -> DL_Node SemaphoreAbs)
      (store_semaphore : (Z -> Z -> Assertion) -> Z -> SemaphoreAbs -> Assertion)
      (dll_nodes_nonzero : {A} -> list(DL_Node A) -> Prop)
      (dllseg_shift_rev : {A} -> (Z -> A -> Assertion) -> Z -> Z -> list(DL_Node A) -> Assertion)
      (task_inv : StableGlobalState -> VarGlobalState -> Assertion)
      (tick_inv : StableGlobalState -> VarGlobalState -> Assertion)
      (delay_inv : StableGlobalState -> VarGlobalState -> Assertion)
      (assign_inv : StableGlobalState -> VarGlobalState -> Assertion)
      (exstatus_inv : StableGlobalState -> VarGlobalState -> Assertion)
*/
/*@ Extern Coq Record VarGlobalState {
  os_tasks: TaskState;
  zombie_queue: ZombieQueueAbs;
  os_recycle: RoleSlotAbs;
  os_idle: list RoleSlotAbs;
  os_mutexes: MutexState;
  os_events: EventState;
  os_isr: IsrAbs;
} */
/*@ Extern Coq Record TaskState {
  task_desc_map: Z -> option TaskDescriptorAbs;
} */
/*@ Extern Coq Record StableGlobalState {
  os_zombie_head: Z;
  os_recycler_slot: Z;
  os_idle_array: Z;
  os_mutex_stable: MutexStable;
  os_event_stable: EventStable;
  os_isr_stable: IsrStable;
} */
/*@ Extern Coq Record SemaphoreAbs {
  semaphore_addr: Z;
} */


void *x_malloc(x_size_t size)
/*@ delay_object
    Require 0 <= size && size <= UINT_MAX && emp
    Ensure exists allocated, __return == allocated &&
      ((allocated == 0 && emp) ||
       (valid_malloc_addr(allocated, size) &&
        CharArray::undef_full(allocated, size)))
 */;

void *memset(void *s, int c, size_t n)
/*@ Require 0 <= n && n <= UINT_MAX &&
            0 <= c && c <= 127 &&
            CharArray::undef_full(s, n)
    Ensure __return == s && CharArray::full(s, n, repeat_Z(c, n))
*/;

/* Trusted primitive: .agents/trustbase.md; VRTOS m_ktask.h ordinary/stable spec. */
x_base CriticalAreaLock(void)
/*@ ordinary
    With (sg : StableGlobalState) (st1 : VarGlobalState)
    Require
      OutsideCritical(sg, st1)
    Ensure
      exists st_lock,
        Crtos_RTrans(st1, st_lock) && current_task_running(st_lock) &&
        InsideCritical(sg, st_lock) *
        os_inv(sg, st_lock)
 */;

int IdInsertObj(struct IdManager *manager, struct IdNode *idnode)
/*@ With (sidm: StableIdmanager) (idm: VarIdmanager)
    Require store_idmanager(sidm, idm, manager) *
            store_idnode_insert_ready(idnode)
    Ensure (__return == -KERROR &&
            idmanager_first_free_id(sidm, idm) == None &&
            store_idmanager(sidm, idm, manager) *
            store_idnode_insert_ready(idnode))
           ||
           (idmanager_min_free_id(sidm, idm, __return) &&
            store_idmanager(sidm,
              idmanager_link(sidm, idmanager_add(idm, __return), __return, idnode),
              manager))
*/;

/* Trusted KERNEL_FREE macro target (xs_memory.h): reclaim the complete private
 * allocation; its field values need not remain zero after IdInsertObj failure.
 * The caller supplies the original malloc base and all 32 bytes of ownership.
 * This is a trial-specific free interface, not a copied VRTOS helper proof. */
void x_free(void *ptr)
/*@ Require SemaphoreRaw(ptr)
    Ensure emp
*/;

void InitDoubleLinkList(DoubleLinklistType *linklist_head)
/*@ Require
      undef_data_at(&(linklist_head->node_prev)) *
      undef_data_at(&(linklist_head->node_next))
    Ensure
      linklist_head != 0 && store_node_self_linked(linklist_head)
 */;

void DoubleLinkListInsertNodeAfter(DoubleLinklistType *linklist,
                                   DoubleLinklistType *linklist_node)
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

/* Trusted primitive: .agents/trustbase.md; VRTOS m_ktask.h ordinary/stable spec. */
void CriticalAreaUnLock(x_base lock)
/*@ stable
    With (sg : StableGlobalState) (st1 st2 : VarGlobalState)
    Require
      Crtos_GTrans(st1, st2) &&
      InsideCritical(sg, st1) *
      os_inv(sg, st2)
    Ensure
      OutsideCritical(sg, st2)
 */;

/* Trusted debug removal (.agents/trustbase.md): variadic KPrintf declaration omitted. */

/* Canonical: _SemaphoreCreate. Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c:32. */

int32 _SemaphoreCreate(uint16 val)
/*@ With (sg : StableGlobalState) (before : VarGlobalState) X
    Require
      safeExec(LastSeen(before), abs_semaphore_create(sg, val), X) &&
      OutsideCritical(sg, before)
    Ensure
      (__return == -NOMEMORY &&
        (exists after,
          safeExec(LastSeen(after), return(-NOMEMORY), X) &&
        OutsideCritical(sg, after)))
      ||
      (0 <= __return && __return < 128 &&
        (exists after,
          safeExec(LastSeen(after), return(__return), X) &&
          OutsideCritical(sg, after)))
*/
{

/*@ 0 <= val && val <= 65535 by local */

    int32 id = 0;
    x_base lock = 0;
    struct Semaphore *sem = (0);

    sem = (struct Semaphore *)x_malloc(32)
;
    if (sem == (0))
        return -5;

    memset(sem, 0, 32)
;
    /* Convert the complete zero byte array, retaining embedded-node validity. */

/*@ Assert val == val@pre && 0 <= val && val <= 65535 &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      id == 0 && lock == 0 &&
      safeExec(LastSeen(before), abs_semaphore_create(sg, val), X) &&
      OutsideCritical(sg, before) * SemaphoreZero(sem)
    */


lock = CriticalAreaLock();


/*@ Given st_lock */

    /* Expose the frozen ID interface while framing the complete payload. */

/*@ Assert exists (saved_lock : Z), lock == saved_lock &&
      val == val@pre && 0 <= val && val <= 65535 &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      Crtos_RTrans(before, st_lock) && current_task_running(st_lock) &&
      safeExec(LastSeen(before), abs_semaphore_create(sg, val), X) && id == 0 &&
      os_world_wf(sg, st_lock) && semaphore_context(sg.os_semaphore_stable) &&
      !(In(sem, map(semaphore_addr, st_lock.os_semaphores))) &&
      InsideCritical(sg, st_lock) *
      task_inv(sg, st_lock) * tick_inv(sg, st_lock) * delay_inv(sg, st_lock) *
      assign_inv(sg, st_lock) * store_prio_lookup_table *
      store_zombie_queue(st_lock.os_tasks.task_desc_map, sg.os_zombie_head, st_lock.zombie_queue) *
      data_at(sg.os_recycler_slot, int, role_id(st_lock.os_recycle)) *
      IntArray::full(sg.os_idle_array, CORE_COUNT, map(role_id, st_lock.os_idle)) *
      mutex_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), sg.os_mutex_stable, st_lock.os_mutexes) *
      msgqueue_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), os_msgqueue_stable(sg), os_msgqueues(st_lock)) *
      event_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), sg.os_event_stable, st_lock.os_events) *
      isrmanager_inv(sg.os_isr_stable, st_lock.os_isr) * exstatus_inv(sg, st_lock) *
      store_idmanager(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(st_lock.os_semaphores), &k_sem_id_manager) *
      store_dll(store_semaphore(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map)), &k_sem_list, map(semaphore_link_node, st_lock.os_semaphores)) *
      store_idnode_insert_ready(&sem->id) * data_at(&sem->value, unsigned short, 0) *
      NodeZero(&sem->pend_list) * NodeZero(&sem->link) * SemaphorePadding(sem)
    */

    id = IdInsertObj(&k_sem_id_manager, &sem->id)
;
    if (id < 0) {
        /* The ID API returns unknown-owned fields, sufficient for full reclamation. */

/*@ Assert exists (saved_lock : Z), lock == saved_lock &&
      val == val@pre && 0 <= val && val <= 65535 &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      Crtos_RTrans(before, st_lock) && current_task_running(st_lock) &&
      safeExec(LastSeen(before), abs_semaphore_create(sg, val), X) && id == -KERROR &&
      idmanager_full(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(st_lock.os_semaphores)) &&
      InsideCritical(sg, st_lock) * os_inv(sg, st_lock) * SemaphoreRaw(sem)
        */


        x_free(sem)
;

CriticalAreaUnLock(lock);

        return -5;
    }
    sem->value = val;

    /* Expose exactly the pending-list fields overwritten by initialization. */

/*@ Assert exists (saved_lock : Z), lock == saved_lock &&
      val == val@pre && 0 <= val && val <= 65535 &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      Crtos_RTrans(before, st_lock) && current_task_running(st_lock) &&
      safeExec(LastSeen(before), abs_semaphore_create(sg, val), X) && 0 <= id && id < 128 &&
      idmanager_min_free_id(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(st_lock.os_semaphores), id) &&
      os_world_wf(sg, st_lock) && semaphore_context(sg.os_semaphore_stable) &&
      !(In(sem, map(semaphore_addr, st_lock.os_semaphores))) &&
      InsideCritical(sg, st_lock) *
      task_inv(sg, st_lock) * tick_inv(sg, st_lock) * delay_inv(sg, st_lock) *
      assign_inv(sg, st_lock) * store_prio_lookup_table *
      store_zombie_queue(st_lock.os_tasks.task_desc_map, sg.os_zombie_head, st_lock.zombie_queue) *
      data_at(sg.os_recycler_slot, int, role_id(st_lock.os_recycle)) *
      IntArray::full(sg.os_idle_array, CORE_COUNT, map(role_id, st_lock.os_idle)) *
      mutex_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), sg.os_mutex_stable, st_lock.os_mutexes) *
      msgqueue_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), os_msgqueue_stable(sg), os_msgqueues(st_lock)) *
      event_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), sg.os_event_stable, st_lock.os_events) *
      isrmanager_inv(sg.os_isr_stable, st_lock.os_isr) * exstatus_inv(sg, st_lock) *
      store_idmanager(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_link(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_add(semaphore_manager(st_lock.os_semaphores), id), id, &sem->id), &k_sem_id_manager) *
      store_dll(store_semaphore(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map)), &k_sem_list, map(semaphore_link_node, st_lock.os_semaphores)) *
      data_at(&sem->value, unsigned short, val) * SemaphorePadding(sem) *
      undef_data_at(&sem->pend_list.node_prev) * undef_data_at(&sem->pend_list.node_next) *
      NodeZero(&sem->link)
    */

    InitDoubleLinkList(&sem->pend_list)
;
    /* Pack the newly initialized payload for VRTOS's complete-DLL interface. */

/*@ Assert exists (saved_lock : Z), lock == saved_lock &&
      val == val@pre && 0 <= val && val <= 65535 &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      Crtos_RTrans(before, st_lock) && current_task_running(st_lock) &&
      safeExec(LastSeen(before), abs_semaphore_create(sg, val), X) && 0 <= id && id < 128 &&
      idmanager_min_free_id(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(st_lock.os_semaphores), id) &&
      os_world_wf(sg, st_lock) && semaphore_context(sg.os_semaphore_stable) &&
      !(In(sem, map(semaphore_addr, st_lock.os_semaphores))) &&
      InsideCritical(sg, st_lock) *
      task_inv(sg, st_lock) * tick_inv(sg, st_lock) * delay_inv(sg, st_lock) *
      assign_inv(sg, st_lock) * store_prio_lookup_table *
      store_zombie_queue(st_lock.os_tasks.task_desc_map, sg.os_zombie_head, st_lock.zombie_queue) *
      data_at(sg.os_recycler_slot, int, role_id(st_lock.os_recycle)) *
      IntArray::full(sg.os_idle_array, CORE_COUNT, map(role_id, st_lock.os_idle)) *
      mutex_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), sg.os_mutex_stable, st_lock.os_mutexes) *
      msgqueue_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), os_msgqueue_stable(sg), os_msgqueues(st_lock)) *
      event_inv(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), sg.os_event_stable, st_lock.os_events) *
      isrmanager_inv(sg.os_isr_stable, st_lock.os_isr) * exstatus_inv(sg, st_lock) *
      store_idmanager(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_link(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_add(semaphore_manager(st_lock.os_semaphores), id), id, &sem->id), &k_sem_id_manager) *
      store_dll(store_semaphore(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map)), &k_sem_list, map(semaphore_link_node, st_lock.os_semaphores)) *
      store_semaphore(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map), &sem->link, semaphore_created(sem, id, val)) *
      occupy_dll_node(&sem->link)
    */

    DoubleLinkListInsertNodeAfter(&k_sem_list, &sem->link)

/*@ where (dispatch_case)
              storeA = store_semaphore(pure_suspend_sched_link(st_lock.os_tasks.task_desc_map)),
              nodes = map(semaphore_link_node, st_lock.os_semaphores),
              a = semaphore_created(sem, id, val), head = &k_sem_list;
              A = SemaphoreAbs */
;
    /* Restore the complete invariant for the newly published abstract object. */

/*@ Assert exists (saved_lock : Z), lock == saved_lock &&
      val == val@pre && 0 <= val && val <= 65535 &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      Crtos_RTrans(before, st_lock) && current_task_running(st_lock) &&
      safeExec(LastSeen(before), abs_semaphore_create(sg, val), X) && 0 <= id && id < 128 &&
      idmanager_min_free_id(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(st_lock.os_semaphores), id) &&
      !(In(sem, map(semaphore_addr, st_lock.os_semaphores))) &&
      Crtos_GTrans(st_lock, replace_semaphores(semaphore_publish(sem, id, val, st_lock.os_semaphores), st_lock)) &&
      InsideCritical(sg, st_lock) * os_inv(sg, replace_semaphores(semaphore_publish(sem, id, val, st_lock.os_semaphores), st_lock))
    */


CriticalAreaUnLock(lock);


    return id;
}
