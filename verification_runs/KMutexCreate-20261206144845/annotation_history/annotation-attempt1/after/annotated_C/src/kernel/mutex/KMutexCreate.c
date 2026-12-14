#include "mutex_create_types.h"
#include "mutex_create_logic.h"

/* Fixed mutex.c::done.MutexCreate dispatch; current design and revisions:
 * .docs/Report/mutex/2026-12-02-Latest-ReleaseAll/. */
int32 _MutexCreate(void)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_mutex_create(sg), X) &&
            OutsideCritical(sg, before)
    Ensure
      (exists after,
        __return == -NOMEMORY &&
        safeExec(LastSeen(after), return(__return), X) &&
        OutsideCritical(sg, after))
      ||
      (exists after,
        0 <= __return && __return < 128 &&
        safeExec(LastSeen(after), return(__return), X) &&
        OutsideCritical(sg, after))
 */;

int32 KMutexCreate(void)
/*@ outside_critical
    With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_mutex_create(sg), X) &&
            OutsideCritical(sg, before)
    Ensure
      (exists after,
        __return == -NOMEMORY &&
        safeExec(LastSeen(after), return(__return), X) &&
        OutsideCritical(sg, after))
      ||
      (exists after,
        0 <= __return && __return < 128 &&
        safeExec(LastSeen(after), return(__return), X) &&
        OutsideCritical(sg, after))
 */
{
    /* KERNEL_STATIC_OBJECTS undefined: lifecycle guard expands to nothing. */
    return _MutexCreate() /*@ where (outside_critical) sg = sg, before = before, X = X */;
}

/* Immutable mutex.c::done, renamed to avoid other compilation units' done.
 * Only the referenced targets are declared here; they are not body-proof targets. */
void _MutexDelete(struct Mutex *mutex);
int32 _MutexObtain(struct Mutex *mutex, int32 msec);
int32 _MutexAbandon(struct Mutex *mutex);
struct MutexDoneType MutexDone = {
    _MutexCreate, _MutexDelete, _MutexObtain, _MutexAbandon
};
