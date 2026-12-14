#include "crtos_constants.h"
#include "mutex_delete_types.h"
#include "mutex_obtain_logic.h"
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
    if (mutex == NONE) return -EINVALED;
    task = GetKTaskDescriptor();
    if (msec == 0) wait_time = 0;
    else if (WAITING_FOREVER == msec) wait_time = WAITING_FOREVER;
    else wait_time = CalculateTickFromTimeMs((uint32)msec);
    lock = CriticalAreaLock();
    task->exstatus = EOK;
    if (mutex->holder == task) {
        if (mutex->recursive_cnt == 255) {
            task->exstatus = -ERROR;
            CriticalAreaUnLock(lock);
            return -ERROR;
        }
        mutex->recursive_cnt++;
    } else {
        if (mutex->val > 0) {
            mutex->val--;
            mutex->holder = task;
            mutex->origin_prio = task->task_dync_sched_member.cur_prio;
            mutex->recursive_cnt++;
        } else {
            if (wait_time == 0) {
                task->exstatus = -ETIMEOUT;
                CriticalAreaUnLock(lock);
                return -ETIMEOUT;
            } else {
                LinklistSuspend(&mutex->pend_list, task, 1) /*@ where (mutex_prio_ic) */;
                if (wait_time > 0) {
                    x_err_t delay_err;
                    delay_err = KTaskSetDelay(task, wait_time) /*@ where (for_null_inactive) */;
                    if (delay_err != EOK) {
                        KTaskWakeup(task->id.id) /*@ where (registered_suspended_ic) */;
                        task->exstatus = delay_err;
                        CriticalAreaUnLock(lock);
                        return delay_err;
                    }
                }
                CriticalAreaUnLock(lock);
                KTASK_ASSIGN();
                /* Original: if (task->exstatus != EOK) return task->exstatus;
                 * Preserve the two reads and possible intervening observation. */
                lock = CriticalAreaLock();
                observed_status = task->exstatus;
                CriticalAreaUnLock(lock);
                if (observed_status != EOK) {
                    lock = CriticalAreaLock();
                    returned_status = task->exstatus;
                    CriticalAreaUnLock(lock);
                    return returned_status;
                } else {
                    lock = CriticalAreaLock();
                    if (mutex->holder != task) {
                        task->exstatus = -ERROR;
                        CriticalAreaUnLock(lock);
                        return -ERROR;
                    }
                }
            }
        }
    }
    CriticalAreaUnLock(lock);
    return EOK;
}
