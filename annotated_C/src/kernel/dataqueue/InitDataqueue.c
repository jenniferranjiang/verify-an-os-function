#include "crtos_constants.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.common.AllocationAddress */
/*@ Extern Coq (valid_malloc_addr : Z -> Z -> Prop) */
/* Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/data_queue.c; SHA-256 a8b12c43c3f2061df08320f50daaabda7ada033e40670c2d37ea2d8ef774f601.
 * User-approved verification-copy defect repair; formal design draft; no VC generated.
 */
#include "dataqueue.h"

/* Trusted TrustBase critical resource transfer; non-SMP, ILP32. */
x_base CriticalAreaLock(void)
/*@ With (sg : StableGlobalState) (before : VarGlobalState)
    Require OutsideCritical(sg, before)
    Ensure exists observed,
      Crtos_RTrans(before, observed) && current_task_running(observed) &&
      InsideCritical(sg, observed) * os_inv(sg, observed)
*/;
void CriticalAreaUnLock(x_base lock)
/*@ With (sg : StableGlobalState) (held after : VarGlobalState)
    Require Crtos_GTrans(held, after) &&
      InsideCritical(sg, held) * os_inv(sg, after)
    Ensure OutsideCritical(sg, after)
*/;
/* KERNEL_MALLOC exact macro target; basic allocation contract, no zero-size guarantee. */
void *x_malloc(x_size_t size)
/*@
    Require 0 <= size && size <= UINT_MAX && emp
    Ensure exists allocated, __return == allocated &&
      ((allocated == 0 && emp) ||
       (valid_malloc_addr(allocated, size) &&
        CharArray::undef_full(allocated, size)))
 */;
/* C standard-library model; owns all bytes, including struct padding. */
void *memset(void *s, int c, size_t n)
/*@ Require 0 <= c && c <= 127 && CharArray::undef_full(s, n)
    Ensure __return == s && CharArray::full(s, n, repeat_Z(c, n))
*/;

/* Source: semaphore/KSemaphoreCreateIC.c; general os_inv contract.
 * The module name selects this interface; it adds no caller-only condition. */
int32 KSemaphoreCreate(uint16 val)
/*@ general_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require os_inv(sg, before)
    Ensure ((__return == -NOMEMORY) || (0 <= __return && __return < 128)) &&
      (exists after,
        semaphore_create_ic_effect(sg, val, before, __return, after) &&
      os_inv(sg, after))
*/;

int32 KSemaphoreCreate(uint16 val)
/*@ dataqueue_ic <= general_ic
    With (sg : StableGlobalState) (before : VarGlobalState)
    Require os_inv(sg, before)
    Ensure ((__return == -NOMEMORY) || (0 <= __return && __return < 128)) &&
      (exists after,
        semaphore_create_ic_effect(sg, val, before, __return, after) &&
      os_inv(sg, after))
*/;

void DeInitDataqueue(DataQueueType *p_queue)
/*@ init_cleanup
    With (sg : StableGlobalState) (before : VarGlobalState)
         (q : DataQueueAbs) (refs : DataqueueSemRefs) X
    Require
      safeExec(LastSeen(before), abs_deinit_dataqueue(sg, p_queue, q, refs), X) &&
      store_dataqueue(p_queue, q) * OutsideCritical(sg, before)
    Ensure exists after,
      safeExec(LastSeen(after), return(tt), X) &&
      store_dataqueue(p_queue, dataqueue_retired(q)) * OutsideCritical(sg, after)
*/;

x_err_t InitDataqueue(DataQueueType *p_queue, uint16 NodeNumber)
/* Lifecycle: caller supplies fresh or fully retired queue storage, with no
 * old allocation/semaphore obligation; this does not initialize a live queue. */
/*@ With (sg : StableGlobalState) (before : VarGlobalState) X
    Require safeExec(LastSeen(before), abs_init_dataqueue(sg, p_queue, NodeNumber), X) &&
      DataqueueStorage(p_queue) * OutsideCritical(sg, before)
    Ensure
      (__return == KOK &&
        (exists after q,
          (after.os_dataqueues.dataqueue_map)(p_queue) == Some(q) &&
         q.dq_max_len == NodeNumber &&
        q.dq_slots == nil && q.dq_front == 0 && q.dq_rear == 0 && q.dq_base != 0 &&
        0 <= q.dq_sem_blank && 0 <= q.dq_sem_data &&
        q.dq_sem_blank != q.dq_sem_data &&
        safeExec(LastSeen(after), return(KOK), X) && OutsideCritical(sg, after)))
      ||
      (__return == -KERROR &&
        (exists after q,
          q.dq_max_len == NodeNumber && q.dq_slots == nil && q.dq_front == 0 && q.dq_rear == 0 &&
        q.dq_base == 0 &&
        ((q.dq_sem_blank == UNREGISTERED_ID && q.dq_sem_data == UNREGISTERED_ID) ||
         (q.dq_sem_blank == -NOMEMORY && q.dq_sem_data == UNREGISTERED_ID) ||
         (q.dq_sem_blank == UNREGISTERED_ID && q.dq_sem_data == -NOMEMORY)) &&
        safeExec(LastSeen(after), return(-KERROR), X) &&
        store_dataqueue(p_queue, q) * OutsideCritical(sg, after)))
*/
{
    x_base lock = 0;

    /* NULL_PARAM_CHECK(p_queue); latest log/count diagnostic omitted. */

    /* KPrintf("InitDataqueue\n"); trusted debug removal */

    /*@ DataqueueStorage(p_queue)
        which implies p_queue != 0 && addr_aligned(p_queue, 4) &&
          CharArray::undef_full(p_queue, sizeof(DataQueueType)) */
    lock = CriticalAreaLock();
    /*@ Given observed */
    do {
        memset(p_queue, 0, sizeof(DataQueueType));
        /*@ addr_aligned(p_queue, 4) &&
            CharArray::full(p_queue, sizeof(DataQueueType), repeat_Z(0, sizeof(DataQueueType)))
            which implies
              addr_aligned(p_queue, 4) &&
              p_queue->front == 0 && p_queue->rear == 0 &&
              p_queue->max_len == 0 && p_queue->base == 0 &&
              p_queue->sem_blank == 0 && p_queue->sem_data == 0 &&
              CharArray::undef_full((char *)p_queue + 6, 2) */
        /* Approved verification-copy bug fix: zero is a valid semaphore ID.
         * Original code left both IDs at the memset value zero. */
        p_queue->sem_blank = -1;
        p_queue->sem_data = -1;
        /* QCP equivalent of p_queue->front = p_queue->rear = 0. */
        p_queue->rear = 0;
        p_queue->front = 0;
        p_queue->max_len = NodeNumber;
        p_queue->base = (DataElemType *)x_malloc(p_queue->max_len * sizeof(DataElemType));
        if (!p_queue->base) {
            break;
        }

        // The semaphore is initialized to len-1, because the full condition of the loop queue is real + 1 = = front,
        // a vacancy is always wasted
        p_queue->sem_blank = KSemaphoreCreate( p_queue->max_len - 1) /*@ where (dataqueue_ic) */;
        /* Original buggy check: if (!p_queue->sem_blank) */
        if (p_queue->sem_blank < 0) {
            break;
        }

        p_queue->sem_data = KSemaphoreCreate( 0) /*@ where (dataqueue_ic) */;
        /* Original buggy check: if (!p_queue->sem_data) */
        if (p_queue->sem_data < 0) {
            break;
        }

        /*@ Assert exists after q saved,
          lock == saved && p_queue == p_queue@pre && NodeNumber == NodeNumber@pre &&
          (after.os_dataqueues.dataqueue_map)(p_queue) == Some(q) &&
          q.dq_max_len == NodeNumber && q.dq_slots == nil && q.dq_front == 0 && q.dq_rear == 0 &&
          q.dq_base != 0 && 0 <= q.dq_sem_blank && 0 <= q.dq_sem_data &&
          q.dq_sem_blank != q.dq_sem_data &&
          safeExec(LastSeen(after), return(KOK), X) && Crtos_GTrans(observed, after) &&
          InsideCritical(sg, observed) * os_inv(sg, after) */
        /*@ Given after q saved */
        CriticalAreaUnLock(lock) /*@ where sg = sg, held = observed, after = after */;
        return EOK;
    } while (0);

    /*@ Assert exists held after q refs Y saved,
      lock == saved && p_queue == p_queue@pre && NodeNumber == NodeNumber@pre &&
       q.dq_max_len == NodeNumber &&
      q.dq_slots == nil && q.dq_front == 0 && q.dq_rear == 0 &&
      ((q.dq_sem_blank == UNREGISTERED_ID && q.dq_sem_data == UNREGISTERED_ID) ||
       (q.dq_sem_blank == -NOMEMORY && q.dq_sem_data == UNREGISTERED_ID) ||
       (0 <= q.dq_sem_blank && q.dq_sem_data == -NOMEMORY)) &&
      safeExec(LastSeen(after), abs_deinit_dataqueue(sg, p_queue, q, refs), Y) &&
      (forall (final : VarGlobalState),
        safeExec(LastSeen(final), return(tt), Y) =>
        safeExec(LastSeen(final), return(-KERROR), X)) &&
      Crtos_GTrans(held, after) &&
      InsideCritical(sg, held) * os_inv(sg, after) * store_dataqueue(p_queue, q) */
    /*@ Given held after q refs Y saved */
    CriticalAreaUnLock(lock) /*@ where sg = sg, held = held, after = after */;
    DeInitDataqueue(p_queue) /*@ where (init_cleanup) sg = sg, before = after, q = q, refs = refs, X = Y */;
    return -ERROR;
}
