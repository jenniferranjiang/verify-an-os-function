/*
* Copyright (c) 2020 AIIT XUOS Lab
* XiUOS is licensed under Mulan PSL v2.
* You can use this software according to the terms and conditions of the Mulan PSL v2.
* You may obtain a copy of Mulan PSL v2 at:
*        http://license.coscl.org.cn/MulanPSL2
* THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
* EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
* MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
* See the Mulan PSL v2 for more details.
*/

/**
* @file:    assign_roundrobin.c
* @brief:   ready table and timeslice functions definitions of remain ticks first scheduler algorithm
* @version: 1.0
* @author:  AIIT XUOS Lab
* @date:    2020/3/15
*
*/

/* Stage 1, non-SMP ILP32. Init uses unpublished caller-owned fields;
 * Insert is IC; Update is the non-nested tick ISR/IC model.
 * NULL_PARAM_CHECK diagnostics omitted; all actual null guards retained.
 */
#include "round_robin_logic.h"
void RoundRobinRemainTaskTimesliceInit(struct TaskDescriptor *task)
/*@ general_init
 Require task != 0 &&
   undef_data_at(&(task->task_dync_sched_member.origin_timeslice)) *
   undef_data_at(&(task->task_dync_sched_member.rest_timeslice))
 Ensure task->task_dync_sched_member.origin_timeslice == 10 &&
   task->task_dync_sched_member.rest_timeslice == 10
*/
/*@ null_init Require task == 0 && emp Ensure emp */
{
    /* NULL_PARAM_CHECK(task): TB-MODEL diagnostics omitted. */
    if (task == NONE)
        return;

    task->task_dync_sched_member.origin_timeslice = 10;
	task->task_dync_sched_member.rest_timeslice = 10;
}


void RoundRobinRemainReadyVectorInsert(struct TaskDescriptor *task, struct OsAssignReadyVector* ready_table)
/*@ general_ic
 With (sg : StableGlobalState) (st : VarGlobalState) (desc : TaskDescriptorAbs)
 Require task != 0 && ready_table == assign_ready_vector_addr(sg) && ready_table != 0 &&
   st.os_tasks.task_desc_map(task) == Some(desc) &&
   task_fields(sg, st) * assign_ready_pending(sg, st) * occupy_dll_node(sched_link_of(task))
 Ensure exists after, rr_insert_effect(true, task, desc, st, after) &&
   task_fields(sg, after) * assign_ready_pending(sg, after)
*/
/*@ null_ic Require (task == 0 || ready_table == 0) && emp Ensure emp */
{
    DoubleLinklistType* node = NONE;
	DoubleLinklistType* tail = NONE;
	struct TaskDescriptor *tmp = NONE;

    /* NULL_PARAM_CHECK(task): TB-MODEL diagnostics omitted. */
    /* NULL_PARAM_CHECK(ready_table): TB-MODEL diagnostics omitted. */
    if (task == NONE || ready_table == NONE)
        return;

    if ( task->task_dync_sched_member.advance_cnt < KTASK_MAX_ADVANCE_PROCESS_TIME ) {
		for (node = ready_table->priority_ready_vector[task->task_dync_sched_member.cur_prio].node_next;
             node != &ready_table->priority_ready_vector[task->task_dync_sched_member.cur_prio]; node = node->node_next) {
			tmp = CONTAINER_OF_TASK_SCHED(node);
			if (task->task_dync_sched_member.rest_timeslice < tmp->task_dync_sched_member.rest_timeslice) {
				break;
			}
		}

		if ( node != &ready_table->priority_ready_vector[task->task_dync_sched_member.cur_prio]) {
			DoubleLinkListInsertNodeBefore(node, &(task->task_dync_sched_member.sched_link));
		} else {
			tail = ready_table->priority_ready_vector[task->task_dync_sched_member.cur_prio].node_prev;
			DoubleLinkListInsertNodeAfter(tail, &(task->task_dync_sched_member.sched_link));
		}
	} else {
		tail = ready_table->priority_ready_vector[task->task_dync_sched_member.cur_prio].node_prev;
		DoubleLinkListInsertNodeAfter(tail, &(task->task_dync_sched_member.sched_link));
	}

}

void RoundRobinRemainTaskTimesliceUpdate(struct TaskDescriptor *task)
/*@ general_ic
 With (sg : StableGlobalState) (st : VarGlobalState) (desc : TaskDescriptorAbs)
 Require task != 0 && st.os_tasks.task_desc_map(task) == Some(desc) && os_heap(sg, st)
 Ensure os_heap(sg, rr_timeslice_after(true, task, desc, st))
*/
/*@ stable_ic <= general_ic
 With (sg : StableGlobalState) (st : VarGlobalState) (desc : TaskDescriptorAbs)
 Require task != 0 && st.os_tasks.task_desc_map(task) == Some(desc) && os_inv(sg, st)
 Ensure os_inv(sg, rr_timeslice_after(true, task, desc, st))
*/
/*@ null_ic Require task == 0 && emp Ensure emp */
{
    /* NULL_PARAM_CHECK(task): TB-MODEL diagnostics omitted. */
    if (task == NONE)
        return;

    -- task->task_dync_sched_member.rest_timeslice;
    if (task->task_dync_sched_member.rest_timeslice == 0)
    {
        if ( task->task_dync_sched_member.advance_cnt < KTASK_MAX_ADVANCE_PROCESS_TIME ) {
			task->task_dync_sched_member.advance_cnt++;
		}

        task->task_dync_sched_member.rest_timeslice = task->task_dync_sched_member.origin_timeslice;

        /* DO_KTASK_ASSIGN: TB-MODEL empty critical section; nested IC lock/unlock omitted. */;
    }
}
