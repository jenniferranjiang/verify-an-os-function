#include "m_semaphore.h"
#include "task_getter_logic.h"
/*@ Extern Coq (VarAssignAbs :: *) */
/*@ Extern Coq (wand : Assertion -> Assertion -> Assertion) */
/*@ Extern Coq Record VarGlobalState { os_assign: VarAssignAbs; } */
/*@ Extern Coq Record VarAssignAbs { assignRunningTask: Z; } */
/* Source: crtoslatest 531ac18e2 kernel/thread/ktask.c:GetKTaskDescriptor.
 * Generic OC slice retains its own lock; unlike the existing IC getter contract,
 * it does not require caller ownership of the running pointer slot. */
x_base CriticalAreaLock(void)
/*@ generic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require OutsideCritical(sg, before)
    Ensure exists current,
      Crtos_RTrans(before, current) &&
      InsideCritical(sg, current) * os_inv(sg, current)
*/;
void CriticalAreaUnLock(x_base lock)
/*@ generic
    With (sg : StableGlobalState) (before after : VarGlobalState)
    Require Crtos_GTrans(before, after) &&
      InsideCritical(sg, before) * os_inv(sg, after)
    Ensure OutsideCritical(sg, after)
*/;
struct TaskDescriptor *GetKTaskDescriptor(void)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_get_ktask_descriptor, X) &&
      OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(__return), X) && OutsideCritical(sg, after)
 */
{
    x_base lock = 0;
    struct TaskDescriptor *task = NONE;
    lock = CriticalAreaLock();
    /*@ Assert exists (current : VarGlobalState) saved,
      lock == saved && task == 0 && Crtos_RTrans(before, current) &&
      safeExec(LastSeen(before), abs_get_ktask_descriptor, X) &&
      InsideCritical(sg, current) * os_inv(sg, current) */
    /*@ Given current saved */
    /*@ os_inv(sg, current) which implies
      store_ptr(&(Assign.os_running_task), current.os_assign.assignRunningTask) *
      wand(store_ptr(&(Assign.os_running_task), current.os_assign.assignRunningTask), os_inv(sg, current)) */
    if (Assign.os_running_task != NONE) {
        task = Assign.os_running_task;
    }
    /*@ store_ptr(&(Assign.os_running_task), current.os_assign.assignRunningTask) *
      wand(store_ptr(&(Assign.os_running_task), current.os_assign.assignRunningTask), os_inv(sg, current))
      which implies os_inv(sg, current) */
    CriticalAreaUnLock(lock);
    return task;
}
