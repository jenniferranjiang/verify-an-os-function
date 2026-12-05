/* IC verification slice of KSemaphoreDelete; paired with KSemaphoreDeleteOC.c.
 * Caller holds the critical region; nested lock/unlock operations follow the source-processing rule.
 */
/* Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/semaphore.c; SHA-256 dafd02bf7c6fa5a7324c6e0f824d9a1ddc1544c43f9e71aabeb902d832f30ab8.
 * Selected 32-bit non-SMP config: KERNEL_STATIC_OBJECTS and KERNEL_DEFER_IPC_SCHED undefined. */
#include "m_semaphore.h"
#include "semaphore_delete_logic.h"

/* General IC deletion, including nonempty pending lists. */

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
*/;


void KSemaphoreDelete(int32 id)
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


    /* KDEBUG_NOT_IN_INTERRUPT: TrustBase debug removal.
     * KERNEL_OBJECT_LIFECYCLE_CHECK_VOID(): empty because KERNEL_STATIC_OBJECTS is undefined. */
    _SemaphoreDelete(id)
/*@ where (general_ic) */
;
}
