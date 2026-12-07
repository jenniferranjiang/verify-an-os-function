/* Source: kernel/thread/tick.c, non-SMP CurrentTicksGain.
 * The extern names the original file-static heartbeat object; no new storage. */
#include "check_task_delay_logic.h"
extern x_ticks_t heartbeat_ticks;
x_ticks_t CurrentTicksGain(void)
/*@ current_ticks_ic */
{
    return heartbeat_ticks;
}
