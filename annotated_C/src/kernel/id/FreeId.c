#include "m_id.h"

/* Source: /home/xinra/crtos/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/id.c. Current 32-bit non-SMP configuration. */


void FreeId(struct IdManager *manager, uint16 id)
/*@ default */
{
    if (manager == NONE) { while (1) { } }

    manager->id_map[id / 8] &= ~(0x1 << (id % 8));
}
