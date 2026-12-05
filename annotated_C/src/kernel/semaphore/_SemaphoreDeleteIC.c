/* IC verification slice of _SemaphoreDelete; paired with _SemaphoreDeleteOC.c.
 * Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c;
 * SHA-256 dafd02bf7c6fa5a7324c6e0f824d9a1ddc1544c43f9e71aabeb902d832f30ab8.
 * Non-SMP ILP32; KERNEL_STATIC_OBJECTS and KERNEL_DEFER_IPC_SCHED undefined.
 * General spec covers invalid/missing IDs and empty/nonempty waiting lists.
 * Nested lock/unlock and the nested empty-critical scheduling model are
 * eliminated under the existing source-processing rules. OC retains them.
 */
#include "crtos_constants.h"
#include "m_semaphore.h"
#include "semaphore_delete_logic.h"

/* reused-spec: annotated_C/src/kernel/id/IdGetObj.c; IdGetObj.
 * Source SHA-256: 6f5447b61e00e565c578815331e1b9c4d777a6b70e17f6a653a73dc6f9349cae.
 * Contract imported with the current predicate names; body/proof status is not
 * a reason to add a local implementation target. See .docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md. */
struct IdNode *IdGetObj(struct IdManager *manager, uint16 id)
/*@ dataqueue_ic_import
    With (sm: StableIdmanager) (m: VarIdmanager)
    Require 0 <= id && id < 65536 && store_idmanager(sm, m, manager)
    Ensure (manager == 0 &&
            __return == NULL_PTR &&
            store_idmanager(sm, m, manager))
           ||
           (manager != 0 &&
            __return == NULL_PTR &&
            idmanager_query(m, id) == false &&
            store_idmanager(sm, m, manager))
           ||
           (manager != 0 &&
            __return != 0 &&
            idmanager_query(m, id) == true &&
            store_idmanager_found(sm, m, manager, __return, id))
*/;

/* TrustBase CONTAINER_OF model: exact embedding, no dereference permission. */
struct Semaphore *CONTAINER_OF_SEMAPHORE_ID(struct IdNode *id_ptr)
/*@ dataqueue_ic_import
    With (sem_ptr : Z)
    Require id_ptr == field_addr(sem_ptr, struct Semaphore, id) && emp
    Ensure __return == sem_ptr && id_ptr == &(__return->id) && emp
*/;

/* reused-spec: annotated_C/src/kernel/list/IsDoubleLinkListEmpty.c; IsDoubleLinkListEmpty.
 * Source SHA-256: 4b22b601357f81ec24f89cdcfd28a186b27fc7d9db2c7930811c5cc9b14ef1ca.
 * Contract imported with the current predicate names; body/proof status is not
 * a reason to add a local implementation target. See .docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md. */
int IsDoubleLinkListEmpty(const DoubleLinklistType *linklist)
/*@ dataqueue_ic_dll
    With {A} (storeA : Z -> A -> Assertion)
             (nodes : list(DL_Node A))
    Require
      store_dll(storeA, linklist, nodes)
    Ensure
      ((__return == 1 && nodes == nil) ||
       (__return == 0 && nodes != nil)) &&
      store_dll(storeA, linklist, nodes)
 */;

/* reused-spec: LinklistResumeAll.c / semaphore_waiters; full pending-list effect. */
x_err_t LinklistResumeAll(DoubleLinklistType *list)
/*@ semaphore_waiters
    With (sg : StableGlobalState) (before : VarGlobalState)
         (sem : Z) (waiting : list Z)
    Require list == semaphore_pending_head(sem) &&
      semaphore_pending_nodes(sem, before, map(sched_link_node, waiting)) && os_inv(sg, before)
    Ensure __return == KOK && exists after,
      semaphore_resume_all_effect(sem, waiting, before, after) &&
      semaphore_pending_nodes(sem, after, nil) && os_inv(sg, after)
*/;

/* reused-spec: annotated_C/src/kernel/id/IdRemoveObj.c; IdRemoveObj / low_level_spec.
 * Source SHA-256: 5694b0d103788e448d12bb48a1090312f54e0760c2fc09bf6c576e5104a49bf7.
 * Contract imported with the current predicate names; body/proof status is not
 * a reason to add a local implementation target. See .docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md. */
void IdRemoveObj(struct IdManager *manager, uint16 id)
/*@ dataqueue_ic_low_level_spec
    With (sm: StableIdmanager) (m: VarIdmanager)
    Require manager != 0 &&
            0 <= id && id < 65536 &&
            store_idmanager(sm, m, manager)
    Ensure (idmanager_query(m, id) == false &&
            store_idmanager(sm, m, manager))
           ||
           (exists idnode,
              idmanager_query(m, id) == true &&
              idmanager_contains(sm, m, id, idnode) &&
              idnode != 0 &&
              field_addr(idnode, struct IdNode, link) != 0 &&
              store_idmanager(sm, idmanager_remove(sm, m, id), manager) *
              store(field_addr(idnode, struct IdNode, id), unsigned short, 65535) *
              store(field_addr(field_addr(idnode, struct IdNode, link), struct SysDoubleLinklistNode, node_prev), void *, field_addr(idnode, struct IdNode, link)) *
              store(field_addr(field_addr(idnode, struct IdNode, link), struct SysDoubleLinklistNode, node_next), void *, field_addr(idnode, struct IdNode, link)))
*/;

/* reused-spec: annotated_C/src/headers/m_double_linklist.h; DoubleLinkListRmNode / remove_member.
 * Source SHA-256: 8e67a7da9673c31ca64c330eac42066d37ef2c6257c7323792659a6580435a40.
 * Contract imported with the current predicate names; body/proof status is not
 * a reason to add a local implementation target. See .docs/Report/dataqueue/2026-11-16-InitDataqueue-DataqueuePeak/design.md. */
void DoubleLinkListRmNode(DoubleLinklistType *linklist_node)
/*@ dataqueue_ic_remove_member
    With {A} (storeA: addr -> A -> Assertion)
             (head: addr) (a: A)
             (prefix: list(DL_Node A))
             (suffix: list(DL_Node A))
    Require store_dll(storeA, head,
              app(prefix, cons(Build_DL_Node(a, linklist_node), suffix)))
    Ensure store_dll(storeA, head, app(prefix, suffix)) *
           storeA(linklist_node, a) *
           store_node_self_linked(linklist_node)
*/;

/* KERNEL_FREE exact macro target; entire original allocation is returned. */
void x_free(void *p)
/*@ dataqueue_ic_import
    With n
    Require p != 0 && 0 < n && CharArray::undef_full(p, n)
    Ensure emp
*/;


void _SemaphoreDelete(int32 id)
/*@ general_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require semaphore_delete_unreferenced(id, before) && os_inv(sg, before)
    Ensure exists after,
      semaphore_delete_general_ic_effect(id, before, after) && os_inv(sg, after)
*/
/*@ dataqueue_ic <= general_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require semaphore_delete_unreferenced(id, before) && os_inv(sg, before)
    Ensure exists after,
      semaphore_delete_general_ic_effect(id, before, after) && os_inv(sg, after)
*/
{
    int resched = 0;
    x_base lock = 0;
    struct Semaphore *sem = NONE;
    struct IdNode *idnode = NONE;

    /* SemIdInvalid: retain both early-return paths. */
    if (id < 0 || id > 65535)
        return;

    /* Nested CriticalAreaLock/UnLock removed for this IC slice. */
    idnode = IdGetObj(&k_sem_id_manager, id) /*@ where (dataqueue_ic_import) */;
    if (idnode == NONE)
        return;
    sem = CONTAINER_OF_SEMAPHORE_ID(idnode) /*@ where (dataqueue_ic_import) */;
    if (!IsDoubleLinkListEmpty(&sem->pend_list) /*@ where (dataqueue_ic_dll) {A = Z} */) {
        resched = 1;
        LinklistResumeAll(&sem->pend_list) /*@ where (semaphore_waiters) */;
    }
    uint16 delete_sem_id = sem->id.id;
    IdRemoveObj(&k_sem_id_manager, delete_sem_id) /*@ where (dataqueue_ic_low_level_spec) */;
    DoubleLinkListRmNode(&sem->link) /*@ where (dataqueue_ic_remove_member) {A = SemaphoreAbs} */;
    x_free(sem) /*@ where (dataqueue_ic_import) */;

    if (resched) {
        /* DO_KTASK_ASSIGN_ON_WAKE -> empty critical section model.
         * Its lock/unlock are nested in the caller's critical region, so
         * the IC source-processing rule removes both. No rely step here.
         * This is a verification adaptation, not a scheduler-body proof. */
        ;
    }
}
