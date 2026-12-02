/* OC verification slice of KSemaphoreCreate; paired with KSemaphoreCreateic.c.
 * Retains the original critical-region entry/exit and OC contract.
 */
#include "crtos_constants.h"
/* Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c; SHA-256 dafd02bf7c6fa5a7324c6e0f824d9a1ddc1544c43f9e71aabeb902d832f30ab8.
 * Selected 32-bit non-SMP config: KERNEL_STATIC_OBJECTS and KERNEL_DEFER_IPC_SCHED undefined. */


/* OC input: existing contracts/annotations retained; latest-source adaptations marked below. */
#include "m_semaphore.h"
#include "semaphore_create_logic.h"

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
*/;

/* Canonical: KSemaphoreCreate. Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c:259. */

int32 KSemaphoreCreate(uint16 val)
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
    ;
    /* KDEBUG_NOT_IN_INTERRUPT: TrustBase debug removal.
     * KERNEL_OBJECT_LIFECYCLE_CHECK_RET(-ERROR): empty because KERNEL_STATIC_OBJECTS is undefined. */
    return _SemaphoreCreate(val)
;
}
