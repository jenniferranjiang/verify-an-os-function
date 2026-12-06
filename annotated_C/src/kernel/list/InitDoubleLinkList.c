#include "m_double_linklist.h"

/* Source: /home/xinra/crtos/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/double_link.c. Current 32-bit non-SMP configuration. */


void InitDoubleLinkList(DoubleLinklistType *linklist_head)
/*@ default */
{
    linklist_head->node_next = linklist_head;
    linklist_head->node_prev = linklist_head;
}
