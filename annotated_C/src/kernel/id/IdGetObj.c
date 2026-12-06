#include "crtos_constants.h"
#include "m_id.h"

/* Source: /home/xinra/crtos/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/id.c. Current 32-bit non-SMP configuration. */
struct IdNode *GetObj(struct IdManager *manager, uint16 id)
;

struct IdNode *IdGetObj(struct IdManager *manager, uint16 id)
/*@ default */
{
    if (manager == NONE || id >= manager->id_max)
        return NONE;

    return GetObj(manager, id);
}
