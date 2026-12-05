/* IC verification slice of _SemaphoreCreate; paired with _SemaphoreCreateOC.c.
 * Caller holds the critical region; nested lock/unlock operations follow the source-processing rule.
 */
#include "crtos_constants.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.common.AllocationAddress */
/*@ Extern Coq (valid_malloc_addr : Z -> Z -> Prop) */
/* Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c; SHA-256 dafd02bf7c6fa5a7324c6e0f824d9a1ddc1544c43f9e71aabeb902d832f30ab8.
 * Selected 32-bit non-SMP config: KERNEL_STATIC_OBJECTS and KERNEL_DEFER_IPC_SCHED undefined. */
#include "dataqueue.h"
#include "dataqueue_semaphore_logic.h"

/*@ Extern Coq (SemaphoreStable :: *) (SemaphoreAbs :: *) */
/*@ Extern Coq SemaphoreState := list SemaphoreAbs */
/*@ Extern Coq
 (os_semaphores : VarGlobalState -> SemaphoreState)
 (os_semaphore_stable : StableGlobalState -> SemaphoreStable)
 (semaphore_manager_stable : SemaphoreStable -> StableIdmanager)
 (semaphore_manager : SemaphoreState -> VarIdmanager)
 (dataqueue_inv : SemaphoreState -> DataqueueState -> Assertion)
*/
/*@ Extern Coq Record VarGlobalState {
  os_semaphores: SemaphoreState;
} */
/*@ Extern Coq Record StableGlobalState {
  os_semaphore_stable: SemaphoreStable;
} */
/*@ Extern Coq Record SemaphoreStable {
  semaphore_manager_stable: StableIdmanager;
} */
/* Existing semantic interfaces used only to expose call-site resources. */
/*@ Extern Coq
      (TaskState :: *)
      (TaskDescriptorAbs :: *)
      (ServiceSlotAbs :: *)
      (ZombieQueueAbs :: *)
      (MutexStable :: *)
      (MutexState :: *)
      (EventStable :: *)
      (EventState :: *)
      (IsrStable :: *)
      (IsrAbs :: *)
*/
/*@ Extern Coq
      (os_world_wf : StableGlobalState -> VarGlobalState -> Prop)
      (semaphore_context : SemaphoreStable -> Prop)
      (os_tasks : VarGlobalState -> TaskState)
      (task_desc_map : TaskState -> Z -> option TaskDescriptorAbs)
      (pure_suspend_sched_link : (Z -> option TaskDescriptorAbs) -> Z -> Z -> Assertion)
      (os_zombie_head : StableGlobalState -> Z)
      (zombie_queue : VarGlobalState -> ZombieQueueAbs)
      (os_recycler_slot : StableGlobalState -> Z)
      (os_recycle : VarGlobalState -> ServiceSlotAbs)
      (service_id : ServiceSlotAbs -> Z)
      (os_idle_array : StableGlobalState -> Z)
      (os_idle : VarGlobalState -> list ServiceSlotAbs)
      (CORE_COUNT : Z)
      (os_mutex_stable : StableGlobalState -> MutexStable)
      (os_mutexes : VarGlobalState -> MutexState)
      (os_event_stable : StableGlobalState -> EventStable)
      (os_events : VarGlobalState -> EventState)
      (os_isr_stable : StableGlobalState -> IsrStable)
      (os_isr : VarGlobalState -> IsrAbs)
      (store_prio_lookup_table : Assertion)
      (store_zombie_queue : (Z -> option TaskDescriptorAbs) -> Z -> ZombieQueueAbs -> Assertion)
      (mutex_inv : (Z -> Z -> Assertion) -> MutexStable -> MutexState -> Assertion)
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
  os_recycle: ServiceSlotAbs;
  os_idle: list ServiceSlotAbs;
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
/*@ Extern Coq Record ServiceSlotAbs {
  service_id: Z;
} */
/*@ Extern Coq Record SemaphoreAbs {
  semaphore_addr: Z;
} */

/* General IC creation; dataqueue uses a named derived interface. */

/* KERNEL_MALLOC exact macro target; basic allocation contract, no zero-size guarantee. */
void *x_malloc(x_size_t size)
/*@ dataqueue_ic_import
    Require 0 <= size && size <= UINT_MAX && emp
    Ensure exists allocated, __return == allocated &&
      ((allocated == 0 && emp) ||
       (valid_malloc_addr(allocated, size) &&
        CharArray::undef_full(allocated, size)))
 */;
/* C standard-library model; owns all bytes, including struct padding. */
void *memset(void *s, int c, size_t n)
/*@ dataqueue_ic_import
    Require 0 <= c && c <= 127 && CharArray::undef_full(s, n)
    Ensure __return == s && CharArray::full(s, n, repeat_Z(c, n))
*/;
/* KERNEL_FREE exact macro target; entire original allocation is returned. */
void x_free(void *p)
/*@ dataqueue_ic_import
    With n
    Require p != 0 && 0 < n && CharArray::undef_full(p, n)
    Ensure emp
*/;
/* reused-spec: /home/xinra/vrtos/annotated_C/src/headers/id_module_spec.h; IdInsertObj.
 * Source SHA-256: 18471aa301c6f43685aa5ad9f8e3500a16b36065b791d216be365da4f624f342.
 * Contract imported with the current predicate names; body/proof status is not
 * a reason to add a local implementation target. See .docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md. */
int IdInsertObj(struct IdManager *manager, struct IdNode *idnode)
/*@ dataqueue_ic_import
    With (sm: StableIdmanager) (m: VarIdmanager)
    Require store_idmanager(sm, m, manager) *
            store_idnode_insert_ready(idnode)
    Ensure (__return == -KERROR &&
            store_idmanager(sm, m, manager) *
            store_idnode_insert_ready(idnode))
           ||
           (idmanager_min_free_id(sm, m, __return) &&
            store_idmanager(sm,
              idmanager_link(sm, idmanager_add(m, __return), __return, idnode),
              manager))
*/;

/* reused-spec: annotated_C/src/kernel/list/InitDoubleLinkList.c; InitDoubleLinkList.
 * Source SHA-256: 773d1d5b00d9072336041b088154b3449e6a978165917abfe9f2cc88916ecd49.
 * Contract imported with the current predicate names; body/proof status is not
 * a reason to add a local implementation target. See .docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md. */
void InitDoubleLinkList(DoubleLinklistType *linklist_head)
/*@ dataqueue_ic_import
    Require
      undef_data_at(&(linklist_head->node_prev)) *
      undef_data_at(&(linklist_head->node_next))
    Ensure
      linklist_head != 0 && store_node_self_linked(linklist_head)
*/;

/* reused-spec: annotated_C/src/kernel/list/DoubleLinkListInsertNodeAfter.c; DoubleLinkListInsertNodeAfter.
 * Source SHA-256: 9b27c23929a553aacb58221941b18f37ac08b5e8433cbe2a68c398da9eab6a81.
 * Contract imported with the current predicate names; body/proof status is not
 * a reason to add a local implementation target. See .docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md. */
void DoubleLinkListInsertNodeAfter(DoubleLinklistType *linklist, DoubleLinklistType *linklist_node)
/*@ dataqueue_ic_dispatch_case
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

int32 _SemaphoreCreate(uint16 val)
/*@ general_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require os_inv(sg, before)
    Ensure ((__return == -NOMEMORY) || (0 <= __return && __return < 128)) &&
      (exists after,
        semaphore_create_ic_effect(sg, val, before, __return, after) &&
        os_inv(sg, after))
*/
/*@ dataqueue_ic <= general_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require os_inv(sg, before)
    Ensure ((__return == -NOMEMORY) || (0 <= __return && __return < 128)) &&
      (exists after,
        semaphore_create_ic_effect(sg, val, before, __return, after) &&
        os_inv(sg, after))
*/
{

    int32 id = 0;
    x_base lock = 0;
    struct Semaphore *sem = (0);

    sem = (struct Semaphore *)x_malloc(32)
/*@ where (dataqueue_ic_import) */
;
    if (sem == (0))
        return -5;

    memset(sem, 0, 32)
/*@ where (dataqueue_ic_import) */
;
    /* Convert the complete zero byte array, retaining embedded-node validity. */

    /* Expose the frozen ID interface while framing the complete payload. */

/*@ Assert lock == 0 && id == 0 &&
      val == val@pre &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      os_world_wf(sg, before) && semaphore_context(sg.os_semaphore_stable) &&
      !(In(sem, map(semaphore_addr, before.os_semaphores))) &&
      dataqueue_inv(before.os_semaphores, before.os_dataqueues) *
      task_inv(sg, before) * tick_inv(sg, before) * delay_inv(sg, before) *
      assign_inv(sg, before) * store_prio_lookup_table *
      store_zombie_queue(before.os_tasks.task_desc_map, sg.os_zombie_head, before.zombie_queue) *
      data_at(sg.os_recycler_slot, int, before.os_recycle.service_id) *
      IntArray::full(sg.os_idle_array, CORE_COUNT, map(service_id, before.os_idle)) *
      mutex_inv(pure_suspend_sched_link(before.os_tasks.task_desc_map), sg.os_mutex_stable, before.os_mutexes) *
      event_inv(pure_suspend_sched_link(before.os_tasks.task_desc_map), sg.os_event_stable, before.os_events) *
      isrmanager_inv(sg.os_isr_stable, before.os_isr) * exstatus_inv(sg, before) *
      store_idmanager(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(before.os_semaphores), &k_sem_id_manager) *
      store_dll(store_semaphore(pure_suspend_sched_link(before.os_tasks.task_desc_map)), &k_sem_list, map(semaphore_link_node, before.os_semaphores)) *
      store_idnode_insert_ready(&sem->id) * data_at(&sem->value, unsigned short, 0) *
      NodeZero(&sem->pend_list) * NodeZero(&sem->link) * SemaphorePadding(sem)
    */

    id = IdInsertObj(&k_sem_id_manager, &sem->id)
/*@ where (dataqueue_ic_import) */
;
    if (id < 0) {
        /* The ID API returns unknown-owned fields, sufficient for full reclamation. */

/*@ Assert val == val@pre && lock == 0 && id == -KERROR && sem != 0 &&
      os_inv(sg, before) * CharArray::undef_full(sem, 32)
*/

        x_free(sem)
/*@ where (dataqueue_ic_import) */
;

        return -5;
    }
    sem->value = val;

    /* Expose exactly the pending-list fields overwritten by initialization. */

/*@ Assert lock == 0 && 0 <= id && id < 128 &&
      val == val@pre &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      idmanager_min_free_id(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(before.os_semaphores), id) &&
      os_world_wf(sg, before) && semaphore_context(sg.os_semaphore_stable) &&
      !(In(sem, map(semaphore_addr, before.os_semaphores))) &&
      dataqueue_inv(before.os_semaphores, before.os_dataqueues) *
      task_inv(sg, before) * tick_inv(sg, before) * delay_inv(sg, before) *
      assign_inv(sg, before) * store_prio_lookup_table *
      store_zombie_queue(before.os_tasks.task_desc_map, sg.os_zombie_head, before.zombie_queue) *
      data_at(sg.os_recycler_slot, int, before.os_recycle.service_id) *
      IntArray::full(sg.os_idle_array, CORE_COUNT, map(service_id, before.os_idle)) *
      mutex_inv(pure_suspend_sched_link(before.os_tasks.task_desc_map), sg.os_mutex_stable, before.os_mutexes) *
      event_inv(pure_suspend_sched_link(before.os_tasks.task_desc_map), sg.os_event_stable, before.os_events) *
      isrmanager_inv(sg.os_isr_stable, before.os_isr) * exstatus_inv(sg, before) *
      store_idmanager(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_link(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_add(semaphore_manager(before.os_semaphores), id), id, &sem->id), &k_sem_id_manager) *
      store_dll(store_semaphore(pure_suspend_sched_link(before.os_tasks.task_desc_map)), &k_sem_list, map(semaphore_link_node, before.os_semaphores)) *
      data_at(&sem->value, unsigned short, val) * SemaphorePadding(sem) *
      undef_data_at(&sem->pend_list.node_prev) * undef_data_at(&sem->pend_list.node_next) *
      NodeZero(&sem->link)
    */

    InitDoubleLinkList(&sem->pend_list)
/*@ where (dataqueue_ic_import) */
;
    /* Pack the newly initialized payload for VRTOS's complete-DLL interface. */

/*@ Assert lock == 0 && 0 <= id && id < 128 &&
      val == val@pre &&
      sem != 0 && addr_aligned(sem, 4) &&
      &sem->pend_list != 0 && &sem->link != 0 &&
      idmanager_min_free_id(sg.os_semaphore_stable.semaphore_manager_stable, semaphore_manager(before.os_semaphores), id) &&
      os_world_wf(sg, before) && semaphore_context(sg.os_semaphore_stable) &&
      !(In(sem, map(semaphore_addr, before.os_semaphores))) &&
      dataqueue_inv(before.os_semaphores, before.os_dataqueues) *
      task_inv(sg, before) * tick_inv(sg, before) * delay_inv(sg, before) *
      assign_inv(sg, before) * store_prio_lookup_table *
      store_zombie_queue(before.os_tasks.task_desc_map, sg.os_zombie_head, before.zombie_queue) *
      data_at(sg.os_recycler_slot, int, before.os_recycle.service_id) *
      IntArray::full(sg.os_idle_array, CORE_COUNT, map(service_id, before.os_idle)) *
      mutex_inv(pure_suspend_sched_link(before.os_tasks.task_desc_map), sg.os_mutex_stable, before.os_mutexes) *
      event_inv(pure_suspend_sched_link(before.os_tasks.task_desc_map), sg.os_event_stable, before.os_events) *
      isrmanager_inv(sg.os_isr_stable, before.os_isr) * exstatus_inv(sg, before) *
      store_idmanager(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_link(sg.os_semaphore_stable.semaphore_manager_stable, idmanager_add(semaphore_manager(before.os_semaphores), id), id, &sem->id), &k_sem_id_manager) *
      store_dll(store_semaphore(pure_suspend_sched_link(before.os_tasks.task_desc_map)), &k_sem_list, map(semaphore_link_node, before.os_semaphores)) *
      store_semaphore(pure_suspend_sched_link(before.os_tasks.task_desc_map), &sem->link, semaphore_created(sem, id, val)) *
      occupy_dll_node(&sem->link)
    */

    DoubleLinkListInsertNodeAfter(&k_sem_list, &sem->link)

/*@ where (dataqueue_ic_dispatch_case) {A = SemaphoreAbs}
              storeA = store_semaphore(pure_suspend_sched_link(before.os_tasks.task_desc_map)),
              nodes = map(semaphore_link_node, before.os_semaphores),
              a = semaphore_created(sem, id, val), head = &k_sem_list */
;
    /* Restore the complete invariant for the newly published abstract object. */

    return id;
}
