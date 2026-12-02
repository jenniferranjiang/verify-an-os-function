#include "crtos_constants.h"
/* Source: /home/xinra/crtoslatest/Ubiquitous/XiZi_IIoT_Macro/kernel/thread/data_queue.c; SHA-256 a8b12c43c3f2061df08320f50daaabda7ada033e40670c2d37ea2d8ef774f601.
 * Rule-authorized shared-access adaptation; reviewed map-based spec.
 */
#include "dataqueue.h"

/*@ Extern Coq
 (wand : Assertion -> Assertion -> Assertion)
 (dataqueue_buffer : DataQueueAbs -> Assertion)
 (dataqueue_ready : DataQueueAbs -> Prop)
 (dataqueue_peak : DataQueueAbs -> option DataqueueElem)
 (dataqueue_slot : Z -> Z -> DataqueueElem -> Assertion)
*/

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


x_err_t DataqueuePeak(DataQueueType *p_queue, const void **StartAddr, x_size_t *size)
/*@ With (sg : StableGlobalState) (before : VarGlobalState)
         (old_data old_length : option Z) X
    Require safeExec(LastSeen(before), abs_dataqueue_peak(sg, p_queue), X) &&
      OutsideCritical(sg, before) *
      peak_data_slot(StartAddr, old_data) * peak_length_slot(size, old_length)
    Ensure
      (__return == -KERROR &&
        (exists after,
          safeExec(LastSeen(after), return(None), X) &&
        OutsideCritical(sg, after) *
        peak_data_slot(StartAddr, old_data) * peak_length_slot(size, old_length)))
      ||
      (__return == KOK &&
        (exists after (e : DataqueueElem),
          safeExec(LastSeen(after), return(Some(e)), X) &&
        OutsideCritical(sg, after) *
        peak_data_slot(StartAddr, Some(e.dq_data)) *
        peak_length_slot(size, Some(e.dq_length))))
*/
{
    x_base lock = 0;

    /* NULL_PARAM_CHECK(p_queue); latest log/count diagnostic omitted. */

    /* KPrintf("DataqueuePeak\n"); TrustBase debug removal. */

    /* Source-processing adaptation: protect the shared condition and element
     * reads in one critical section in this callee. The source acquired the
     * lock only after testing front != rear. */
    lock = CriticalAreaLock();
    /*@ Given observed */
    /*@ Assert exists (q : DataQueueAbs) saved,
      p_queue == p_queue@pre && StartAddr == StartAddr@pre && size == size@pre && lock == saved &&
      Crtos_RTrans(before, observed) && current_task_running(observed) &&
      safeExec(LastSeen(before), abs_dataqueue_peak(sg, p_queue), X) &&
      (observed.os_dataqueues.dataqueue_map)(p_queue) == Some(q) &&
      dataqueue_ready(q) &&
      InsideCritical(sg, observed) * store_dataqueue(p_queue, q) *
      wand(store_dataqueue(p_queue, q), os_inv(sg, observed)) *
      peak_data_slot(StartAddr, old_data) * peak_length_slot(size, old_length) */
    /*@ Given q saved */
    /*@ dataqueue_ready(q) && store_dataqueue(p_queue, q)
        which implies dataqueue_ready(q) && p_queue != 0 && addr_aligned(p_queue, 4) &&
          p_queue->front == q.dq_front && p_queue->rear == q.dq_rear &&
          p_queue->max_len == q.dq_max_len && p_queue->base == q.dq_base &&
          p_queue->sem_blank == q.dq_sem_blank && p_queue->sem_data == q.dq_sem_data &&
          CharArray::undef_full((char *)p_queue + 6, 2) * dataqueue_buffer(q) */
    if (p_queue->front != p_queue->rear) {
        
        /* Original lock position: lock = CriticalAreaLock(); */
        /*@ dataqueue_ready(q) && q.dq_front != q.dq_rear && dataqueue_buffer(q)
          which implies exists (e : DataqueueElem) (rest : list DataqueueElem),
            q.dq_slots == cons(e, rest) &&
            dataqueue_peak(q) == Some(e) &&
            dataqueue_slot(q.dq_base, q.dq_front, e) *
            wand(dataqueue_slot(q.dq_base, q.dq_front, e), dataqueue_buffer(q)) */
        /*@ Given e rest */
        /*@ dataqueue_slot(q.dq_base, q.dq_front, e)
          which implies
            store(field_addr(pointer_offset(q.dq_base, q.dq_front, struct DataElem), struct DataElem, data), void *, e.dq_data) *
            store(field_addr(pointer_offset(q.dq_base, q.dq_front, struct DataElem), struct DataElem, length), unsigned int, e.dq_length) */
        /*@ peak_data_slot(StartAddr, old_data) * peak_length_slot(size, old_length)
          which implies undef_data_at(StartAddr) * undef_data_at(size) */
        DataElemType *pElem = &(p_queue->base[p_queue->front]);
        *StartAddr = pElem->data;
        *size = pElem->length;
        /*@ Assert
          p_queue == p_queue@pre && StartAddr == StartAddr@pre && size == size@pre &&
          pElem == pointer_offset(q.dq_base, q.dq_front, struct DataElem) && lock == saved &&
          safeExec(LastSeen(observed), return(Some(e)), X) && Crtos_GTrans(observed, observed) &&
          InsideCritical(sg, observed) * os_inv(sg, observed) *
          peak_data_slot(StartAddr, Some(e.dq_data)) * peak_length_slot(size, Some(e.dq_length)) */
        CriticalAreaUnLock(lock);
        return EOK;
    } else {
        /*@ Assert p_queue == p_queue@pre && StartAddr == StartAddr@pre && size == size@pre && lock == saved &&
          safeExec(LastSeen(observed), return(None), X) && Crtos_GTrans(observed, observed) &&
          InsideCritical(sg, observed) * os_inv(sg, observed) *
          peak_data_slot(StartAddr, old_data) * peak_length_slot(size, old_length) */
        CriticalAreaUnLock(lock);
        return -ERROR;
    }
}
