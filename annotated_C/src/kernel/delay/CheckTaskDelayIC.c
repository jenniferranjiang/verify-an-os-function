/* Source: crtoslatest kernel/thread/delay.c, CheckTaskDelay.
 * Non-SMP, non-nested tick ISR: nested lock operations removed by TB-MODEL.
 * current_tick reload, all list operations, task loads and timeout call retained.
 * Stage 1 design input; no implementation VC generated. */
#include "check_task_delay_logic.h"

void CheckTaskDelay(void)
/*@ scan_timeout_delays
 With (sg : StableGlobalState) (before : VarGlobalState)
 Require delay_scan_wf_adapted(sg, before) && os_heap(sg, before)
 Ensure exists after, wakeup_timeout_delays(before, after) && os_inv(sg, after)
*/
/*@ stable_ic <= scan_timeout_delays
 With (sg : StableGlobalState) (before : VarGlobalState)
 Require os_inv(sg, before)
 Ensure exists after, wakeup_timeout_delays(before, after) && os_inv(sg, after)
*/
{
    x_base level = 0;
    x_ticks_t current_tick = 0;
    struct Delay *node = NONE;

    /* SYS_KDEBUG_LOG omitted: TB-MODEL. */

    current_tick = CurrentTicksGain();

    /* level = CriticalAreaLock(); nested IC operation omitted. */

    while (!IsDoubleLinkListEmpty(&xiaoshan_delay_head))
    {
        node = CONTAINER_OF_DELAY_LINK(xiaoshan_delay_head.node_next);

        /* Due when the deadline is within the past half tick range, including after wrap. */
        if ((current_tick - node->ticks) < (UINT_MAX / 2))
        {
            current_tick = CurrentTicksGain();
            /* SYS_KDEBUG_LOG omitted: TB-MODEL. */
            KTaskUnSetDelay(node->task);
            /* CriticalAreaUnLock(level); nested IC operation omitted. */
			KTaskTimeout(node->task);
            /* level = CriticalAreaLock(); nested IC operation omitted. */
        }
        else
            break;
    }

    /* CriticalAreaUnLock(level); nested IC operation omitted. */

    /* SYS_KDEBUG_LOG omitted: TB-MODEL. */
}
