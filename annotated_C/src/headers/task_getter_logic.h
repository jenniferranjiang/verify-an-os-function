#ifndef CRTOS_TASK_GETTER_LOGIC_H
#define CRTOS_TASK_GETTER_LOGIC_H
#include "monad.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.task.GetKTaskDescriptor */
/*@ Extern Coq (StableGlobalState :: *) (VarGlobalState :: *) */
/*@ Extern Coq
  (LastSeen : VarGlobalState -> (VarGlobalState -> Prop) -> Prop)
  (OutsideCritical : StableGlobalState -> VarGlobalState -> Assertion)
  (InsideCritical : StableGlobalState -> VarGlobalState -> Assertion)
  (Crtos_RTrans : VarGlobalState -> VarGlobalState -> Prop)
  (Crtos_GTrans : VarGlobalState -> VarGlobalState -> Prop)
  (os_inv : StableGlobalState -> VarGlobalState -> Assertion)
  (abs_get_ktask_descriptor : program (VarGlobalState -> Prop) Z)
*/
#endif
