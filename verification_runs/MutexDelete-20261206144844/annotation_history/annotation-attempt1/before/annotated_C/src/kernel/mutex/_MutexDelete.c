#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_delete_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.VC.mutex.MutexDelete220_lib */
/*@ Extern Coq (MutexStable :: *) */
/*@ Extern Coq (mutex_delete_after_resume : StableGlobalState -> addr -> program (VarGlobalState -> Prop) unit)
 (wand : Assertion -> Assertion -> Assertion)
 (mutex_id : MutexAbs -> Z) (mutex_addr : MutexAbs -> addr)
 (NoDup : {A} -> list A -> Prop)
 (mutex_context : MutexStable -> Prop)
 (mutex_manager : MutexState -> VarIdmanager)
 (mutex_create_frame : StableGlobalState -> VarGlobalState -> Assertion)
 (pure_suspend_sched_link : (addr -> option TaskDescriptorAbs) -> addr -> addr -> Assertion)
 (store_mutex : (addr -> addr -> Assertion) -> addr -> MutexAbs -> Assertion)
 (mutex_link_node : MutexAbs -> DL_Node MutexAbs)
 (map : {A} {B} -> (A -> B) -> list A -> list B)
 */
/*@ Extern Coq Record StableGlobalState { os_mutex_stable : MutexStable; } */
/*@ Extern Coq Record MutexStable { mutex_manager_stable : StableIdmanager; } */
/*@ Extern Coq Record MutexAbs { mutex_addr : addr; mutex_id : Z; mutex_pending_addrs : list addr; } */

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
    /*@ NULL_PTR == 0 by local */
    x_base lock = 0;
    /* NULL_PARAM_CHECK: diagnostic/test counter omitted by source-processing rule. */
    if (mutex == NONE)
        return;
    /*@ Assert exists (Y : Z -> (VarGlobalState -> Prop) -> Prop),
      mutex == mutex@pre && mutex != NULL_PTR && lock == 0 &&
      safeExec(LastSeen(before), abs_linklist_resume_all(sg, mutex), Y) &&
      (forall (seen : VarGlobalState) (rc : Z),
        safeExec(LastSeen(seen), return(rc), Y) =>
        safeExec(LastSeen(seen), mutex_delete_after_resume(sg, mutex), X)) &&
      OutsideCritical(sg, before) $ (nonnull_oc) */
    /*@ Given Y $ (nonnull_oc) */
    LinklistResumeAll(&mutex->pend_list) /*@ where (mutex_waiters_oc) sg = sg, before = before, p = mutex, X = Y $ (nonnull_oc) */;
    /*@ Assert exists (seen : VarGlobalState),
      mutex == mutex@pre && mutex != NULL_PTR && lock == 0 &&
      safeExec(LastSeen(seen), mutex_delete_after_resume(sg, mutex), X) &&
      OutsideCritical(sg, seen) $ (nonnull_oc) */
    /*@ Given seen $ (nonnull_oc) */
    lock = CriticalAreaLock() /*@ where (ordinary) sg = sg, before = seen $ (nonnull_oc) */;
    /*@ Assert exists (held : VarGlobalState) (original : MutexAbs) (prefix suffix : list MutexAbs) saved,
      mutex == mutex@pre && mutex != NULL_PTR && lock == saved &&
      Crtos_RTrans(seen, held) && current_task_running(held) &&
      held.os_mutexes == app(prefix, cons(original, suffix)) &&
      mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) &&
      original.mutex_addr == mutex && original.mutex_pending_addrs == nil &&
      safeExec(LastSeen(seen), mutex_delete_after_resume(sg, mutex), X) &&
      InsideCritical(sg, held) * os_inv(sg, held) $ (nonnull_oc) */
    /*@ Given held original prefix suffix saved $ (nonnull_oc) */
    /*@ os_inv(sg, held) && held.os_mutexes == app(prefix, cons(original, suffix)) && original.mutex_addr == mutex
      which implies mutex == original.mutex_addr &&
      mutex_context(sg.os_mutex_stable) &&
      NoDup(map(mutex_id, held.os_mutexes)) && NoDup(map(mutex_addr, held.os_mutexes)) &&
      idmanager_query(mutex_manager(held.os_mutexes), original.mutex_id) == true &&
      store_ushort(field_addr(field_addr(original.mutex_addr, struct Mutex, id), struct IdNode, id), original.mutex_id) *
      wand(store_ushort(field_addr(field_addr(original.mutex_addr, struct Mutex, id), struct IdNode, id), original.mutex_id),
        store_idmanager(sg.os_mutex_stable.mutex_manager_stable, mutex_manager(held.os_mutexes), &k_mutex_id_manager)) *
      mutex_create_frame(sg, held) *
      store_dll(store_mutex(pure_suspend_sched_link(held.os_tasks.task_desc_map)), &k_mutex_list,
        app(map(mutex_link_node, prefix), cons(Build_DL_Node(original, &mutex->link), map(mutex_link_node, suffix)))) $ (nonnull_oc) */
    /* Slice adaptation: read the non-volatile uint16 argument once, in the
       same critical section, before restoring the manager resource. */
    uint16 delete_mutex_id = mutex->id.id;
    /*@ store_ushort(field_addr(field_addr(original.mutex_addr, struct Mutex, id), struct IdNode, id), original.mutex_id) *
      wand(store_ushort(field_addr(field_addr(original.mutex_addr, struct Mutex, id), struct IdNode, id), original.mutex_id),
        store_idmanager(sg.os_mutex_stable.mutex_manager_stable, mutex_manager(held.os_mutexes), &k_mutex_id_manager))
      which implies
      store_idmanager(sg.os_mutex_stable.mutex_manager_stable, mutex_manager(held.os_mutexes), &k_mutex_id_manager) $ (nonnull_oc) */
    IdRemoveObj(&k_mutex_id_manager, delete_mutex_id) /*@ where (low_level_spec) sm = sg.os_mutex_stable.mutex_manager_stable, m = mutex_manager(held.os_mutexes) $ (nonnull_oc) */;
    DoubleLinkListRmNode(&(mutex->link)) /*@ where (remove_member) {A = MutexAbs}
      storeA = store_mutex(pure_suspend_sched_link(held.os_tasks.task_desc_map)),
      head = &k_mutex_list, a = original,
      prefix = map(mutex_link_node, prefix), suffix = map(mutex_link_node, suffix) $ (nonnull_oc) */;
    /*@ Assert exists (after : VarGlobalState),
      mutex == mutex@pre && mutex != NULL_PTR && lock == saved &&
      delete_mutex_id == original.mutex_id &&
      safeExec(LastSeen(after), return(tt), X) && Crtos_GTrans(held, after) &&
      InsideCritical(sg, held) * os_inv(sg, after) * MutexRaw(mutex) $ (nonnull_oc) */
    /*@ Given after $ (nonnull_oc) */
    CriticalAreaUnLock(lock) /*@ where (ordinary) sg = sg, before = held, after = after $ (nonnull_oc) */;
    x_free(mutex) /*@ where (mutex_object) $ (nonnull_oc) */;
}

