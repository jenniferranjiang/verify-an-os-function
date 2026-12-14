#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_obtain_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.VC.mutex.MutexObtain_lib */
/*@ Extern Coq
  (mutex_obtain_get_post : StableGlobalState -> addr -> Z -> (Z -> (VarGlobalState -> Prop) -> Prop) -> addr -> (VarGlobalState -> Prop) -> Prop)
  (mutex_obtain_schedule_post : StableGlobalState -> addr -> addr -> (Z -> (VarGlobalState -> Prop) -> Prop) -> unit -> (VarGlobalState -> Prop) -> Prop)
  (mutex_obtain_after_get : StableGlobalState -> addr -> Z -> addr -> program (VarGlobalState -> Prop) Z)
  (mutex_obtain_after_schedule : StableGlobalState -> addr -> addr -> program (VarGlobalState -> Prop) Z)
  (mutex_obtain_after_observed : StableGlobalState -> addr -> addr -> Z -> program (VarGlobalState -> Prop) Z)
  (abs_mutex_read_status : StableGlobalState -> addr -> program (VarGlobalState -> Prop) Z)
  (mutex_wait_ticks : Z -> Z)
  (mutex_obtain_write : addr -> Z -> Z -> addr -> Z -> VarGlobalState -> VarGlobalState)
  (mutex_task_status : addr -> Z -> VarGlobalState -> VarGlobalState)
  (coq_prop : Prop -> Assertion)
  (andp : Assertion -> Assertion -> Assertion)
  (derivable1 : Assertion -> Assertion -> Prop)
  (delay_list_window : Z -> list(DL_Node TaskDelayAbs) -> Prop)
  (wand : Assertion -> Assertion -> Assertion)
  (sepcon : Assertion -> Assertion -> Assertion)
  (store_int : addr -> Z -> Assertion)
  (store_uchar : addr -> Z -> Assertion)
  (store_ushort : addr -> Z -> Assertion)
  (store_ptr : addr -> addr -> Assertion)
  (unsigned_last_nbits : Z -> Z -> Z)
 */
/*@ Extern Coq Record MutexAbs {
  mutex_addr: addr; mutex_value: Z; mutex_recursive_count: Z;
  mutex_holder: addr; mutex_original_priority: Z; mutex_pending_addrs: list addr;
} */
typedef uint32 x_ticks_t;
#define ETIMEOUT 2
#define WAITING_FOREVER (-1)

/* Existing task-context critical contract. Cached task validity is checked by
 * the abstract program, not inferred from a diagnostic macro or old snapshot. */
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
/* Canonical OC getter; it retains its own critical section. */
struct TaskDescriptor *GetKTaskDescriptor(void)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_get_ktask_descriptor, X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(__return), X) && OutsideCritical(sg, after)
 */;
x_ticks_t CalculateTickFromTimeMs(uint32 ms)
/*@ Require emp Ensure __return == tick_from_time_ms(ms) && emp */;

/* Canonical Mutex instance, kernel/pendlist/LinklistSuspend.c. */
x_err_t LinklistSuspend(DoubleLinklistType *list, struct TaskDescriptor *task, uint8 flag)
/*@ mutex_prio_ic <= mutex_ic
 With (sg : StableGlobalState) (before : VarGlobalState) (mutex : Z) (waiting : list Z)
 Require list == mutex_pending_head(mutex) && flag == 1 &&
   mutex_pending_nodes(mutex, before, map(sched_link_node, waiting)) &&
   task == before.os_assign.assignRunningTask && current_task_running(before) &&
   linklist_suspend_admissible(task, flag, before) && os_inv(sg, before)
 Ensure __return == KOK && exists after,
   linklist_mutex_suspend_prio(mutex, task, before, after) && os_inv(sg, after)
*/;
x_err_t LinklistSuspend(DoubleLinklistType *list, struct TaskDescriptor *task, uint8 flag)
/*@ mutex_ic
 With (sg : StableGlobalState) (before : VarGlobalState) (mutex : Z) (waiting : list Z)
 Require list == mutex_pending_head(mutex) &&
   mutex_pending_nodes(mutex, before, map(sched_link_node, waiting)) &&
   linklist_suspend_admissible(task, flag, before) && os_inv(sg, before)
 Ensure exists after, linklist_mutex_suspend_step(mutex, task, flag, before, __return, after) &&
   os_inv(sg, after)
*/;
/* Reused for_null_inactive contract from the canonical imported Delay API.
 * The pure null-or-inactive condition uses the same implication spelling as
 * the existing Semaphore caller; delay_inv already contains the tick window. */
x_err_t KTaskSetDelay(struct TaskDescriptor *task, x_ticks_t ticks)
/*@ for_null_inactive
    With (sg : StableGlobalState) (st_before : VarGlobalState) (desc : TaskDescriptorAbs)
    Require 0 <= ticks && ticks < KTICK_HALF_RANGE &&
      st_before.os_tasks.task_desc_map(task) == Some(desc) && os_global_context(sg) &&
      (desc.tdDelay != 0 => st_before.os_delays.delay_inactive_map(desc.tdDelay) != None) &&
      store_ptr(&(task->task_dync_sched_member.delay), desc.tdDelay) *
      delay_inv(sg, st_before) * tick_inv(sg, st_before)
    Ensure exists st_after delay_after,
      ktask_set_delay_step(task, desc, ticks, delay_after, st_before, __return, st_after) &&
      store_ptr(&(task->task_dync_sched_member.delay), delay_after) *
      delay_inv(sg, st_after) * tick_inv(sg, st_after)
 */
/*@ tick_out_of_bound
    Require ticks >= KTICK_HALF_RANGE && emp
    Ensure __return == -INVALID && emp
 */;
/* Reused registered SUSPEND specialization; function and derivation proofs
 * remain separate obligations, as for the existing LinklistResume callers. */
x_err_t KTaskWakeup(int32 id)
/*@ registered_suspended_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
      (task : Z) (desc : TaskDescriptorAbs)
    Require id < 65536 && get_task_with_idnode_success(sg, before, id, task) &&
      before.os_tasks.task_desc_map(task) == Some(desc) &&
      desc.tdSchedMember.tsmStat == TSK_SUSPEND && os_inv(sg, before)
    Ensure __return == KOK && exists after,
      ktask_wakeup_step(task, desc, before, after) && os_inv(sg, after)
 */;
void KTASK_ASSIGN(void)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_ktask_assign, X) && OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(tt), X) && OutsideCritical(sg, after)
 */;

/* Source: crtoslatest 531ac18e2 kernel/thread/mutex.c:_MutexObtain.
 * Diagnostic output/counting omitted. The two post-schedule exstatus reads
 * each get a minimal critical section under the existing OC adaptation rule.
 * Priority inheritance remains commented out exactly as in the source. */
int32 _MutexObtain(struct Mutex *mutex, int32 msec)
/*@ nonnull_oc
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require mutex != NULL_PTR &&
      safeExec(LastSeen(before), abs_mutex_obtain(sg, mutex, msec), X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(__return), X) && OutsideCritical(sg, after)
 */
/*@ null
    Require mutex == NULL_PTR && emp
    Ensure __return == -INVALID && emp
 */
{
    x_base lock = 0;
    int32 wait_time = 0;
    struct TaskDescriptor *task = NONE;
    int32 observed_status = 0;
    int32 returned_status = 0;
    /* NULL_PARAM_CHECK(mutex): diagnostic/test count only. */
    /*@ NULL_PTR == 0 by local */
    /*@ KOK == 0 by local */
    if (mutex == NONE) return -EINVALED;
    task = GetKTaskDescriptor() /*@ where (outside_critical) sg = sg, before = before,
      X = mutex_obtain_get_post(sg, mutex, msec, X) $ (nonnull_oc) nonnull_oc */;
    /*@ Assert exists (seen : VarGlobalState) (cached : addr),
      mutex == mutex@pre && mutex != NULL_PTR && msec == msec@pre &&
      task == cached && lock == 0 && wait_time == 0 && observed_status == 0 && returned_status == 0 &&
      safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && OutsideCritical(sg, seen) $ (nonnull_oc) nonnull_oc */
    /*@ Given seen cached $ (nonnull_oc) nonnull_oc */
    if (msec == 0) wait_time = 0;
    else if (WAITING_FOREVER == msec) wait_time = WAITING_FOREVER;
    else wait_time = CalculateTickFromTimeMs((uint32)msec);
    /*@ Assert mutex == mutex@pre && mutex != NULL_PTR && msec == msec@pre &&
      task == cached && lock == 0 && observed_status == 0 && returned_status == 0 &&
      wait_time == mutex_wait_ticks(msec) && -1 <= wait_time && wait_time < KTICK_HALF_RANGE &&
      safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && OutsideCritical(sg, seen) $ (nonnull_oc) nonnull_oc */
    lock = CriticalAreaLock();
    /*@ Assert exists (held : VarGlobalState) (original : MutexAbs) (desc : TaskDescriptorAbs) saved,
      mutex == mutex@pre && mutex != NULL_PTR && msec == msec@pre && lock == saved && observed_status == 0 && returned_status == 0 &&
      wait_time == mutex_wait_ticks(msec) && -1 <= wait_time && wait_time < KTICK_HALF_RANGE &&
      mutex == original.mutex_addr && task == cached && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && held.os_tasks.task_desc_map(cached) == Some(desc) &&
      Crtos_RTrans(seen, held) && current_task_running(held) &&
      safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) &&
      InsideCritical(sg, held) * os_inv(sg, held) $ (nonnull_oc) nonnull_oc */
    /*@ Given held original desc saved $ (nonnull_oc) nonnull_oc */
    /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, held) && held.os_tasks.task_desc_map(cached) == Some(desc)
      which implies mutex == original.mutex_addr && task == cached && store_int(&task->exstatus, desc.tdExstatus) * wand(store_int(&task->exstatus, KOK), os_inv(sg, mutex_task_status(cached, KOK, held))) $ (nonnull_oc) nonnull_oc */
    task->exstatus = EOK;
    /*@ mutex == original.mutex_addr && task == cached && store_int(&task->exstatus, KOK) * wand(store_int(&task->exstatus, KOK), os_inv(sg, mutex_task_status(cached, KOK, held)))
      which implies mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
    /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
      which implies mutex == original.mutex_addr && task == cached && store_ptr(&mutex->holder, original.mutex_holder) * wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, mutex_task_status(cached, KOK, held))) $ (nonnull_oc) nonnull_oc */
    /*@ mutex == original.mutex_addr && task == cached && store_ptr(&mutex->holder, original.mutex_holder)
      which implies mutex == original.mutex_addr && task == cached && mutex->holder == original.mutex_holder $ (nonnull_oc) nonnull_oc */
    if (mutex->holder == task) {
        /*@ mutex == original.mutex_addr && task == cached && store_ptr(&mutex->holder, original.mutex_holder) * wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, mutex_task_status(cached, KOK, held)))
          which implies mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
        /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
          which implies mutex == original.mutex_addr && task == cached && store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count) * wand(store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count), os_inv(sg, mutex_task_status(cached, KOK, held))) $ (nonnull_oc) nonnull_oc */
        /*@ mutex == original.mutex_addr && task == cached && store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count)
          which implies mutex == original.mutex_addr && task == cached && mutex->recursive_cnt == original.mutex_recursive_count $ (nonnull_oc) nonnull_oc */
        if (mutex->recursive_cnt == 255) {
            /*@ mutex == original.mutex_addr && task == cached && store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count) * wand(store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count), os_inv(sg, mutex_task_status(cached, KOK, held)))
              which implies mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
            /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) && held.os_tasks.task_desc_map(cached) == Some(desc)
              which implies mutex == original.mutex_addr && task == cached && store_int(&task->exstatus, KOK) * wand(store_int(&task->exstatus, -KERROR), os_inv(sg, mutex_task_status(cached, -KERROR, mutex_task_status(cached, KOK, held)))) $ (nonnull_oc) nonnull_oc */
            task->exstatus = -ERROR;
            /*@ Assert mutex == mutex@pre && msec == msec@pre && task == cached && lock == saved &&
                wait_time == mutex_wait_ticks(msec) && observed_status == 0 && returned_status == 0 &&
              safeExec(LastSeen(mutex_task_status(cached, -KERROR, mutex_task_status(cached, KOK, held))), return(-KERROR), X) &&
              Crtos_GTrans(held, mutex_task_status(cached, -KERROR, mutex_task_status(cached, KOK, held))) &&
              InsideCritical(sg, held) * os_inv(sg, mutex_task_status(cached, -KERROR, mutex_task_status(cached, KOK, held))) $ (nonnull_oc) nonnull_oc */
            CriticalAreaUnLock(lock);
            return -ERROR;
        }
        /*@ mutex == original.mutex_addr && task == cached && store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count) * wand(store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count), os_inv(sg, mutex_task_status(cached, KOK, held)))
          which implies mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
        /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
          which implies mutex == original.mutex_addr && task == cached && store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count) * wand(store_uchar(&mutex->recursive_cnt, unsigned_last_nbits(original.mutex_recursive_count + 1, 8)), os_inv(sg, mutex_obtain_write(mutex, original.mutex_value, unsigned_last_nbits(original.mutex_recursive_count + 1, 8), original.mutex_holder, original.mutex_original_priority, mutex_task_status(cached, KOK, held)))) $ (nonnull_oc) nonnull_oc */
        mutex->recursive_cnt++;
        /*@ Assert exists (prior : VarGlobalState) (final : VarGlobalState) final_lock ticks status,
          mutex == mutex@pre && msec == msec@pre && task == cached && wait_time == ticks &&
            observed_status == status && returned_status == 0 && lock == final_lock && safeExec(LastSeen(final), return(KOK), X) && Crtos_GTrans(prior, final) &&
          InsideCritical(sg, prior) * os_inv(sg, final) $ (nonnull_oc) nonnull_oc */
    } else {
        /*@ mutex == original.mutex_addr && task == cached && store_ptr(&mutex->holder, original.mutex_holder) * wand(store_ptr(&mutex->holder, original.mutex_holder), os_inv(sg, mutex_task_status(cached, KOK, held)))
          which implies mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
        /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original)
          which implies mutex == original.mutex_addr && task == cached && store_ushort(&mutex->val, original.mutex_value) * wand(store_ushort(&mutex->val, original.mutex_value), os_inv(sg, mutex_task_status(cached, KOK, held))) $ (nonnull_oc) nonnull_oc */
        /*@ mutex == original.mutex_addr && task == cached && store_ushort(&mutex->val, original.mutex_value)
          which implies mutex == original.mutex_addr && task == cached && mutex->val == original.mutex_value $ (nonnull_oc) nonnull_oc */
        if (mutex->val > 0) {
            /*@ mutex == original.mutex_addr && task == cached && store_ushort(&mutex->val, original.mutex_value) * wand(store_ushort(&mutex->val, original.mutex_value), os_inv(sg, mutex_task_status(cached, KOK, held)))
              which implies mutex == original.mutex_addr && task == cached && original.mutex_value <= 65535 && os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
            /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && held.os_tasks.task_desc_map(cached) == Some(desc) && 0 < original.mutex_value
              which implies mutex == original.mutex_addr && task == cached && store_ushort(&mutex->val, original.mutex_value) * store_ptr(&mutex->holder, original.mutex_holder) * store_uchar(&mutex->origin_prio, original.mutex_original_priority) * store_uchar(&mutex->recursive_cnt, original.mutex_recursive_count) * store_uchar(&task->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio) * wand(sepcon(store_ushort(&mutex->val, original.mutex_value - 1), sepcon(store_ptr(&mutex->holder, cached), sepcon(store_uchar(&mutex->origin_prio, desc.tdSchedMember.tsmCurPrio), sepcon(store_uchar(&mutex->recursive_cnt, unsigned_last_nbits(original.mutex_recursive_count + 1, 8)), store_uchar(&task->task_dync_sched_member.cur_prio, desc.tdSchedMember.tsmCurPrio))))), os_inv(sg, mutex_obtain_write(mutex, original.mutex_value - 1, unsigned_last_nbits(original.mutex_recursive_count + 1, 8), cached, desc.tdSchedMember.tsmCurPrio, mutex_task_status(cached, KOK, held)))) $ (nonnull_oc) nonnull_oc */
            mutex->val--;
            mutex->holder = task;
            mutex->origin_prio = task->task_dync_sched_member.cur_prio;
            mutex->recursive_cnt++;
            /*@ Assert exists (prior : VarGlobalState) (final : VarGlobalState) final_lock ticks status,
              mutex == mutex@pre && msec == msec@pre && task == cached && wait_time == ticks &&
            observed_status == status && returned_status == 0 && lock == final_lock && safeExec(LastSeen(final), return(KOK), X) && Crtos_GTrans(prior, final) &&
              InsideCritical(sg, prior) * os_inv(sg, final) $ (nonnull_oc) nonnull_oc */
        } else {
            /*@ mutex == original.mutex_addr && task == cached && store_ushort(&mutex->val, original.mutex_value) * wand(store_ushort(&mutex->val, original.mutex_value), os_inv(sg, mutex_task_status(cached, KOK, held)))
              which implies mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
            if (wait_time == 0) {
                /*@ mutex == original.mutex_addr && task == cached && os_inv(sg, mutex_task_status(cached, KOK, held)) && held.os_tasks.task_desc_map(cached) == Some(desc)
                  which implies mutex == original.mutex_addr && task == cached && store_int(&task->exstatus, KOK) * wand(store_int(&task->exstatus, -KTIMEOUT), os_inv(sg, mutex_task_status(cached, -KTIMEOUT, mutex_task_status(cached, KOK, held)))) $ (nonnull_oc) nonnull_oc */
                task->exstatus = -ETIMEOUT;
                /*@ Assert mutex == mutex@pre && msec == msec@pre && task == cached && lock == saved &&
                wait_time == mutex_wait_ticks(msec) && observed_status == 0 && returned_status == 0 &&
                  safeExec(LastSeen(mutex_task_status(cached, -KTIMEOUT, mutex_task_status(cached, KOK, held))), return(-KTIMEOUT), X) &&
                  Crtos_GTrans(held, mutex_task_status(cached, -KTIMEOUT, mutex_task_status(cached, KOK, held))) &&
                  InsideCritical(sg, held) * os_inv(sg, mutex_task_status(cached, -KTIMEOUT, mutex_task_status(cached, KOK, held))) $ (nonnull_oc) nonnull_oc */
                CriticalAreaUnLock(lock);
                return -ETIMEOUT;
            } else {
                /*@ Assert mutex == mutex@pre && msec == msec@pre && mutex == original.mutex_addr && task == cached && lock == saved && observed_status == 0 && returned_status == 0 &&
                  wait_time == mutex_wait_ticks(msec) && wait_time != 0 && -1 <= wait_time && wait_time < KTICK_HALF_RANGE &&
                  mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && original.mutex_holder != cached && original.mutex_value == 0 && cached == mutex_task_status(cached, KOK, held).os_assign.assignRunningTask && current_task_running(mutex_task_status(cached, KOK, held)) &&
                  &mutex->pend_list == mutex_pending_head(mutex) && mutex_pending_nodes(mutex, mutex_task_status(cached, KOK, held), map(sched_link_node, original.mutex_pending_addrs)) &&
                  linklist_suspend_admissible(cached, 1, mutex_task_status(cached, KOK, held)) &&
                  Crtos_RTrans(seen, held) && current_task_running(held) &&
                  safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && InsideCritical(sg, held) * os_inv(sg, mutex_task_status(cached, KOK, held)) $ (nonnull_oc) nonnull_oc */
                LinklistSuspend(&mutex->pend_list, task, 1) /*@ where (mutex_prio_ic) sg = sg, before = mutex_task_status(cached, KOK, held), mutex = mutex, waiting = original.mutex_pending_addrs $ (nonnull_oc) nonnull_oc */;
                /*@ Assert exists (suspended : VarGlobalState) (sd : TaskDescriptorAbs),
                  mutex == mutex@pre && msec == msec@pre && mutex == original.mutex_addr && task == cached && lock == saved && observed_status == 0 && returned_status == 0 &&
                  wait_time == mutex_wait_ticks(msec) && wait_time != 0 && -1 <= wait_time && wait_time < KTICK_HALF_RANGE && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && original.mutex_holder != cached && original.mutex_value == 0 &&
                  linklist_mutex_suspend_prio(mutex, cached, mutex_task_status(cached, KOK, held), suspended) && suspended.os_tasks.task_desc_map(cached) == Some(sd) && sd.tdSchedMember.tsmStat == TSK_SUSPEND && (sd.tdDelay == 0 || suspended.os_delays.delay_inactive_map(sd.tdDelay) != None) &&
                  Crtos_RTrans(seen, held) && current_task_running(held) &&
                  safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && InsideCritical(sg, held) * os_inv(sg, suspended) $ (nonnull_oc) nonnull_oc */
                /*@ Given suspended sd $ (nonnull_oc) nonnull_oc */
                if (wait_time > 0) {
                    x_err_t delay_err;
                    /*@ Assert exists (delay_frame : Assertion),
                      mutex == mutex@pre && msec == msec@pre && mutex == original.mutex_addr && task == cached && lock == saved && observed_status == 0 && returned_status == 0 &&
                      wait_time == mutex_wait_ticks(msec) && wait_time != 0 && -1 <= wait_time && wait_time < KTICK_HALF_RANGE && 0 < wait_time && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && original.mutex_holder != cached && original.mutex_value == 0 &&
                      linklist_mutex_suspend_prio(mutex, cached, mutex_task_status(cached, KOK, held), suspended) && suspended.os_tasks.task_desc_map(cached) == Some(sd) && sd.tdSchedMember.tsmStat == TSK_SUSPEND && (sd.tdDelay == 0 || suspended.os_delays.delay_inactive_map(sd.tdDelay) != None) &&
                      delay_list_window(suspended.os_tick, suspended.os_delays.delay_active_nodes) && os_global_context(sg) &&
                      (forall (delayed : VarGlobalState) (dp rc : Z),
                        ktask_set_delay_step(cached, sd, wait_time, dp, suspended, rc, delayed) =>
                        derivable1(sepcon(store_ptr(&task->task_dync_sched_member.delay, dp),
                          sepcon(delay_inv(sg, delayed), sepcon(tick_inv(sg, delayed), delay_frame))), os_inv(sg, delayed))) &&
                      Crtos_RTrans(seen, held) && current_task_running(held) &&
                      safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && InsideCritical(sg, held) * store_ptr(&task->task_dync_sched_member.delay, sd.tdDelay) *
                      delay_inv(sg, suspended) * tick_inv(sg, suspended) * andp(coq_prop(os_global_context(sg)), delay_frame) * undef_data_at(&delay_err) $ (nonnull_oc) nonnull_oc */
                    /*@ Given delay_frame $ (nonnull_oc) nonnull_oc */
                    delay_err = KTaskSetDelay(task, wait_time) /*@ where (for_null_inactive) sg = sg, st_before = suspended, desc = sd $ (nonnull_oc) nonnull_oc */;
                    /*@ Assert exists (delayed : VarGlobalState) (dp rc : Z),
                      mutex == mutex@pre && msec == msec@pre && mutex == original.mutex_addr && task == cached && lock == saved && observed_status == 0 && returned_status == 0 &&
                      wait_time == mutex_wait_ticks(msec) && wait_time != 0 && -1 <= wait_time && wait_time < KTICK_HALF_RANGE && 0 < wait_time && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && original.mutex_holder != cached && original.mutex_value == 0 &&
                      linklist_mutex_suspend_prio(mutex, cached, mutex_task_status(cached, KOK, held), suspended) && suspended.os_tasks.task_desc_map(cached) == Some(sd) && sd.tdSchedMember.tsmStat == TSK_SUSPEND && delay_err == rc && ktask_set_delay_step(cached, sd, wait_time, dp, suspended, rc, delayed) &&
                      Crtos_RTrans(seen, held) && current_task_running(held) &&
                      safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && InsideCritical(sg, held) * os_inv(sg, delayed) $ (nonnull_oc) nonnull_oc */
                    /*@ Given delayed dp rc $ (nonnull_oc) nonnull_oc */
                    if (delay_err != EOK) {
                        /*@ Assert exists (rollback_desc : TaskDescriptorAbs) rollback_id,
                          mutex == mutex@pre && msec == msec@pre && mutex == original.mutex_addr && task == cached && lock == saved && observed_status == 0 && returned_status == 0 &&
                          wait_time == mutex_wait_ticks(msec) && wait_time != 0 && -1 <= wait_time && wait_time < KTICK_HALF_RANGE && 0 < wait_time && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && original.mutex_holder != cached && original.mutex_value == 0 &&
                          linklist_mutex_suspend_prio(mutex, cached, mutex_task_status(cached, KOK, held), suspended) && suspended.os_tasks.task_desc_map(cached) == Some(sd) && sd.tdSchedMember.tsmStat == TSK_SUSPEND && delay_err == rc && rc != KOK && ktask_set_delay_step(cached, sd, wait_time, dp, suspended, rc, delayed) &&
                          delayed.os_tasks.task_desc_map(cached) == Some(rollback_desc) &&
                          rollback_desc.tdSchedMember.tsmStat == TSK_SUSPEND &&
                          0 <= rollback_id && rollback_id < 65536 &&
                          get_task_with_idnode_success(sg, delayed, rollback_id, cached) &&
                          Crtos_RTrans(seen, held) && current_task_running(held) &&
                          safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && InsideCritical(sg, held) * store_ushort(&task->id.id, rollback_id) * wand(store_ushort(&task->id.id, rollback_id), os_inv(sg, delayed)) $ (nonnull_oc) nonnull_oc */
                        /*@ Given rollback_desc rollback_id $ (nonnull_oc) nonnull_oc */
                        int32 wakeup_id = task->id.id;
                        /*@ task == cached && wakeup_id == rollback_id && store_ushort(&task->id.id, rollback_id) * wand(store_ushort(&task->id.id, rollback_id), os_inv(sg, delayed))
                          which implies task == cached && wakeup_id == rollback_id && os_inv(sg, delayed) $ (nonnull_oc) nonnull_oc */
                        KTaskWakeup(wakeup_id) /*@ where (registered_suspended_ic) sg = sg, before = delayed, task = cached, desc = rollback_desc $ (nonnull_oc) nonnull_oc */;
                        /*@ Assert exists (woken : VarGlobalState) (wd : TaskDescriptorAbs),
                          mutex == mutex@pre && msec == msec@pre && mutex == original.mutex_addr && task == cached && lock == saved && observed_status == 0 && returned_status == 0 &&
                          wait_time == mutex_wait_ticks(msec) && wait_time != 0 && -1 <= wait_time && wait_time < KTICK_HALF_RANGE && 0 < wait_time && mutex_delete_find_addr(mutex, held.os_mutexes) == Some(original) && original.mutex_holder != cached && original.mutex_value == 0 &&
                          linklist_mutex_suspend_prio(mutex, cached, mutex_task_status(cached, KOK, held), suspended) && suspended.os_tasks.task_desc_map(cached) == Some(sd) && sd.tdSchedMember.tsmStat == TSK_SUSPEND && delay_err == rc && rc != KOK && ktask_set_delay_step(cached, sd, wait_time, dp, suspended, rc, delayed) &&
                          delayed.os_tasks.task_desc_map(cached) == Some(rollback_desc) &&
                          ktask_wakeup_step(cached, rollback_desc, delayed, woken) && wakeup_id == rollback_id &&
                          woken.os_tasks.task_desc_map(cached) == Some(wd) &&
                          Crtos_RTrans(seen, held) && current_task_running(held) &&
                          safeExec(LastSeen(seen), mutex_obtain_after_get(sg, mutex, msec, cached), X) && InsideCritical(sg, held) * os_inv(sg, woken) $ (nonnull_oc) nonnull_oc */
                        /*@ Given woken wd $ (nonnull_oc) nonnull_oc */
                        /*@ task == cached && woken.os_tasks.task_desc_map(cached) == Some(wd) && os_inv(sg, woken)
                          which implies task == cached &&
                          store_int(&task->exstatus, wd.tdExstatus) *
                          wand(store_int(&task->exstatus, rc), os_inv(sg, mutex_task_status(cached, rc, woken))) $ (nonnull_oc) nonnull_oc */
                        task->exstatus = delay_err;
                        /*@ Assert mutex == mutex@pre && msec == msec@pre && task == cached && lock == saved &&
                          wait_time == mutex_wait_ticks(msec) && observed_status == 0 && returned_status == 0 &&
                          wakeup_id == rollback_id && delay_err == rc &&
                          safeExec(LastSeen(mutex_task_status(cached, rc, woken)), return(rc), X) &&
                          Crtos_GTrans(held, mutex_task_status(cached, rc, woken)) &&
                          InsideCritical(sg, held) * os_inv(sg, mutex_task_status(cached, rc, woken)) $ (nonnull_oc) nonnull_oc */
                        CriticalAreaUnLock(lock);
                        return delay_err;
                    }
                }
                /*@ Assert exists (prepared : VarGlobalState),
                  mutex == mutex@pre && msec == msec@pre && mutex == original.mutex_addr && task == cached && lock == saved && observed_status == 0 && returned_status == 0 &&
                  wait_time == mutex_wait_ticks(msec) && wait_time != 0 && -1 <= wait_time && wait_time < KTICK_HALF_RANGE &&
                  safeExec(LastSeen(prepared), abs_ktask_assign, mutex_obtain_schedule_post(sg, mutex, cached, X)) &&
                  Crtos_GTrans(held, prepared) && InsideCritical(sg, held) * os_inv(sg, prepared) $ (nonnull_oc) nonnull_oc */
                /*@ Given prepared $ (nonnull_oc) nonnull_oc */
                CriticalAreaUnLock(lock);
                KTASK_ASSIGN() /*@ where (outside_critical) sg = sg, before = prepared, X = mutex_obtain_schedule_post(sg, mutex, cached, X) $ (nonnull_oc) nonnull_oc */;
                /*@ Assert exists (scheduled : VarGlobalState),
                  mutex == mutex@pre && msec == msec@pre && task == cached && lock == saved &&
                  wait_time == mutex_wait_ticks(msec) && observed_status == 0 && returned_status == 0 &&
                  safeExec(LastSeen(scheduled), mutex_obtain_after_schedule(sg, mutex, cached), X) && OutsideCritical(sg, scheduled) $ (nonnull_oc) nonnull_oc */
                /*@ Given scheduled $ (nonnull_oc) nonnull_oc */
                /* Original: if (task->exstatus != EOK) return task->exstatus;
                 * Preserve the two reads and possible intervening observation. */
                lock = CriticalAreaLock();
                /*@ Assert exists (observed : VarGlobalState) (od : TaskDescriptorAbs) observed_key,
                  mutex == mutex@pre && msec == msec@pre && task == cached && lock == observed_key &&
                  wait_time == mutex_wait_ticks(msec) && observed_status == 0 && returned_status == 0 &&
                  Crtos_RTrans(scheduled, observed) && current_task_running(observed) &&
                  observed.os_tasks.task_desc_map(cached) == Some(od) &&
                  safeExec(LastSeen(observed), mutex_obtain_after_observed(sg, mutex, cached, od.tdExstatus), X) &&
                  InsideCritical(sg, observed) * store_int(&task->exstatus, od.tdExstatus) * wand(store_int(&task->exstatus, od.tdExstatus), os_inv(sg, observed)) $ (nonnull_oc) nonnull_oc */
                /*@ Given observed od observed_key $ (nonnull_oc) nonnull_oc */
                observed_status = task->exstatus;
                /*@ Assert mutex == mutex@pre && msec == msec@pre && task == cached && lock == observed_key &&
                  wait_time == mutex_wait_ticks(msec) && observed_status == od.tdExstatus && returned_status == 0 &&
                  safeExec(LastSeen(observed), mutex_obtain_after_observed(sg, mutex, cached, observed_status), X) &&
                  Crtos_GTrans(observed, observed) && InsideCritical(sg, observed) * os_inv(sg, observed) $ (nonnull_oc) nonnull_oc */
                CriticalAreaUnLock(lock);
                if (observed_status != EOK) {
                    lock = CriticalAreaLock();
                    /*@ Assert exists (returned : VarGlobalState) (rd : TaskDescriptorAbs) returned_key,
                      mutex == mutex@pre && msec == msec@pre && task == cached && lock == returned_key &&
                      wait_time == mutex_wait_ticks(msec) && observed_status == od.tdExstatus && returned_status == 0 &&
                      Crtos_RTrans(observed, returned) && current_task_running(returned) &&
                      returned.os_tasks.task_desc_map(cached) == Some(rd) &&
                      safeExec(LastSeen(returned), return(rd.tdExstatus), X) &&
                      InsideCritical(sg, returned) * store_int(&task->exstatus, rd.tdExstatus) * wand(store_int(&task->exstatus, rd.tdExstatus), os_inv(sg, returned)) $ (nonnull_oc) nonnull_oc */
                    /*@ Given returned rd returned_key $ (nonnull_oc) nonnull_oc */
                    returned_status = task->exstatus;
                    /*@ Assert mutex == mutex@pre && msec == msec@pre && task == cached && lock == returned_key &&
                      wait_time == mutex_wait_ticks(msec) && observed_status == od.tdExstatus && returned_status == rd.tdExstatus &&
                      safeExec(LastSeen(returned), return(returned_status), X) &&
                      Crtos_GTrans(returned, returned) && InsideCritical(sg, returned) * os_inv(sg, returned) $ (nonnull_oc) nonnull_oc */
                    CriticalAreaUnLock(lock);
                    return returned_status;
                } else {
                    lock = CriticalAreaLock();
                    /*@ Assert exists (rechecked : VarGlobalState) (rm : MutexAbs) (recheck_desc : TaskDescriptorAbs) recheck_key,
                      mutex == mutex@pre && msec == msec@pre && task == cached && mutex == rm.mutex_addr && lock == recheck_key &&
                      wait_time == mutex_wait_ticks(msec) && observed_status == KOK && returned_status == 0 &&
                      Crtos_RTrans(observed, rechecked) && current_task_running(rechecked) &&
                      mutex_delete_find_addr(mutex, rechecked.os_mutexes) == Some(rm) &&
                      rechecked.os_tasks.task_desc_map(cached) == Some(recheck_desc) &&
                      safeExec(LastSeen(observed), mutex_obtain_after_observed(sg, mutex, cached, observed_status), X) &&
                      InsideCritical(sg, rechecked) * os_inv(sg, rechecked) $ (nonnull_oc) nonnull_oc */
                    /*@ Given rechecked rm recheck_desc recheck_key $ (nonnull_oc) nonnull_oc */
                    /*@ mutex == rm.mutex_addr && mutex_delete_find_addr(mutex, rechecked.os_mutexes) == Some(rm) && os_inv(sg, rechecked)
                      which implies mutex == rm.mutex_addr && store_ptr(&mutex->holder, rm.mutex_holder) *
                      wand(store_ptr(&mutex->holder, rm.mutex_holder), os_inv(sg, rechecked)) $ (nonnull_oc) nonnull_oc */
                    /*@ mutex == rm.mutex_addr && store_ptr(&mutex->holder, rm.mutex_holder)
                      which implies mutex == rm.mutex_addr && mutex->holder == rm.mutex_holder $ (nonnull_oc) nonnull_oc */
                    if (mutex->holder != task) {
                        /*@ task == cached && mutex == rm.mutex_addr && store_ptr(&mutex->holder, rm.mutex_holder) * wand(store_ptr(&mutex->holder, rm.mutex_holder), os_inv(sg, rechecked))
                          which implies task == cached && mutex == rm.mutex_addr && os_inv(sg, rechecked) $ (nonnull_oc) nonnull_oc */
                        /*@ task == cached && rechecked.os_tasks.task_desc_map(cached) == Some(recheck_desc) && os_inv(sg, rechecked)
                          which implies task == cached && store_int(&task->exstatus, recheck_desc.tdExstatus) *
                          wand(store_int(&task->exstatus, -KERROR), os_inv(sg, mutex_task_status(cached, -KERROR, rechecked))) $ (nonnull_oc) nonnull_oc */
                        task->exstatus = -ERROR;
                        /*@ Assert mutex == mutex@pre && msec == msec@pre && task == cached && lock == recheck_key &&
                          wait_time == mutex_wait_ticks(msec) && observed_status == KOK && returned_status == 0 &&
                          safeExec(LastSeen(mutex_task_status(cached, -KERROR, rechecked)), return(-KERROR), X) &&
                          Crtos_GTrans(rechecked, mutex_task_status(cached, -KERROR, rechecked)) &&
                          InsideCritical(sg, rechecked) * os_inv(sg, mutex_task_status(cached, -KERROR, rechecked)) $ (nonnull_oc) nonnull_oc */
                        CriticalAreaUnLock(lock);
                        return -ERROR;
                    }
                    /*@ Assert exists (prior : VarGlobalState) (final : VarGlobalState) final_lock ticks status,
                      mutex == mutex@pre && msec == msec@pre && task == cached && wait_time == ticks &&
            observed_status == status && returned_status == 0 && lock == final_lock && safeExec(LastSeen(final), return(KOK), X) && Crtos_GTrans(prior, final) &&
                      InsideCritical(sg, prior) * os_inv(sg, final) $ (nonnull_oc) nonnull_oc */
                }
            }
        }
    }
    CriticalAreaUnLock(lock);
    return EOK;
}
