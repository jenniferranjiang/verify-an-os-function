#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_obtain_logic.h"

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

/* Reused-spec: root annotated_C/src/kernel/id/IdGetObj.c, current revision
 * recorded in .docs/Report/mutex/2026-12-02-Latest-ReleaseAll/. The uint16 conversion is retained at the call. */
struct IdNode *IdGetObj(struct IdManager *manager, uint16 id)
/*@ With (sm: StableIdmanager) (m: VarIdmanager)
    Require 0 <= id && id < 65536 && store_idmanager(sm, m, manager)
    Ensure (manager == 0 && __return == NULL_PTR && store_idmanager(sm, m, manager))
      || (manager != 0 && __return == NULL_PTR && idmanager_query(m, id) == false &&
          store_idmanager(sm, m, manager))
      || (manager != 0 && __return != 0 && idmanager_query(m, id) == true &&
          store_idmanager_found(sm, m, manager, __return, id))
 */;
/* TrustBase CONTAINER_OF model, Mutex.id offset 0. */
struct Mutex *CONTAINER_OF_MUTEX_ID(struct IdNode *idnode)
/*@ With (p : addr)
    Require idnode == p && addr_aligned(p, ALIGN_SIZE) && emp
    Ensure __return == p && idnode == &(__return->id) &&
      addr_aligned(__return, ALIGN_SIZE)
 */;
int32 _MutexObtain(struct Mutex *mutex, int32 msec)
/*@ nonnull_oc
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require mutex != NULL_PTR && safeExec(LastSeen(before), abs_mutex_obtain(sg, mutex, msec), X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(__return), X) && OutsideCritical(sg, after)
 */
/*@ null
    Require mutex == NULL_PTR && emp
    Ensure __return == -INVALID && emp
 */
;

/* Source: crtoslatest 531ac18e2, kernel/thread/mutex.c:368-391. */
int32 KMutexObtain(int32 id, int32 msec)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_kmutex_obtain(sg, id, msec), X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(__return), X) && OutsideCritical(sg, after)
 */
{
    /* KDEBUG_IN_KTASK_CONTEXT only diagnoses; omitted without assuming its condition. */
    x_base lock = 0;
    struct Mutex *mutex = NONE;
    struct IdNode *idnode = NONE;
    if (id < 0)
        return -ERROR;
    lock = CriticalAreaLock();
    idnode = IdGetObj(&k_mutex_id_manager, id);
    if (idnode == NONE) {
        CriticalAreaUnLock(lock);
        return -ERROR;
    }
    mutex = CONTAINER_OF_MUTEX_ID(idnode);
    CriticalAreaUnLock(lock);
    /* Fixed static done.MutexObtain resolves to _MutexObtain; MutexDone is retained. */
    return _MutexObtain(mutex, msec) /*@ where (nonnull_oc) */;
}
