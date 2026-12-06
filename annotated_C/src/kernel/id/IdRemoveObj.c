#include "crtos_constants.h"
#include "m_id.h"

/* Source: /home/xinra/crtos/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/id.c. Current 32-bit non-SMP configuration. */
struct IdNode *IdGetObj(struct IdManager *manager, uint16 id)
;

void FreeId(struct IdManager *manager, uint16 id)
;

struct IdNode *RemoveObj(struct IdManager *manager, struct IdNode *idnode)
;

void IdRemoveObj(struct IdManager *manager, uint16 id)
/*@ high_level_spec */
/*@ low_level_spec */
{
    if (manager == NONE) { while (1) { } }
    
    struct IdNode *idnode = IdGetObj(manager, id);

    if (idnode == NONE)
        return;

    FreeId(manager, idnode->id);
    RemoveObj(manager, idnode);
    idnode->id = -1;
}
