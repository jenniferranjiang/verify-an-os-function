From SimpleC.Verification Require Import VCPrelude.
Require Import CRTOS_Verify.lib.common.CrtosConstants.
Require Import Coq.ZArith.ZArith Coq.Lists.List.
From SimpleC.SL Require Import Mem.
Require Import CRTOS_Verify.lib.mutex.KMutexDelete.
Import IDNode DLL Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.mutex.KMutexReleaseAllByHolder.
Require Import CRTOS_Verify.lib.mutex.MutexRuntime.
Require Import CRTOS_Verify.VC.mutex.KMutexReleaseAllByHolder_lib.
Local Open Scope sac.

(*----- Function KMutexReleaseAllByHolder -----*)

Definition KMutexReleaseAllByHolder_safety_wit_1_nonnull_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task <> NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_2_null :=
forall (task: Z)  (PreH1 : (task = NULL_PTR)),
  ((( &( "node" ) )) # Ptr  |->_)
  **  ((( &( "task" ) )) # Ptr  |-> task)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_3_nonnull_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task <> NULL_PTR)),
  ((( &( "mutex" ) )) # Ptr  |->_)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_4_null :=
forall (task: Z)  (PreH1 : (task = NULL_PTR)),
  ((( &( "mutex" ) )) # Ptr  |->_)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_5_nonnull_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task <> NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_6_null :=
forall (task: Z)  (PreH1 : (task = NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |->_)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_7_nonnull_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (task <> NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (os_inv sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_8_null :=
forall (task: Z)  (PreH1 : (NULL_PTR = 0)) (PreH2 : (task = NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_9_nonnull_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (task <> NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (os_inv sg before )
|--
  “ False ”
.

Definition KMutexReleaseAllByHolder_safety_wit_10_null :=
forall (task: Z)  (PreH1 : (task <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (task = NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
|--
  “ False ”
.

Definition KMutexReleaseAllByHolder_safety_wit_11_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_mutex: Z) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z)  (PreH1 : (node = ( &( "k_mutex_list" ) ))) (PreH2 : (task <> 0)) (PreH3 : (os_world_wf sg before )) (PreH4 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH5 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH6 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH7 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH8 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH9 : (node <> ( &( "k_mutex_list" ) ))),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "mutex" ) )) # Ptr  |-> carry_mutex)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
  **  (os_inv sg current )
|--
  “ False ”
.

Definition KMutexReleaseAllByHolder_safety_wit_12_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z)  (PreH1 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH2 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH3 : ((original.(mutex_holder) ) = task)) (PreH4 : (retval = (original.(mutex_addr) ))) (PreH5 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH6 : (addr_aligned retval ALIGN_SIZE )) (PreH7 : (task <> 0)) (PreH8 : (os_world_wf sg before )) (PreH9 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH10 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH11 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH12 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH13 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH14 : (node <> ( &( "k_mutex_list" ) ))) (PreH15 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) (zero_state)) )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_13_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 <> 0)) (PreH2 : (retval_2 = 0)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH4 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH5 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH6 : ((original.(mutex_holder) ) = task)) (PreH7 : (retval = (original.(mutex_addr) ))) (PreH8 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH9 : (addr_aligned retval ALIGN_SIZE )) (PreH10 : (task <> 0)) (PreH11 : (os_world_wf sg before )) (PreH12 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH13 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH14 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH15 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH16 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH17 : (node <> ( &( "k_mutex_list" ) ))) (PreH18 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((@store_dll Z) (pure_suspend_sched_link ((((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail))))) (released)).(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ False ”
.

Definition KMutexReleaseAllByHolder_safety_wit_14_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 = 0)) (PreH2 : (retval_2 = 1)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH4 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH5 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH6 : ((original.(mutex_holder) ) = task)) (PreH7 : (retval = (original.(mutex_addr) ))) (PreH8 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH9 : (addr_aligned retval ALIGN_SIZE )) (PreH10 : (task <> 0)) (PreH11 : (os_world_wf sg before )) (PreH12 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH13 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH14 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH15 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH16 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH17 : (node <> ( &( "k_mutex_list" ) ))) (PreH18 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((@store_dll Z) (pure_suspend_sched_link ((((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail))))) (released)).(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ False ”
.

Definition KMutexReleaseAllByHolder_safety_wit_15_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH2 : (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255)))) (PreH3 : (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current)))) (PreH4 : (retval_2 <> 0)) (PreH5 : (retval_2 = 1)) (PreH6 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH7 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH8 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH9 : ((original.(mutex_holder) ) = task)) (PreH10 : (retval = (original.(mutex_addr) ))) (PreH11 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH12 : (addr_aligned retval ALIGN_SIZE )) (PreH13 : (task <> 0)) (PreH14 : (os_world_wf sg before )) (PreH15 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH16 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH17 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH18 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH19 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH20 : (node <> ( &( "k_mutex_list" ) ))) (PreH21 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition KMutexReleaseAllByHolder_safety_wit_16_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH2 : (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255)))) (PreH3 : (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current)))) (PreH4 : (retval_2 <> 0)) (PreH5 : (retval_2 = 1)) (PreH6 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH7 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH8 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH9 : ((original.(mutex_holder) ) = task)) (PreH10 : (retval = (original.(mutex_addr) ))) (PreH11 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH12 : (addr_aligned retval ALIGN_SIZE )) (PreH13 : (task <> 0)) (PreH14 : (os_world_wf sg before )) (PreH15 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH16 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH17 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH18 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH19 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH20 : (node <> ( &( "k_mutex_list" ) ))) (PreH21 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ (255 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 255) ”
.

Definition KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task <> NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (os_inv sg before )
|--
  “ (NULL_PTR = 0) ”
  &&  “ (task <> NULL_PTR) ”
  &&  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (os_inv sg before )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task <> NULL_PTR)),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task <> NULL_PTR)),
  (NULL_PTR = 0)
.

Definition KMutexReleaseAllByHolder_entail_wit_2_null :=
(
forall (task: Z)  (PreH1 : (task = NULL_PTR)),
  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
|--
  “ (NULL_PTR = 0) ”
  &&  “ (task = NULL_PTR) ”
  &&  ((( &( "waiter" ) )) # Ptr  |-> 0)
  **  ((( &( "mutex" ) )) # Ptr  |-> 0)
  **  ((( &( "node" ) )) # Ptr  |-> 0)
  **  ((( &( "task" ) )) # Ptr  |-> task)
) \/
(
forall (task: Z)  (PreH1 : (task = NULL_PTR)),
  TT && emp 
|--
  “ (NULL_PTR = 0) ”
  &&  emp
).

Definition KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1 :=
forall (task: Z)  (PreH1 : (task = NULL_PTR)),
  (NULL_PTR = 0)
.

Definition KMutexReleaseAllByHolder_entail_wit_3_1_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (first: Z)  (PreH1 : (os_world_wf sg before )) (PreH2 : ((before.(os_mutexes) ) = (@nil MutexAbs))) (PreH3 : (first = ( &( "k_mutex_list" ) ))) (PreH4 : (task <> 0)) (PreH5 : (NULL_PTR = 0)) (PreH6 : (task <> NULL_PTR)),
  ((&(( &( "k_mutex_list" ) )->ₛ "node_next")) # Ptr  |-> first)
  **  (wand (store_ptr (&(( &( "k_mutex_list" ) )->ₛ "node_next")) (first)) (os_inv (sg) (before)) )
  **  ((( &( "node" ) )) # Ptr  |-> first)
|--
  (EX (prefix: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current: VarGlobalState)  (released: VarGlobalState) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = (@nil MutexAbs)) ”
  &&  ((( &( "node" ) )) # Ptr  |-> ( &( "k_mutex_list" ) ))
  **  (os_inv sg current ))
  ||
  (EX (prefix: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current: VarGlobalState)  (released: VarGlobalState)  (original: MutexAbs)  (tail: (@list MutexAbs))  (node: Z) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  ((( &( "node" ) )) # Ptr  |-> node)
  **  (os_inv sg current ))
.

Definition KMutexReleaseAllByHolder_entail_wit_3_2_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (first: Z) (front: MutexAbs) (tail: (@list MutexAbs))  (PreH1 : (os_world_wf sg before )) (PreH2 : ((before.(os_mutexes) ) = ((@cons MutexAbs) (front) (tail)))) (PreH3 : (first = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH4 : (first <> ( &( "k_mutex_list" ) ))) (PreH5 : (task <> 0)) (PreH6 : (NULL_PTR = 0)) (PreH7 : (task <> NULL_PTR)),
  ((&(( &( "k_mutex_list" ) )->ₛ "node_next")) # Ptr  |-> first)
  **  (wand (store_ptr (&(( &( "k_mutex_list" ) )->ₛ "node_next")) (first)) (os_inv (sg) (before)) )
  **  ((( &( "node" ) )) # Ptr  |-> first)
|--
  (EX (prefix: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current: VarGlobalState)  (released: VarGlobalState) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = (@nil MutexAbs)) ”
  &&  ((( &( "node" ) )) # Ptr  |-> ( &( "k_mutex_list" ) ))
  **  (os_inv sg current ))
  ||
  (EX (prefix: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current: VarGlobalState)  (released: VarGlobalState)  (original: MutexAbs)  (tail_2: (@list MutexAbs))  (node: Z) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail_2))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  ((( &( "node" ) )) # Ptr  |-> node)
  **  (os_inv sg current ))
.

Definition KMutexReleaseAllByHolder_entail_wit_4_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z)  (PreH1 : (node <> ( &( "k_mutex_list" ) ))) (PreH2 : (task <> 0)) (PreH3 : (os_world_wf sg before )) (PreH4 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH5 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH6 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH7 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH8 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH9 : (node <> ( &( "k_mutex_list" ) ))),
  (os_inv sg current )
|--
  EX (original_2: MutexAbs)  (tail_2: (@list MutexAbs)) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original_2) (tail_2))) ”
  &&  “ (node = &(((original_2.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original_2.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z)  (PreH1 : (node <> ( &( "k_mutex_list" ) ))) (PreH2 : (task <> 0)) (PreH3 : (os_world_wf sg before )) (PreH4 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH5 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH6 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH7 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH8 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH9 : (node <> ( &( "k_mutex_list" ) ))),
  TT && emp 
|--
  EX (original_2: MutexAbs) ,
  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link") = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  emp
).

Definition KMutexReleaseAllByHolder_entail_wit_5_1_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z) (retval_3: Z) (after: VarGlobalState)  (PreH1 : (retval_3 = KOK)) (PreH2 : (linklist_resume_head_effect &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover after )) (PreH3 : (os_world_wf sg handover )) (PreH4 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH7 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH8 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH9 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH10 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH11 : (addr_aligned target ALIGN_SIZE )) (PreH12 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH13 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH14 : (addr_aligned target ALIGN_SIZE )) (PreH15 : (retval_2 = 0)) (PreH16 : (retval_2 = 0)) (PreH17 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH18 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH19 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH20 : ((original.(mutex_holder) ) = task)) (PreH21 : (retval = (original.(mutex_addr) ))) (PreH22 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH23 : (addr_aligned retval ALIGN_SIZE )) (PreH24 : (task <> 0)) (PreH25 : (os_world_wf sg before )) (PreH26 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH27 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH28 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH29 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH30 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH31 : (node <> ( &( "k_mutex_list" ) ))) (PreH32 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg after )
|--
  EX (post: VarGlobalState)  (committed: VarGlobalState)  (finished: MutexAbs) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed ) ”
  &&  “ ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed))) ”
  &&  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  (os_inv sg post )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z) (retval_3: Z) (after: VarGlobalState)  (PreH1 : (retval_3 = KOK)) (PreH2 : (linklist_resume_head_effect &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover after )) (PreH3 : (os_world_wf sg handover )) (PreH4 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH5 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH6 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH7 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH8 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH9 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH10 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH11 : (addr_aligned target ALIGN_SIZE )) (PreH12 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH13 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH14 : (addr_aligned target ALIGN_SIZE )) (PreH15 : (retval_2 = 0)) (PreH16 : (retval_2 = 0)) (PreH17 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH18 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH19 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH20 : ((original.(mutex_holder) ) = task)) (PreH21 : (retval = (original.(mutex_addr) ))) (PreH22 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH23 : (addr_aligned retval ALIGN_SIZE )) (PreH24 : (task <> 0)) (PreH25 : (os_world_wf sg before )) (PreH26 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH27 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH28 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH29 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH30 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH31 : (node <> ( &( "k_mutex_list" ) ))) (PreH32 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg after )
|--
  EX (committed: VarGlobalState)  (finished: MutexAbs) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed ) ”
  &&  “ ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  (os_inv sg (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)) )
).

Definition KMutexReleaseAllByHolder_entail_wit_5_2_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH3 : (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255)))) (PreH4 : (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current)))) (PreH5 : (retval_2 <> 0)) (PreH6 : (retval_2 = 1)) (PreH7 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH8 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH9 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH10 : ((original.(mutex_holder) ) = task)) (PreH11 : (retval = (original.(mutex_addr) ))) (PreH12 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH13 : (addr_aligned retval ALIGN_SIZE )) (PreH14 : (task <> 0)) (PreH15 : (os_world_wf sg before )) (PreH16 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH17 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH18 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH19 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH20 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH21 : (node <> ( &( "k_mutex_list" ) ))) (PreH22 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg empty_state )
|--
  EX (post: VarGlobalState)  (committed: VarGlobalState)  (finished: MutexAbs) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed ) ”
  &&  “ ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed))) ”
  &&  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  (os_inv sg post )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH2 : (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255)))) (PreH3 : (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current)))) (PreH4 : (retval_2 <> 0)) (PreH5 : (retval_2 = 1)) (PreH6 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH7 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH8 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH9 : ((original.(mutex_holder) ) = task)) (PreH10 : (retval = (original.(mutex_addr) ))) (PreH11 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH12 : (addr_aligned retval ALIGN_SIZE )) (PreH13 : (task <> 0)) (PreH14 : (os_world_wf sg before )) (PreH15 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH16 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH17 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH18 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH19 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH20 : (node <> ( &( "k_mutex_list" ) ))) (PreH21 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg empty_state )
|--
  EX (committed: VarGlobalState)  (finished: MutexAbs) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed ) ”
  &&  “ ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  (os_inv sg (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)) )
).

Definition KMutexReleaseAllByHolder_entail_wit_6_1_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (next: Z) (node: Z) (mutex: Z) (front: MutexAbs) (rest: (@list MutexAbs))  (PreH1 : (tail = ((@cons MutexAbs) (front) (rest)))) (PreH2 : (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH3 : (next <> ( &( "k_mutex_list" ) ))) (PreH4 : (task <> 0)) (PreH5 : (os_world_wf sg before )) (PreH6 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH7 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH8 : (node <> ( &( "k_mutex_list" ) ))) (PreH9 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH10 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH11 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH12 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH13 : (mutex = (original.(mutex_addr) ))),
  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (post)) )
|--
  (EX (prefix_2: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix))) (released_2))) ”
  &&  “ (suffix = (@nil MutexAbs)) ”
  &&  ((( &( "node" ) )) # Ptr  |-> ( &( "k_mutex_list" ) ))
  **  (os_inv sg current_2 ))
  ||
  (EX (prefix_2: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState)  (original_2: MutexAbs)  (tail_2: (@list MutexAbs))  (node_2: Z) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix))) (released_2))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original_2) (tail_2))) ”
  &&  “ (node_2 = &(((original_2.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node_2 <> ( &( "k_mutex_list" ) )) ”
  &&  ((( &( "node" ) )) # Ptr  |-> node_2)
  **  (os_inv sg current_2 ))
.

Definition KMutexReleaseAllByHolder_entail_wit_6_2_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (next: Z) (node: Z) (mutex: Z)  (PreH1 : (tail = (@nil MutexAbs))) (PreH2 : (next = ( &( "k_mutex_list" ) ))) (PreH3 : (task <> 0)) (PreH4 : (os_world_wf sg before )) (PreH5 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH6 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH7 : (node <> ( &( "k_mutex_list" ) ))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH9 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH10 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH11 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH12 : (mutex = (original.(mutex_addr) ))),
  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (post)) )
|--
  (EX (prefix_2: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix))) (released_2))) ”
  &&  “ (suffix = (@nil MutexAbs)) ”
  &&  ((( &( "node" ) )) # Ptr  |-> ( &( "k_mutex_list" ) ))
  **  (os_inv sg current_2 ))
  ||
  (EX (prefix_2: (@list MutexAbs))  (suffix: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState)  (original_2: MutexAbs)  (tail_2: (@list MutexAbs))  (node_2: Z) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix))) (released_2))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original_2) (tail_2))) ”
  &&  “ (node_2 = &(((original_2.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node_2 <> ( &( "k_mutex_list" ) )) ”
  &&  ((( &( "node" ) )) # Ptr  |-> node_2)
  **  (os_inv sg current_2 ))
.

Definition KMutexReleaseAllByHolder_entail_wit_6_3_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (next: Z) (node: Z) (retval: Z) (front: MutexAbs) (rest: (@list MutexAbs))  (PreH1 : (tail = ((@cons MutexAbs) (front) (rest)))) (PreH2 : (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH3 : (next <> ( &( "k_mutex_list" ) ))) (PreH4 : ((original.(mutex_holder) ) <> task)) (PreH5 : (retval = (original.(mutex_addr) ))) (PreH6 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH7 : (addr_aligned retval ALIGN_SIZE )) (PreH8 : (task <> 0)) (PreH9 : (os_world_wf sg before )) (PreH10 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH11 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH12 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH13 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH14 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH15 : (node <> ( &( "k_mutex_list" ) ))) (PreH16 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (current)) )
|--
  (EX (prefix_2: (@list MutexAbs))  (suffix_2: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix_2))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix_2))) (released_2))) ”
  &&  “ (suffix_2 = (@nil MutexAbs)) ”
  &&  ((( &( "node" ) )) # Ptr  |-> ( &( "k_mutex_list" ) ))
  **  (os_inv sg current_2 ))
  ||
  (EX (prefix_2: (@list MutexAbs))  (suffix_2: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState)  (original_2: MutexAbs)  (tail_2: (@list MutexAbs))  (node_2: Z) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix_2))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix_2))) (released_2))) ”
  &&  “ (suffix_2 = ((@cons MutexAbs) (original_2) (tail_2))) ”
  &&  “ (node_2 = &(((original_2.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node_2 <> ( &( "k_mutex_list" ) )) ”
  &&  ((( &( "node" ) )) # Ptr  |-> node_2)
  **  (os_inv sg current_2 ))
.

Definition KMutexReleaseAllByHolder_entail_wit_6_4_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (next: Z) (node: Z) (retval: Z)  (PreH1 : (tail = (@nil MutexAbs))) (PreH2 : (next = ( &( "k_mutex_list" ) ))) (PreH3 : ((original.(mutex_holder) ) <> task)) (PreH4 : (retval = (original.(mutex_addr) ))) (PreH5 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH6 : (addr_aligned retval ALIGN_SIZE )) (PreH7 : (task <> 0)) (PreH8 : (os_world_wf sg before )) (PreH9 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH10 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH11 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH12 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH13 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH14 : (node <> ( &( "k_mutex_list" ) ))) (PreH15 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "node" ) )) # Ptr  |-> next)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (current)) )
|--
  (EX (prefix_2: (@list MutexAbs))  (suffix_2: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix_2))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix_2))) (released_2))) ”
  &&  “ (suffix_2 = (@nil MutexAbs)) ”
  &&  ((( &( "node" ) )) # Ptr  |-> ( &( "k_mutex_list" ) ))
  **  (os_inv sg current_2 ))
  ||
  (EX (prefix_2: (@list MutexAbs))  (suffix_2: (@list MutexAbs))  (current_2: VarGlobalState)  (released_2: VarGlobalState)  (original_2: MutexAbs)  (tail_2: (@list MutexAbs))  (node_2: Z) ,
  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix_2) (suffix_2))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix_2) (before)) released_2 ) ”
  &&  “ (current_2 = (replace_mutexes (((@app MutexAbs) ((released_2.(os_mutexes) )) (suffix_2))) (released_2))) ”
  &&  “ (suffix_2 = ((@cons MutexAbs) (original_2) (tail_2))) ”
  &&  “ (node_2 = &(((original_2.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node_2 <> ( &( "k_mutex_list" ) )) ”
  &&  ((( &( "node" ) )) # Ptr  |-> node_2)
  **  (os_inv sg current_2 ))
.

Definition KMutexReleaseAllByHolder_return_wit_1_null :=
forall (task: Z)  (PreH1 : (task = 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (task = NULL_PTR)),
  TT && emp 
|--
  TT && emp 
.

Definition KMutexReleaseAllByHolder_return_wit_2_live :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState)  (PreH1 : (task <> 0)) (PreH2 : (os_world_wf sg before )) (PreH3 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH4 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH5 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH6 : (suffix = (@nil MutexAbs))),
  (os_inv sg current )
|--
  EX (after: VarGlobalState) ,
  “ (mutex_release_all_by_holder_effect task before after ) ”
  &&  (os_inv sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState)  (PreH1 : (task <> 0)) (PreH2 : (os_world_wf sg before )) (PreH3 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH4 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH5 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH6 : (suffix = (@nil MutexAbs))),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ (mutex_release_all_by_holder_effect task before (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) ((@nil MutexAbs)))) (released)) ) ”
  &&  emp
).

Definition KMutexReleaseAllByHolder_partial_solve_wit_1_nonnull_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z)  (PreH1 : (task <> 0)) (PreH2 : (NULL_PTR = 0)) (PreH3 : (task <> NULL_PTR)),
  (os_inv sg before )
|--
  “ (task <> 0) ”
  &&  “ (NULL_PTR = 0) ”
  &&  “ (task <> NULL_PTR) ”
  &&  (os_inv sg before )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_2_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z)  (PreH1 : (task <> 0)) (PreH2 : (os_world_wf sg before )) (PreH3 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH4 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH5 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH6 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH7 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH8 : (node <> ( &( "k_mutex_list" ) ))) (PreH9 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg current )
|--
  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  (os_inv sg current )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : (retval = (original.(mutex_addr) ))) (PreH2 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH3 : (addr_aligned retval ALIGN_SIZE )) (PreH4 : (task <> 0)) (PreH5 : (os_world_wf sg before )) (PreH6 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH7 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH8 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH9 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH10 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH11 : (node <> ( &( "k_mutex_list" ) ))) (PreH12 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
  **  (os_inv sg current )
|--
  “ (((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)).(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : (retval = (original.(mutex_addr) ))) (PreH2 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH3 : (addr_aligned retval ALIGN_SIZE )) (PreH4 : (task <> 0)) (PreH5 : (os_world_wf sg before )) (PreH6 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH7 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH8 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH9 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH10 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH11 : (node <> ( &( "k_mutex_list" ) ))) (PreH12 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
  **  (os_inv sg current )
|--
  “ ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) ”
).

Definition KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : (retval = (original.(mutex_addr) ))) (PreH2 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH3 : (addr_aligned retval ALIGN_SIZE )) (PreH4 : (task <> 0)) (PreH5 : (os_world_wf sg before )) (PreH6 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH7 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH8 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH9 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH10 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH11 : (node <> ( &( "k_mutex_list" ) ))) (PreH12 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
  **  (os_inv sg current )
|--
  “ ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) ”
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_3_live_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : (retval = (original.(mutex_addr) ))) (PreH2 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH3 : (addr_aligned retval ALIGN_SIZE )) (PreH4 : (task <> 0)) (PreH5 : (os_world_wf sg before )) (PreH6 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH7 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH8 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH9 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH10 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH11 : (node <> ( &( "k_mutex_list" ) ))) (PreH12 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> retval)
  **  (os_inv sg current )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg current )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_3_live := KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure -> KMutexReleaseAllByHolder_partial_solve_wit_3_live_aux.

Definition KMutexReleaseAllByHolder_partial_solve_wit_4_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (retval = (original.(mutex_addr) ))) (PreH3 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH4 : (addr_aligned retval ALIGN_SIZE )) (PreH5 : (task <> 0)) (PreH6 : (os_world_wf sg before )) (PreH7 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH9 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH10 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH11 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH12 : (node <> ( &( "k_mutex_list" ) ))) (PreH13 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_5_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_holder) ) <> task)) (PreH2 : (retval = (original.(mutex_addr) ))) (PreH3 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH4 : (addr_aligned retval ALIGN_SIZE )) (PreH5 : (task <> 0)) (PreH6 : (os_world_wf sg before )) (PreH7 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH9 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH10 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH11 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH12 : (node <> ( &( "k_mutex_list" ) ))) (PreH13 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_holder) ) <> task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) <> task)) (PreH3 : (retval = (original.(mutex_addr) ))) (PreH4 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH5 : (addr_aligned retval ALIGN_SIZE )) (PreH6 : (task <> 0)) (PreH7 : (os_world_wf sg before )) (PreH8 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH9 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH10 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH11 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH12 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH13 : (node <> ( &( "k_mutex_list" ) ))) (PreH14 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg current )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ (((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)).(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (tail))) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_holder) ) <> task)) (PreH2 : (retval = (original.(mutex_addr) ))) (PreH3 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH4 : (addr_aligned retval ALIGN_SIZE )) (PreH5 : (task <> 0)) (PreH6 : (os_world_wf sg before )) (PreH7 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH9 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH10 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH11 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH12 : (node <> ( &( "k_mutex_list" ) ))) (PreH13 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg current )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ ((current.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (tail))) ”
).

Definition KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_holder) ) <> task)) (PreH2 : (retval = (original.(mutex_addr) ))) (PreH3 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH4 : (addr_aligned retval ALIGN_SIZE )) (PreH5 : (task <> 0)) (PreH6 : (os_world_wf sg before )) (PreH7 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH9 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH10 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH11 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH12 : (node <> ( &( "k_mutex_list" ) ))) (PreH13 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg current )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ ((current.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (tail))) ”
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_6_live_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) <> task)) (PreH3 : (retval = (original.(mutex_addr) ))) (PreH4 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH5 : (addr_aligned retval ALIGN_SIZE )) (PreH6 : (task <> 0)) (PreH7 : (os_world_wf sg before )) (PreH8 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH9 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH10 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH11 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH12 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH13 : (node <> ( &( "k_mutex_list" ) ))) (PreH14 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg current )
  **  ((( &( "node" ) )) # Ptr  |-> node)
|--
  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link") <> ( &( "k_mutex_list" ) )) ”
  &&  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link") = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ ((current.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (tail))) ”
  &&  “ ((original.(mutex_holder) ) <> task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((( &( "node" ) )) # Ptr  |-> &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))
  **  (os_inv sg current )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_6_live := KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure -> KMutexReleaseAllByHolder_partial_solve_wit_6_live_aux.

Definition KMutexReleaseAllByHolder_partial_solve_wit_7_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (next: Z) (node: Z) (retval: Z)  (PreH1 : (tail = (@nil MutexAbs))) (PreH2 : (next = ( &( "k_mutex_list" ) ))) (PreH3 : ((original.(mutex_holder) ) <> task)) (PreH4 : (retval = (original.(mutex_addr) ))) (PreH5 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH6 : (addr_aligned retval ALIGN_SIZE )) (PreH7 : (task <> 0)) (PreH8 : (os_world_wf sg before )) (PreH9 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH10 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH11 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH12 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH13 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH14 : (node <> ( &( "k_mutex_list" ) ))) (PreH15 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (current)) )
|--
  “ (tail = (@nil MutexAbs)) ”
  &&  “ (next = ( &( "k_mutex_list" ) )) ”
  &&  “ ((original.(mutex_holder) ) <> task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (current)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_8_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (next: Z) (node: Z) (retval: Z) (front: MutexAbs) (rest: (@list MutexAbs))  (PreH1 : (tail = ((@cons MutexAbs) (front) (rest)))) (PreH2 : (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH3 : (next <> ( &( "k_mutex_list" ) ))) (PreH4 : ((original.(mutex_holder) ) <> task)) (PreH5 : (retval = (original.(mutex_addr) ))) (PreH6 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH7 : (addr_aligned retval ALIGN_SIZE )) (PreH8 : (task <> 0)) (PreH9 : (os_world_wf sg before )) (PreH10 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH11 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH12 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH13 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH14 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH15 : (node <> ( &( "k_mutex_list" ) ))) (PreH16 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (current)) )
|--
  “ (tail = ((@cons MutexAbs) (front) (rest))) ”
  &&  “ (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (next <> ( &( "k_mutex_list" ) )) ”
  &&  “ ((original.(mutex_holder) ) <> task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (current)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_9_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_holder) ) = task)) (PreH2 : (retval = (original.(mutex_addr) ))) (PreH3 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH4 : (addr_aligned retval ALIGN_SIZE )) (PreH5 : (task <> 0)) (PreH6 : (os_world_wf sg before )) (PreH7 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH9 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH10 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH11 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH12 : (node <> ( &( "k_mutex_list" ) ))) (PreH13 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) = task)) (PreH3 : (retval = (original.(mutex_addr) ))) (PreH4 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH5 : (addr_aligned retval ALIGN_SIZE )) (PreH6 : (task <> 0)) (PreH7 : (os_world_wf sg before )) (PreH8 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH9 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH10 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH11 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH12 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH13 : (node <> ( &( "k_mutex_list" ) ))) (PreH14 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg current )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ (((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)).(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_holder) ) = task)) (PreH2 : (retval = (original.(mutex_addr) ))) (PreH3 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH4 : (addr_aligned retval ALIGN_SIZE )) (PreH5 : (task <> 0)) (PreH6 : (os_world_wf sg before )) (PreH7 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH9 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH10 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH11 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH12 : (node <> ( &( "k_mutex_list" ) ))) (PreH13 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg current )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) ”
).

Definition KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (carry_waiter: Z) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_holder) ) = task)) (PreH2 : (retval = (original.(mutex_addr) ))) (PreH3 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH4 : (addr_aligned retval ALIGN_SIZE )) (PreH5 : (task <> 0)) (PreH6 : (os_world_wf sg before )) (PreH7 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH9 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH10 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH11 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH12 : (node <> ( &( "k_mutex_list" ) ))) (PreH13 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg current )
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "waiter" ) )) # Ptr  |-> carry_waiter)
|--
  “ ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) ”
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_10_live_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_holder) ) = task)) (PreH3 : (retval = (original.(mutex_addr) ))) (PreH4 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH5 : (addr_aligned retval ALIGN_SIZE )) (PreH6 : (task <> 0)) (PreH7 : (os_world_wf sg before )) (PreH8 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH9 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH10 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH11 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH12 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH13 : (node <> ( &( "k_mutex_list" ) ))) (PreH14 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg current )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  (os_inv sg current )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_10_live := KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure -> KMutexReleaseAllByHolder_partial_solve_wit_10_live_aux.

Definition KMutexReleaseAllByHolder_partial_solve_wit_11_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z)  (PreH1 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH2 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH3 : ((original.(mutex_holder) ) = task)) (PreH4 : (retval = (original.(mutex_addr) ))) (PreH5 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH6 : (addr_aligned retval ALIGN_SIZE )) (PreH7 : (task <> 0)) (PreH8 : (os_world_wf sg before )) (PreH9 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH10 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH11 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH12 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH13 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH14 : (node <> ( &( "k_mutex_list" ) ))) (PreH15 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) (zero_state)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_12_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH3 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH4 : ((original.(mutex_holder) ) = task)) (PreH5 : (retval = (original.(mutex_addr) ))) (PreH6 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH7 : (addr_aligned retval ALIGN_SIZE )) (PreH8 : (task <> 0)) (PreH9 : (os_world_wf sg before )) (PreH10 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH11 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH12 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH13 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH14 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH15 : (node <> ( &( "k_mutex_list" ) ))) (PreH16 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg zero_state )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  (os_inv sg zero_state )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_13_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z)  (PreH1 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH2 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH3 : ((original.(mutex_holder) ) = task)) (PreH4 : (retval = (original.(mutex_addr) ))) (PreH5 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH6 : (addr_aligned retval ALIGN_SIZE )) (PreH7 : (task <> 0)) (PreH8 : (os_world_wf sg before )) (PreH9 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH10 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH11 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH12 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH13 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH14 : (node <> ( &( "k_mutex_list" ) ))) (PreH15 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link ((((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail))))) (released)).(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_14_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 = 0)) (PreH2 : (retval_2 = 0)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH4 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH5 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH6 : ((original.(mutex_holder) ) = task)) (PreH7 : (retval = (original.(mutex_addr) ))) (PreH8 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH9 : (addr_aligned retval ALIGN_SIZE )) (PreH10 : (task <> 0)) (PreH11 : (os_world_wf sg before )) (PreH12 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH13 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH14 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH15 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH16 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH17 : (node <> ( &( "k_mutex_list" ) ))) (PreH18 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((@store_dll Z) (pure_suspend_sched_link ((((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail))))) (released)).(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_15_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (retval_2 = 0)) (PreH4 : (retval_2 = 0)) (PreH5 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH6 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH7 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH8 : ((original.(mutex_holder) ) = task)) (PreH9 : (retval = (original.(mutex_addr) ))) (PreH10 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH11 : (addr_aligned retval ALIGN_SIZE )) (PreH12 : (task <> 0)) (PreH13 : (os_world_wf sg before )) (PreH14 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH15 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH16 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH17 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH18 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH19 : (node <> ( &( "k_mutex_list" ) ))) (PreH20 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
|--
  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_16_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : (retval_2 = 0)) (PreH4 : (retval_2 = 0)) (PreH5 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH6 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH7 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH8 : ((original.(mutex_holder) ) = task)) (PreH9 : (retval = (original.(mutex_addr) ))) (PreH10 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH11 : (addr_aligned retval ALIGN_SIZE )) (PreH12 : (task <> 0)) (PreH13 : (os_world_wf sg before )) (PreH14 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH15 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH16 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH17 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH18 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH19 : (node <> ( &( "k_mutex_list" ) ))) (PreH20 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
|--
  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (target)) = (sched_link_of (target))) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_17_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (addr_aligned target ALIGN_SIZE )) (PreH2 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH3 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH4 : (addr_aligned target ALIGN_SIZE )) (PreH5 : (retval_2 = 0)) (PreH6 : (retval_2 = 0)) (PreH7 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH8 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH9 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH10 : ((original.(mutex_holder) ) = task)) (PreH11 : (retval = (original.(mutex_addr) ))) (PreH12 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH13 : (addr_aligned retval ALIGN_SIZE )) (PreH14 : (task <> 0)) (PreH15 : (os_world_wf sg before )) (PreH16 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH17 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH18 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH19 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH20 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH21 : (node <> ( &( "k_mutex_list" ) ))) (PreH22 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_18_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (addr_aligned target ALIGN_SIZE )) (PreH3 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH4 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH5 : (addr_aligned target ALIGN_SIZE )) (PreH6 : (retval_2 = 0)) (PreH7 : (retval_2 = 0)) (PreH8 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH9 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH10 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH11 : ((original.(mutex_holder) ) = task)) (PreH12 : (retval = (original.(mutex_addr) ))) (PreH13 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH14 : (addr_aligned retval ALIGN_SIZE )) (PreH15 : (task <> 0)) (PreH16 : (os_world_wf sg before )) (PreH17 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH18 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH19 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH20 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH21 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH22 : (node <> ( &( "k_mutex_list" ) ))) (PreH23 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg zero_state )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  (os_inv sg zero_state )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_19_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH3 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH4 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH5 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH6 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH7 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH11 : (addr_aligned target ALIGN_SIZE )) (PreH12 : (retval_2 = 0)) (PreH13 : (retval_2 = 0)) (PreH14 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH15 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH16 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH17 : ((original.(mutex_holder) ) = task)) (PreH18 : (retval = (original.(mutex_addr) ))) (PreH19 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH20 : (addr_aligned retval ALIGN_SIZE )) (PreH21 : (task <> 0)) (PreH22 : (os_world_wf sg before )) (PreH23 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH24 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH25 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH26 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH27 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH28 : (node <> ( &( "k_mutex_list" ) ))) (PreH29 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
|--
  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) )) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255) ”
  &&  “ (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ”
  &&  “ (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current))) ”
  &&  “ (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) ) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_20_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH2 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH3 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH4 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH5 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH6 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH7 : (addr_aligned target ALIGN_SIZE )) (PreH8 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH9 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : (retval_2 = 0)) (PreH12 : (retval_2 = 0)) (PreH13 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH14 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH15 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH16 : ((original.(mutex_holder) ) = task)) (PreH17 : (retval = (original.(mutex_addr) ))) (PreH18 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH19 : (addr_aligned retval ALIGN_SIZE )) (PreH20 : (task <> 0)) (PreH21 : (os_world_wf sg before )) (PreH22 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH23 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH24 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH25 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH26 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH27 : (node <> ( &( "k_mutex_list" ) ))) (PreH28 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> target)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (0 + 1 ))
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) )) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255) ”
  &&  “ (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ”
  &&  “ (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current))) ”
  &&  “ (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) ) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> target)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_21_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH3 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH4 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH5 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH6 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH7 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH8 : (addr_aligned target ALIGN_SIZE )) (PreH9 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH10 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH11 : (addr_aligned target ALIGN_SIZE )) (PreH12 : (retval_2 = 0)) (PreH13 : (retval_2 = 0)) (PreH14 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH15 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH16 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH17 : ((original.(mutex_holder) ) = task)) (PreH18 : (retval = (original.(mutex_addr) ))) (PreH19 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH20 : (addr_aligned retval ALIGN_SIZE )) (PreH21 : (task <> 0)) (PreH22 : (os_world_wf sg before )) (PreH23 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH24 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH25 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH26 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH27 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH28 : (node <> ( &( "k_mutex_list" ) ))) (PreH29 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg handover )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) ) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) )) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255) ”
  &&  “ (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ”
  &&  “ (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current))) ”
  &&  “ (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) ) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  (os_inv sg handover )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (os_world_wf sg handover )) (PreH3 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH4 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH6 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH7 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH8 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH9 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH12 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH13 : (addr_aligned target ALIGN_SIZE )) (PreH14 : (retval_2 = 0)) (PreH15 : (retval_2 = 0)) (PreH16 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH17 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH18 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH19 : ((original.(mutex_holder) ) = task)) (PreH20 : (retval = (original.(mutex_addr) ))) (PreH21 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH22 : (addr_aligned retval ALIGN_SIZE )) (PreH23 : (task <> 0)) (PreH24 : (os_world_wf sg before )) (PreH25 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH26 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH27 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH28 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH29 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH30 : (node <> ( &( "k_mutex_list" ) ))) (PreH31 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg handover )
  **  ((( &( "waiter" ) )) # Ptr  |-> target)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
|--
  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (retval))) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (os_world_wf sg handover )) (PreH2 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH5 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH6 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH7 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH8 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH9 : (addr_aligned target ALIGN_SIZE )) (PreH10 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH11 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (retval_2 = 0)) (PreH14 : (retval_2 = 0)) (PreH15 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH16 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH17 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH18 : ((original.(mutex_holder) ) = task)) (PreH19 : (retval = (original.(mutex_addr) ))) (PreH20 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH21 : (addr_aligned retval ALIGN_SIZE )) (PreH22 : (task <> 0)) (PreH23 : (os_world_wf sg before )) (PreH24 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH25 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH26 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH27 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH28 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH29 : (node <> ( &( "k_mutex_list" ) ))) (PreH30 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg handover )
  **  ((( &( "waiter" ) )) # Ptr  |-> target)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
|--
  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
  &&  “ (&((retval)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (retval))) ”
  &&  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
).

Definition KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (os_world_wf sg handover )) (PreH2 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH5 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH6 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH7 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH8 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH9 : (addr_aligned target ALIGN_SIZE )) (PreH10 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH11 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (retval_2 = 0)) (PreH14 : (retval_2 = 0)) (PreH15 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH16 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH17 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH18 : ((original.(mutex_holder) ) = task)) (PreH19 : (retval = (original.(mutex_addr) ))) (PreH20 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH21 : (addr_aligned retval ALIGN_SIZE )) (PreH22 : (task <> 0)) (PreH23 : (os_world_wf sg before )) (PreH24 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH25 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH26 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH27 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH28 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH29 : (node <> ( &( "k_mutex_list" ) ))) (PreH30 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg handover )
  **  ((( &( "waiter" ) )) # Ptr  |-> target)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
|--
  “ (&((retval)  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (os_world_wf sg handover )) (PreH2 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH5 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH6 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH7 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH8 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH9 : (addr_aligned target ALIGN_SIZE )) (PreH10 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH11 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (retval_2 = 0)) (PreH14 : (retval_2 = 0)) (PreH15 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH16 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH17 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH18 : ((original.(mutex_holder) ) = task)) (PreH19 : (retval = (original.(mutex_addr) ))) (PreH20 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH21 : (addr_aligned retval ALIGN_SIZE )) (PreH22 : (task <> 0)) (PreH23 : (os_world_wf sg before )) (PreH24 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH25 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH26 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH27 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH28 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH29 : (node <> ( &( "k_mutex_list" ) ))) (PreH30 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg handover )
  **  ((( &( "waiter" ) )) # Ptr  |-> target)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
|--
  “ (&((retval)  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head (retval))) ”
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (os_world_wf sg handover )) (PreH2 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH3 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH4 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH5 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH6 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH7 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH8 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH9 : (addr_aligned target ALIGN_SIZE )) (PreH10 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH11 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH12 : (addr_aligned target ALIGN_SIZE )) (PreH13 : (retval_2 = 0)) (PreH14 : (retval_2 = 0)) (PreH15 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH16 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH17 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH18 : ((original.(mutex_holder) ) = task)) (PreH19 : (retval = (original.(mutex_addr) ))) (PreH20 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH21 : (addr_aligned retval ALIGN_SIZE )) (PreH22 : (task <> 0)) (PreH23 : (os_world_wf sg before )) (PreH24 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH25 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH26 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH27 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH28 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH29 : (node <> ( &( "k_mutex_list" ) ))) (PreH30 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((( &( "mutex" ) )) # Ptr  |-> (original.(mutex_addr) ))
  **  (os_inv sg handover )
  **  ((( &( "waiter" ) )) # Ptr  |-> target)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
|--
  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_22_live_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH2 : (os_world_wf sg handover )) (PreH3 : forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))) (PreH4 : (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc)))) (PreH5 : (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) ))) (PreH6 : (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255)) (PreH7 : (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))) (PreH8 : (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current)))) (PreH9 : (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )) (PreH10 : (addr_aligned target ALIGN_SIZE )) (PreH11 : ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link"))) (PreH12 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH13 : (addr_aligned target ALIGN_SIZE )) (PreH14 : (retval_2 = 0)) (PreH15 : (retval_2 = 0)) (PreH16 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))) (PreH17 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH18 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH19 : ((original.(mutex_holder) ) = task)) (PreH20 : (retval = (original.(mutex_addr) ))) (PreH21 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH22 : (addr_aligned retval ALIGN_SIZE )) (PreH23 : (task <> 0)) (PreH24 : (os_world_wf sg before )) (PreH25 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH26 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH27 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH28 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH29 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH30 : (node <> ( &( "k_mutex_list" ) ))) (PreH31 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  (os_inv sg handover )
|--
  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") <> NULL_PTR) ”
  &&  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") = (mutex_pending_head ((original.(mutex_addr) )))) ”
  &&  “ ((original.(mutex_pending_addrs) ) <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) ) ”
  &&  “ (os_world_wf sg handover ) ”
  &&  “ forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) ))) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) )) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255) ”
  &&  “ (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ”
  &&  “ (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current))) ”
  &&  “ (linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) ) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ ((sched_link_of (target)) = &((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "sched_link")) ”
  &&  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (retval_2 = 0) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  (os_inv sg handover )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_22_live := KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure -> KMutexReleaseAllByHolder_partial_solve_wit_22_live_aux.

Definition KMutexReleaseAllByHolder_partial_solve_wit_23_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : (retval_2 <> 0)) (PreH2 : (retval_2 = 1)) (PreH3 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH4 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH5 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH6 : ((original.(mutex_holder) ) = task)) (PreH7 : (retval = (original.(mutex_addr) ))) (PreH8 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH9 : (addr_aligned retval ALIGN_SIZE )) (PreH10 : (task <> 0)) (PreH11 : (os_world_wf sg before )) (PreH12 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH13 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH14 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH15 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH16 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH17 : (node <> ( &( "k_mutex_list" ) ))) (PreH18 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((@store_dll Z) (pure_suspend_sched_link ((((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail))))) (released)).(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ (retval_2 <> 0) ”
  &&  “ (retval_2 = 1) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_24_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH2 : (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255)))) (PreH3 : (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current)))) (PreH4 : (retval_2 <> 0)) (PreH5 : (retval_2 = 1)) (PreH6 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH7 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH8 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH9 : ((original.(mutex_holder) ) = task)) (PreH10 : (retval = (original.(mutex_addr) ))) (PreH11 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH12 : (addr_aligned retval ALIGN_SIZE )) (PreH13 : (task <> 0)) (PreH14 : (os_world_wf sg before )) (PreH15 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH16 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH17 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH18 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH19 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH20 : (node <> ( &( "k_mutex_list" ) ))) (PreH21 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
|--
  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255))) ”
  &&  “ (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current))) ”
  &&  “ (retval_2 <> 0) ”
  &&  “ (retval_2 = 1) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_25_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (suffix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (node: Z) (retval: Z) (retval_2: Z)  (PreH1 : ((original.(mutex_pending_addrs) ) = (@nil Z))) (PreH2 : (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255)))) (PreH3 : (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current)))) (PreH4 : (retval_2 <> 0)) (PreH5 : (retval_2 = 1)) (PreH6 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH7 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH8 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))) (PreH9 : ((original.(mutex_holder) ) = task)) (PreH10 : (retval = (original.(mutex_addr) ))) (PreH11 : (node = &((retval)  # "Mutex" ->ₛ "link"))) (PreH12 : (addr_aligned retval ALIGN_SIZE )) (PreH13 : (task <> 0)) (PreH14 : (os_world_wf sg before )) (PreH15 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix)))) (PreH16 : (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released )) (PreH17 : (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released)))) (PreH18 : (suffix = ((@cons MutexAbs) (original) (tail)))) (PreH19 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH20 : (node <> ( &( "k_mutex_list" ) ))) (PreH21 : (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE )),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
|--
  “ ((original.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255))) ”
  &&  “ (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current))) ”
  &&  “ (retval_2 <> 0) ”
  &&  “ (retval_2 = 1) ”
  &&  “ (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z))) ”
  &&  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  “ ((original.(mutex_holder) ) = task) ”
  &&  “ (retval = (original.(mutex_addr) )) ”
  &&  “ (node = &((retval)  # "Mutex" ->ₛ "link")) ”
  &&  “ (addr_aligned retval ALIGN_SIZE ) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (suffix))) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (prefix) (before)) released ) ”
  &&  “ (current = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (suffix))) (released))) ”
  &&  “ (suffix = ((@cons MutexAbs) (original) (tail))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (addr_aligned (original.(mutex_addr) ) ALIGN_SIZE ) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  (wand (sepcon ((store_ushort (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (saved_waiter: Z) (node: Z) (mutex: Z)  (PreH1 : (task <> 0)) (PreH2 : (os_world_wf sg before )) (PreH3 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH4 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH5 : (node <> ( &( "k_mutex_list" ) ))) (PreH6 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH7 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH8 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH9 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH10 : (mutex = (original.(mutex_addr) ))),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "waiter" ) )) # Ptr  |-> saved_waiter)
  **  (os_inv sg post )
|--
  “ ((post.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) (tail))) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (saved_waiter: Z) (node: Z) (mutex: Z)  (PreH1 : (task <> 0)) (PreH2 : (os_world_wf sg before )) (PreH3 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH4 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH5 : (node <> ( &( "k_mutex_list" ) ))) (PreH6 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH7 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH8 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH9 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH10 : (mutex = (original.(mutex_addr) ))),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "waiter" ) )) # Ptr  |-> saved_waiter)
  **  (os_inv sg post )
|--
  “ ((post.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) (tail))) ”
).

Definition KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (saved_waiter: Z) (node: Z) (mutex: Z)  (PreH1 : (task <> 0)) (PreH2 : (os_world_wf sg before )) (PreH3 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH4 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH5 : (node <> ( &( "k_mutex_list" ) ))) (PreH6 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH7 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH8 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH9 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH10 : (mutex = (original.(mutex_addr) ))),
  ((( &( "task" ) )) # Ptr  |-> task)
  **  ((( &( "node" ) )) # Ptr  |-> node)
  **  ((( &( "mutex" ) )) # Ptr  |-> mutex)
  **  ((( &( "waiter" ) )) # Ptr  |-> saved_waiter)
  **  (os_inv sg post )
|--
  “ ((post.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) (tail))) ”
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_26_live_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (node: Z) (mutex: Z)  (PreH1 : (task <> 0)) (PreH2 : (os_world_wf sg before )) (PreH3 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH4 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH5 : (node <> ( &( "k_mutex_list" ) ))) (PreH6 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH7 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH8 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH9 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH10 : (mutex = (original.(mutex_addr) ))),
  ((( &( "node" ) )) # Ptr  |-> node)
  **  (os_inv sg post )
|--
  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link") <> ( &( "k_mutex_list" ) )) ”
  &&  “ (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link") = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ ((post.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) (tail))) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed ) ”
  &&  “ ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed))) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((( &( "node" ) )) # Ptr  |-> &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))
  **  (os_inv sg post )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_26_live := KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure -> KMutexReleaseAllByHolder_partial_solve_wit_26_live_aux.

Definition KMutexReleaseAllByHolder_partial_solve_wit_27_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (next: Z) (node: Z) (mutex: Z)  (PreH1 : (tail = (@nil MutexAbs))) (PreH2 : (next = ( &( "k_mutex_list" ) ))) (PreH3 : (task <> 0)) (PreH4 : (os_world_wf sg before )) (PreH5 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH6 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH7 : (node <> ( &( "k_mutex_list" ) ))) (PreH8 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH9 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH10 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH11 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH12 : (mutex = (original.(mutex_addr) ))),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (post)) )
|--
  “ (tail = (@nil MutexAbs)) ”
  &&  “ (next = ( &( "k_mutex_list" ) )) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed ) ”
  &&  “ ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed))) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (post)) )
.

Definition KMutexReleaseAllByHolder_partial_solve_wit_28_live :=
forall (sg: StableGlobalState) (before: VarGlobalState) (task: Z) (prefix: (@list MutexAbs)) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (next: Z) (node: Z) (mutex: Z) (front: MutexAbs) (rest: (@list MutexAbs))  (PreH1 : (tail = ((@cons MutexAbs) (front) (rest)))) (PreH2 : (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH3 : (next <> ( &( "k_mutex_list" ) ))) (PreH4 : (task <> 0)) (PreH5 : (os_world_wf sg before )) (PreH6 : ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail)))))) (PreH7 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH8 : (node <> ( &( "k_mutex_list" ) ))) (PreH9 : (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed )) (PreH10 : ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs))))))) (PreH11 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH12 : (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed)))) (PreH13 : (mutex = (original.(mutex_addr) ))),
  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (post)) )
|--
  “ (tail = ((@cons MutexAbs) (front) (rest))) ”
  &&  “ (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (next <> ( &( "k_mutex_list" ) )) ”
  &&  “ (task <> 0) ”
  &&  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) (tail))))) ”
  &&  “ (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (node <> ( &( "k_mutex_list" ) )) ”
  &&  “ (mutex_release_all_by_holder_effect task (replace_mutexes (((@app MutexAbs) (prefix) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (before)) committed ) ”
  &&  “ ((committed.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) ”
  &&  “ ((finished.(mutex_addr) ) = (original.(mutex_addr) )) ”
  &&  “ (post = (replace_mutexes (((@app MutexAbs) ((committed.(os_mutexes) )) (tail))) (committed))) ”
  &&  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link" .ₛ "node_next")) (next)) (os_inv (sg) (post)) )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) ,
  (os_inv sg before )
|--
  (EX (first: Z) ,
  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = (@nil MutexAbs)) ”
  &&  “ (first = ( &( "k_mutex_list" ) )) ”
  &&  ((&(( &( "k_mutex_list" ) )->ₛ "node_next")) # Ptr  |-> first)
  **  (wand (store_ptr (&(( &( "k_mutex_list" ) )->ₛ "node_next")) (first)) (os_inv (sg) (before)) ))
  ||
  (EX (first_2: Z)  (front: MutexAbs)  (tail: (@list MutexAbs)) ,
  “ (os_world_wf sg before ) ”
  &&  “ ((before.(os_mutexes) ) = ((@cons MutexAbs) (front) (tail))) ”
  &&  “ (first_2 = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (first_2 <> ( &( "k_mutex_list" ) )) ”
  &&  ((&(( &( "k_mutex_list" ) )->ₛ "node_next")) # Ptr  |-> first_2)
  **  (wand (store_ptr (&(( &( "k_mutex_list" ) )->ₛ "node_next")) (first_2)) (os_inv (sg) (before)) ))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail)))))),
  (os_inv sg current )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail)))))),
  (os_inv sg current )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail)))))),
  (os_inv sg current )
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (mutex: Z) ,
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
|--
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_4 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  (os_inv sg current )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  (os_inv sg current )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_5 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (node: Z)  (PreH1 : (node <> ( &( "k_mutex_list" ) ))) (PreH2 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH3 : ((current.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) ((@nil MutexAbs)))))) (tail)))),
  (os_inv sg current )
|--
  (EX (next: Z)  (front: MutexAbs)  (rest: (@list MutexAbs)) ,
  “ (tail = ((@cons MutexAbs) (front) (rest))) ”
  &&  “ (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (next <> ( &( "k_mutex_list" ) )) ”
  &&  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) (next)) (os_inv (sg) (current)) ))
  ||
  (EX (next_2: Z) ,
  “ (tail = (@nil MutexAbs)) ”
  &&  “ (next_2 = ( &( "k_mutex_list" ) )) ”
  &&  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next_2)
  **  (wand (store_ptr (&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) (next_2)) (os_inv (sg) (current)) ))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_6 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (next: Z) (node: Z) ,
  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
|--
  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
.

Definition KMutexReleaseAllByHolder_which_implies_wit_7 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  (os_inv sg current )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) ((original.(mutex_holder) ))) (os_inv (sg) (current)) )
|--
  (os_inv sg current )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_8 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail)))))),
  (os_inv sg current )
|--
  EX (zeroed: MutexAbs)  (zero_state: VarGlobalState) ,
  “ (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) ”
  &&  “ (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current))) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) (zero_state)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail)))))),
  (os_inv sg current )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) ((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) ((mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) (tail))))) (current)))) )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((current.(os_mutexes) ) = ((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (original) (tail)))))),
  (os_inv sg current )
|--
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> (original.(mutex_recursive_count) ))
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) ((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) ((mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) )))) (tail))))) (current)))) )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_9 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) (zero_state)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg zero_state )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) (zero_state)) )
|--
  (os_inv sg zero_state )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  (wand (store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (0)) (os_inv (sg) (zero_state)) )
|--
  (os_inv sg zero_state )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_10 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH3 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  (os_inv sg zero_state )
|--
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH3 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  (os_inv sg zero_state )
|--
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH3 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  (os_inv sg zero_state )
|--
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_11 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))),
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  EX (target: Z)  (rest: (@list Z)) ,
  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) <> (@nil (@DL_Node Z)))),
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  EX (target: Z)  (rest: (@list Z)) ,
  “ ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest))) ”
  &&  “ (addr_aligned target ALIGN_SIZE ) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_12 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (mutex: Z) ,
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
|--
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_13 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg zero_state )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
|--
  (os_inv sg zero_state )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) # Ptr  |-> (sched_link_of (target)))
  **  (wand (store_ptr (&((mutex)  # "Mutex" ->ₛ "pend_list" .ₛ "node_next")) ((sched_link_of (target)))) (os_inv (sg) (zero_state)) )
|--
  (os_inv sg zero_state )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_14 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH3 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH4 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  (os_inv sg zero_state )
|--
  EX (desc: TaskDescriptorAbs)  (chosen: MutexAbs)  (handover: VarGlobalState) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) )) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255) ”
  &&  “ (chosen = (mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ”
  &&  “ (handover = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (chosen) (tail))))) (current))) ”
  &&  “ (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) ) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (rest: (@list Z)) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : ((original.(mutex_pending_addrs) ) = ((@cons Z) (target) (rest)))) (PreH3 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH4 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  (os_inv sg zero_state )
|--
  EX (desc: TaskDescriptorAbs) ,
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (((current.(os_tasks) ).(task_desc_map) (target)) = ((@Some TaskDescriptorAbs) (desc))) ”
  &&  “ (0 <= ((desc.(tdSchedMember) ).(tsmCurPrio) )) ”
  &&  “ (((desc.(tdSchedMember) ).(tsmCurPrio) ) <= 255) ”
  &&  “ (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) ((mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) (tail))))) (current)) (original.(mutex_pending_addrs) ) ) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 0)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) ((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) ((mutex_runtime_fields (original) ((original.(mutex_value) )) (1) (target) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) (tail))))) (current)))) )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_15 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) ,
  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
|--
  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_16 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> target)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg handover )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> target)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
|--
  (os_inv sg handover )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (target: Z) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> target)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) # UChar  |-> 1)
  **  ((&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) # UChar  |-> ((desc.(tdSchedMember) ).(tsmCurPrio) ))
  **  (wand (sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (target))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) )))) ((sepcon ((store_uchar (&((mutex)  # "Mutex" ->ₛ "recursive_cnt")) (1))) ((store_uchar (&((target)  # "TaskDescriptor" ->ₛ "task_dync_sched_member" .ₛ "cur_prio")) (((desc.(tdSchedMember) ).(tsmCurPrio) ))))))))) (os_inv (sg) (handover)) )
|--
  (os_inv sg handover )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_17 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )),
  (os_inv sg handover )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  “ (os_world_wf sg handover ) ”
  &&  “ forall (observed : (@list Z)), ((linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) ))) ”
  &&  (os_inv sg handover )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )),
  TT && emp 
|--
  “ forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) ))) ”
  &&  “ (os_world_wf sg handover ) ”
  &&  emp
).

Definition KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )),
  forall (observed : (@list Z)), ((linklist_pending_nodes &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "pend_list") handover observed ) -> (observed = (original.(mutex_pending_addrs) )))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (desc: TaskDescriptorAbs) (chosen: MutexAbs) (handover: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (linklist_pending_nodes &((mutex)  # "Mutex" ->ₛ "pend_list") handover (original.(mutex_pending_addrs) ) )),
  (os_world_wf sg handover )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_18 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH4 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  EX (cleared: MutexAbs)  (empty_state: VarGlobalState) ,
  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  “ (cleared = (mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255))) ”
  &&  “ (empty_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (cleared) (tail))))) (current))) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH4 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
  &&  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) ((mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255))) (tail))))) (current)))) )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH4 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  “ ((original.(mutex_pending_addrs) ) = (@nil Z)) ”
.

Definition KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))) (PreH2 : (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) = (@nil (@DL_Node Z)))) (PreH3 : (zeroed = (mutex_runtime_fields (original) ((original.(mutex_value) )) (0) ((original.(mutex_holder) )) ((original.(mutex_original_priority) ))))) (PreH4 : (zero_state = (replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (zeroed) (tail))))) (current)))),
  ((@store_dll Z) (pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) ))) &((mutex)  # "Mutex" ->ₛ "pend_list") ((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))) )
  **  (wand ((@store_dll Z) ((pure_suspend_sched_link (((current.(os_tasks) ).(task_desc_map) )))) (&((mutex)  # "Mutex" ->ₛ "pend_list")) (((@map Z (@DL_Node Z)) (mutex_wait_node) ((original.(mutex_pending_addrs) ))))) (os_inv (sg) (zero_state)) )
|--
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> (original.(mutex_holder) ))
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> (original.(mutex_original_priority) ))
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) ((replace_mutexes (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) ((mutex_runtime_fields (original) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))) (0) (0) (255))) (tail))))) (current)))) )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_19 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (mutex: Z) ,
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
|--
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (original.(mutex_value) ))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_20 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
|--
  “ (mutex = (original.(mutex_addr) )) ”
  &&  (os_inv sg empty_state )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
|--
  (os_inv sg empty_state )
).

Definition KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (cleared: MutexAbs) (empty_state: VarGlobalState) (mutex: Z)  (PreH1 : (mutex = (original.(mutex_addr) ))),
  ((&((mutex)  # "Mutex" ->ₛ "val")) # UShort  |-> (unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16)))
  **  ((&((mutex)  # "Mutex" ->ₛ "holder")) # Ptr  |-> 0)
  **  ((&((mutex)  # "Mutex" ->ₛ "origin_prio")) # UChar  |-> 255)
  **  (wand (sepcon ((store_ushort (&((mutex)  # "Mutex" ->ₛ "val")) ((unsigned_last_nbits (((original.(mutex_value) ) + 1 )) (16))))) ((sepcon ((store_ptr (&((mutex)  # "Mutex" ->ₛ "holder")) (0))) ((store_uchar (&((mutex)  # "Mutex" ->ₛ "origin_prio")) (255)))))) (os_inv (sg) (empty_state)) )
|--
  (os_inv sg empty_state )
.

Definition KMutexReleaseAllByHolder_which_implies_wit_21 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (tail: (@list MutexAbs)) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (node: Z)  (PreH1 : (node <> ( &( "k_mutex_list" ) ))) (PreH2 : (node = &(((original.(mutex_addr) ))  # "Mutex" ->ₛ "link"))) (PreH3 : ((finished.(mutex_addr) ) = (original.(mutex_addr) ))) (PreH4 : ((post.(os_mutexes) ) = ((@app MutexAbs) (((@app MutexAbs) ((released.(os_mutexes) )) (((@cons MutexAbs) (finished) ((@nil MutexAbs)))))) (tail)))),
  (os_inv sg post )
|--
  (EX (next: Z)  (front: MutexAbs)  (rest: (@list MutexAbs)) ,
  “ (tail = ((@cons MutexAbs) (front) (rest))) ”
  &&  “ (next = &(((front.(mutex_addr) ))  # "Mutex" ->ₛ "link")) ”
  &&  “ (next <> ( &( "k_mutex_list" ) )) ”
  &&  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
  **  (wand (store_ptr (&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) (next)) (os_inv (sg) (post)) ))
  ||
  (EX (next_2: Z) ,
  “ (tail = (@nil MutexAbs)) ”
  &&  “ (next_2 = ( &( "k_mutex_list" ) )) ”
  &&  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next_2)
  **  (wand (store_ptr (&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) (next_2)) (os_inv (sg) (post)) ))
.

Definition KMutexReleaseAllByHolder_which_implies_wit_22 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) (released: VarGlobalState) (original: MutexAbs) (zeroed: MutexAbs) (zero_state: VarGlobalState) (post: VarGlobalState) (committed: VarGlobalState) (finished: MutexAbs) (next: Z) (node: Z) ,
  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
|--
  ((&((node)  # "SysDoubleLinklistNode" ->ₛ "node_next")) # Ptr  |-> next)
.

(* Shallow FunAssertion specs for LinklistResume. *)
Definition LinklistResume_sig : FuncSig := ([ * struct "SysDoubleLinklistNode"], i32)%ctype.

Definition LinklistResume_general_ic : Spec LinklistResume_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (waiting: (@list Z)),
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )))
  (fun list_2 retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after ) ”
  &&  (os_inv sg after )))
  F.

Definition LinklistResume_null_ic : Spec LinklistResume_sig :=
  fun F =>
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 = NULL_PTR) ”
  &&  emp))
  (fun list_2 retval =>
  (“ (retval = (-INVALID)) ”
  &&  emp))
  F.

Definition LinklistResume_mutex_head_ic : Spec LinklistResume_sig :=
  fun F =>
ALL (sg: StableGlobalState),
ALL (before: VarGlobalState),
ALL (waiting: (@list Z)),
ALL (mutex: Z),
HoareFun ([ * struct "SysDoubleLinklistNode"], i32)%ctype
  (fun list_2 =>
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before )))
  (fun list_2 retval =>
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after ) ”
  &&  (os_inv sg after )))
  F.

Definition LinklistResume_general_ic_entail_mutex_head_ic :=
forall (sg: StableGlobalState) (before: VarGlobalState) (waiting: (@list Z)) (mutex: Z) (list_2: Z) ,
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (list_2 = (mutex_pending_head (mutex))) ”
  &&  “ (waiting <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before waiting ) ”
  &&  (os_inv sg before ))
|--
EX (sg_2: StableGlobalState) (before_2: VarGlobalState) (waiting_2: (@list Z)) ,
  (“ (list_2 <> NULL_PTR) ”
  &&  “ (waiting_2 <> (@nil Z)) ”
  &&  “ (linklist_pending_nodes list_2 before_2 waiting_2 ) ”
  &&  (os_inv sg_2 before_2 ))
  **
  (ALL (retval: Z),
  (EX (after_2: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before_2 after_2 ) ”
  &&  (os_inv sg_2 after_2 ))
  -*
  (EX (after: VarGlobalState) ,
  “ (retval = KOK) ”
  &&  “ (linklist_resume_head_effect list_2 before after ) ”
  &&  (os_inv sg after )))
.

Module Type VC_Correct.


Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_1_nonnull_ic : KMutexReleaseAllByHolder_safety_wit_1_nonnull_ic.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_2_null : KMutexReleaseAllByHolder_safety_wit_2_null.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_3_nonnull_ic : KMutexReleaseAllByHolder_safety_wit_3_nonnull_ic.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_4_null : KMutexReleaseAllByHolder_safety_wit_4_null.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_5_nonnull_ic : KMutexReleaseAllByHolder_safety_wit_5_nonnull_ic.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_6_null : KMutexReleaseAllByHolder_safety_wit_6_null.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_7_nonnull_ic : KMutexReleaseAllByHolder_safety_wit_7_nonnull_ic.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_8_null : KMutexReleaseAllByHolder_safety_wit_8_null.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_9_nonnull_ic : KMutexReleaseAllByHolder_safety_wit_9_nonnull_ic.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_10_null : KMutexReleaseAllByHolder_safety_wit_10_null.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_11_live : KMutexReleaseAllByHolder_safety_wit_11_live.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_12_live : KMutexReleaseAllByHolder_safety_wit_12_live.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_13_live : KMutexReleaseAllByHolder_safety_wit_13_live.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_14_live : KMutexReleaseAllByHolder_safety_wit_14_live.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_15_live : KMutexReleaseAllByHolder_safety_wit_15_live.
Axiom proof_of_KMutexReleaseAllByHolder_safety_wit_16_live : KMutexReleaseAllByHolder_safety_wit_16_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_2_null : KMutexReleaseAllByHolder_entail_wit_2_null.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live : KMutexReleaseAllByHolder_entail_wit_3_1_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live : KMutexReleaseAllByHolder_entail_wit_3_2_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_4_live : KMutexReleaseAllByHolder_entail_wit_4_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live : KMutexReleaseAllByHolder_entail_wit_5_1_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live : KMutexReleaseAllByHolder_entail_wit_5_2_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live : KMutexReleaseAllByHolder_entail_wit_6_1_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live : KMutexReleaseAllByHolder_entail_wit_6_2_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live : KMutexReleaseAllByHolder_entail_wit_6_3_live.
Axiom proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live : KMutexReleaseAllByHolder_entail_wit_6_4_live.
Axiom proof_of_KMutexReleaseAllByHolder_return_wit_1_null : KMutexReleaseAllByHolder_return_wit_1_null.
Axiom proof_of_KMutexReleaseAllByHolder_return_wit_2_live : KMutexReleaseAllByHolder_return_wit_2_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_1_nonnull_ic : KMutexReleaseAllByHolder_partial_solve_wit_1_nonnull_ic.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_2_live : KMutexReleaseAllByHolder_partial_solve_wit_2_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live : KMutexReleaseAllByHolder_partial_solve_wit_3_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_4_live : KMutexReleaseAllByHolder_partial_solve_wit_4_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_5_live : KMutexReleaseAllByHolder_partial_solve_wit_5_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live : KMutexReleaseAllByHolder_partial_solve_wit_6_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_7_live : KMutexReleaseAllByHolder_partial_solve_wit_7_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_8_live : KMutexReleaseAllByHolder_partial_solve_wit_8_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_9_live : KMutexReleaseAllByHolder_partial_solve_wit_9_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live : KMutexReleaseAllByHolder_partial_solve_wit_10_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_11_live : KMutexReleaseAllByHolder_partial_solve_wit_11_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_12_live : KMutexReleaseAllByHolder_partial_solve_wit_12_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_13_live : KMutexReleaseAllByHolder_partial_solve_wit_13_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_14_live : KMutexReleaseAllByHolder_partial_solve_wit_14_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_15_live : KMutexReleaseAllByHolder_partial_solve_wit_15_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_16_live : KMutexReleaseAllByHolder_partial_solve_wit_16_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_17_live : KMutexReleaseAllByHolder_partial_solve_wit_17_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_18_live : KMutexReleaseAllByHolder_partial_solve_wit_18_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_19_live : KMutexReleaseAllByHolder_partial_solve_wit_19_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_20_live : KMutexReleaseAllByHolder_partial_solve_wit_20_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_21_live : KMutexReleaseAllByHolder_partial_solve_wit_21_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live : KMutexReleaseAllByHolder_partial_solve_wit_22_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_23_live : KMutexReleaseAllByHolder_partial_solve_wit_23_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_24_live : KMutexReleaseAllByHolder_partial_solve_wit_24_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_25_live : KMutexReleaseAllByHolder_partial_solve_wit_25_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live : KMutexReleaseAllByHolder_partial_solve_wit_26_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_27_live : KMutexReleaseAllByHolder_partial_solve_wit_27_live.
Axiom proof_of_KMutexReleaseAllByHolder_partial_solve_wit_28_live : KMutexReleaseAllByHolder_partial_solve_wit_28_live.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_1 : KMutexReleaseAllByHolder_which_implies_wit_1.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_2 : KMutexReleaseAllByHolder_which_implies_wit_2.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_3 : KMutexReleaseAllByHolder_which_implies_wit_3.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_4 : KMutexReleaseAllByHolder_which_implies_wit_4.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_5 : KMutexReleaseAllByHolder_which_implies_wit_5.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_6 : KMutexReleaseAllByHolder_which_implies_wit_6.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_7 : KMutexReleaseAllByHolder_which_implies_wit_7.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_8 : KMutexReleaseAllByHolder_which_implies_wit_8.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_9 : KMutexReleaseAllByHolder_which_implies_wit_9.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_10 : KMutexReleaseAllByHolder_which_implies_wit_10.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_11 : KMutexReleaseAllByHolder_which_implies_wit_11.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_12 : KMutexReleaseAllByHolder_which_implies_wit_12.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_13 : KMutexReleaseAllByHolder_which_implies_wit_13.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_14 : KMutexReleaseAllByHolder_which_implies_wit_14.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_15 : KMutexReleaseAllByHolder_which_implies_wit_15.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_16 : KMutexReleaseAllByHolder_which_implies_wit_16.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_17 : KMutexReleaseAllByHolder_which_implies_wit_17.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_18 : KMutexReleaseAllByHolder_which_implies_wit_18.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_19 : KMutexReleaseAllByHolder_which_implies_wit_19.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_20 : KMutexReleaseAllByHolder_which_implies_wit_20.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_21 : KMutexReleaseAllByHolder_which_implies_wit_21.
Axiom proof_of_KMutexReleaseAllByHolder_which_implies_wit_22 : KMutexReleaseAllByHolder_which_implies_wit_22.
Axiom proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.

End VC_Correct.
