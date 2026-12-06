#include "m_double_linklist.h"

/* Source: /home/xinra/crtos/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/double_link.c. Current 32-bit non-SMP configuration. */


int IsDoubleLinkListEmpty(const DoubleLinklistType *linklist)
/*@ dll */
{
    return linklist->node_next == linklist;
}
