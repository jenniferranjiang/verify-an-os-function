#include "m_id.h"

/* Source: /home/xinra/crtos/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/id.c. Current 32-bit non-SMP configuration. */
void DoubleLinkListRmNode(DoubleLinklistType *linklist_node)
;

struct IdNode *RemoveObj(struct IdManager *manager, struct IdNode *idnode)
/*@ default */
{
    if (manager == NONE) { while (1) { } }
    if (idnode == NONE) { while (1) { } }

    DoubleLinkListRmNode(&idnode->link) /*@ where (remove_member) */;
}
