#ifndef CRTOS_MUTEX_OBTAIN_LOGIC_H
#define CRTOS_MUTEX_OBTAIN_LOGIC_H
#include "mutex_runtime_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.mutex.KMutexObtain */
/*@ Extern Coq
 (abs_mutex_obtain : StableGlobalState -> addr -> Z -> program (VarGlobalState -> Prop) Z)
 (abs_kmutex_obtain : StableGlobalState -> Z -> Z -> program (VarGlobalState -> Prop) Z)
 (KTICK_HALF_RANGE : Z)
*/
#endif
