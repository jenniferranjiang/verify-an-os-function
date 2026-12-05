/* IC verification slice of KSemaphoreCreate; paired with KSemaphoreCreateOC.c.
 * Caller holds the critical region; nested lock/unlock operations follow the source-processing rule.
 */
#include "crtos_constants.h"
/* Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c; SHA-256 dafd02bf7c6fa5a7324c6e0f824d9a1ddc1544c43f9e71aabeb902d832f30ab8.
 * Selected 32-bit non-SMP config: KERNEL_STATIC_OBJECTS and KERNEL_DEFER_IPC_SCHED undefined. */
#include "m_semaphore.h"
#include "semaphore_create_logic.h"

/* General IC creation; dataqueue uses a named derived interface. */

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
*/;

int32 KSemaphoreCreate(uint16 val)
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
    ;
    /* KDEBUG_NOT_IN_INTERRUPT: TrustBase debug removal.
     * KERNEL_OBJECT_LIFECYCLE_CHECK_RET(-ERROR): empty because KERNEL_STATIC_OBJECTS is undefined. */
    return _SemaphoreCreate(val)
/*@ where (general_ic) */
;
}
