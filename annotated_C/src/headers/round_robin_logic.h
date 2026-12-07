#ifndef CRTOS_ROUND_ROBIN_LOGIC_H
#define CRTOS_ROUND_ROBIN_LOGIC_H
#include "m_semaphore.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.assign.RoundRobin */
/*@ Import Coq Import DLL */
/*@ Extern Coq addr := Z */
/*@ Extern Coq (StableGlobalState :: *) (VarGlobalState :: *)
 (TaskDescriptorAbs :: *)
 (TaskState :: *) (DL_Node :: * => *) (option :: * => *) */
/*@ Extern Coq Record TaskState { task_desc_map: addr -> option TaskDescriptorAbs; } */
/*@ Extern Coq Record VarGlobalState { os_tasks: TaskState; } */
/*@ Extern Coq
 (Some : {A} -> A -> option A)
 (true : bool) (false : bool)
 (os_heap : StableGlobalState -> VarGlobalState -> Assertion)
 (os_inv : StableGlobalState -> VarGlobalState -> Assertion)
 (task_fields : StableGlobalState -> VarGlobalState -> Assertion)
 (assign_ready_pending : StableGlobalState -> VarGlobalState -> Assertion)
 (assign_ready_vector_addr : StableGlobalState -> addr)
 (sched_link_of : addr -> addr)
 (occupy_dll_node : addr -> Assertion)
 (rr_timeslice_after : bool -> addr -> TaskDescriptorAbs -> VarGlobalState -> VarGlobalState)
 (rr_insert_effect : bool -> addr -> TaskDescriptorAbs -> VarGlobalState -> VarGlobalState -> Prop)
 (addr_aligned : addr -> Z -> Prop)
 (Build_DL_Node : {A} -> A -> addr -> DL_Node A)
 (store_dll : {A} -> (addr -> A -> Assertion) -> addr -> list(DL_Node A) -> Assertion)
 (dll_insert_anchor : {A} -> addr -> list(DL_Node A) -> addr -> Prop)
 (dll_insert_after_dispatch : {A} -> addr -> list(DL_Node A) -> addr -> DL_Node A -> list(DL_Node A))
 (dll_insert_before_dispatch : {A} -> addr -> list(DL_Node A) -> addr -> DL_Node A -> list(DL_Node A))
*/
/* reused-spec: m_double_linklist.h, dispatch_case; unchanged. */
void DoubleLinkListInsertNodeBefore(
  DoubleLinklistType *linklist, DoubleLinklistType *linklist_node)
/*@ dispatch_case
    With {A} (storeA: Z -> A -> Assertion)
             (head: Z) (nodes: list(DL_Node A)) (inserted_data: A)
    Require dll_insert_anchor(head, nodes, linklist) &&
            linklist_node != 0 &&
            store_dll(storeA, head, nodes) *
            storeA(linklist_node, inserted_data) *
            occupy_dll_node(linklist_node)
    Ensure store_dll(
             storeA, head,
             dll_insert_before_dispatch(
               head, nodes, linklist,
               Build_DL_Node(inserted_data, linklist_node)))
*/
;

void DoubleLinkListInsertNodeAfter(
  DoubleLinklistType *linklist, DoubleLinklistType *linklist_node)
/*@ dispatch_case
    With {A} (storeA: addr -> A -> Assertion)
             (nodes: list(DL_Node A)) (a: A) (head: addr)
    Require dll_insert_anchor(head, nodes, linklist) &&
            linklist_node != 0 &&
            store_dll(storeA, head, nodes) *
            storeA(linklist_node, a) *
            occupy_dll_node(linklist_node)
    Ensure store_dll(
             storeA, head,
             dll_insert_after_dispatch(
               head, nodes, linklist,
               Build_DL_Node(a, linklist_node)))
*/
;

/* TB-API CONTAINER_OF: address conversion only, no memory permission. */
struct TaskDescriptor *CONTAINER_OF_TASK_SCHED(DoubleLinklistType *p)
/*@ With task
 Require addr_aligned(task, ALIGN_SIZE) && p == sched_link_of(task) && emp
 Ensure __return == task && p == &(__return->task_dync_sched_member.sched_link) && emp
*/;
#endif
