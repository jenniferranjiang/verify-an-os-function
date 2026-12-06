#ifndef CRTOS_MUTEX_ABANDON_LOGIC_H
#define CRTOS_MUTEX_ABANDON_LOGIC_H
#include "mutex_runtime_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.mutex.KMutexAbandon */
/*@ Extern Coq
  (abs_mutex_abandon : StableGlobalState -> addr -> program (VarGlobalState -> Prop) Z)
  (abs_kmutex_abandon : StableGlobalState -> Z -> program (VarGlobalState -> Prop) Z)
 */
#endif
