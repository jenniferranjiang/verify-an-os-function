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


/* Canonical: mutex/LinklistResumeAll.c; queue = ResumeMutex(p). */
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
 */;

/* Reused-spec: root annotated_C/src/kernel/id/IdRemoveObj.c, low_level_spec. */
void IdRemoveObj(struct IdManager *manager, uint16 id)
/*@ low_level_spec
    With (sm: StableIdmanager) (m: VarIdmanager)
    Require manager != 0 && 0 <= id && id < 65536 &&
      store_idmanager(sm, m, manager)
    Ensure (idmanager_query(m, id) == false && store_idmanager(sm, m, manager))
      || (exists idnode,
          idmanager_query(m, id) == true &&
          idmanager_contains(sm, m, id, idnode) &&
          idnode != 0 && field_addr(idnode, struct IdNode, link) != 0 &&
          store_idmanager(sm, idmanager_remove(sm, m, id), manager) *
          store(field_addr(idnode, struct IdNode, id), unsigned short, 65535) *
          store(field_addr(field_addr(idnode, struct IdNode, link), struct SysDoubleLinklistNode, node_prev), void *, field_addr(idnode, struct IdNode, link)) *
          store(field_addr(field_addr(idnode, struct IdNode, link), struct SysDoubleLinklistNode, node_next), void *, field_addr(idnode, struct IdNode, link)))
 */;
/* Reused-spec: root annotated_C/src/headers/m_double_linklist.h remove_member. */
void DoubleLinkListRmNode(DoubleLinklistType *linklist_node)
/*@ remove_member
    With {A} (storeA: addr -> A -> Assertion)
      (head: addr) (a: A) (prefix: list(DL_Node A)) (suffix: list(DL_Node A))
    Require store_dll(storeA, head,
      app(prefix, cons(Build_DL_Node(a, linklist_node), suffix)))
    Ensure store_dll(storeA, head, app(prefix, suffix)) *
      storeA(linklist_node, a) * store_node_self_linked(linklist_node)
 */;
/* TrustBase KERNEL_FREE(ptr) expands to x_free(ptr); same mutex_object API
 * as root kernel/mutex/_MutexCreate.c. MutexRaw covers all 36 bytes;
 * allocation-base provenance remains the existing allocator assumption. */
void x_free(void *ptr)
/*@ mutex_object Require MutexRaw(ptr) Ensure emp */;

/* Pointer-based API; non-null observation checks remain in the abstract program. */
void _MutexDelete(struct Mutex *mutex)
/*@ nonnull_oc
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require mutex != NULL_PTR &&
      safeExec(LastSeen(before), abs_mutex_delete(sg, mutex), X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(tt), X) &&
      OutsideCritical(sg, after)
 */
/*@ null
    Require mutex == NULL_PTR && emp
    Ensure emp
 */
{
    x_base lock = 0;
    /* NULL_PARAM_CHECK: diagnostic/test counter omitted by source-processing rule. */
    if (mutex == NONE)
        return;
    LinklistResumeAll(&mutex->pend_list) /*@ where (mutex_waiters_oc) p = mutex */;
    lock = CriticalAreaLock();
    IdRemoveObj(&k_mutex_id_manager, mutex->id.id) /*@ where (low_level_spec) */;
    DoubleLinkListRmNode(&(mutex->link)) /*@ where (remove_member) */;
    CriticalAreaUnLock(lock);
    x_free(mutex) /*@ where (mutex_object) */;
}

