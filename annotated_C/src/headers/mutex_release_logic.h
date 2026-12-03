#ifndef CRTOS_MUTEX_RELEASE_LOGIC_H
#define CRTOS_MUTEX_RELEASE_LOGIC_H
#include "mutex_delete_logic.h"
/*@ Import Coq Require Import CRTOS_Verify.lib.mutex.KMutexReleaseAllByHolder */
/*@ Extern Coq
  (linklist_pending_nodes : addr -> VarGlobalState -> list addr -> Prop)
  (linklist_resume_head_effect : addr -> VarGlobalState -> VarGlobalState -> Prop)
  (mutex_release_all_by_holder_effect : addr -> VarGlobalState -> VarGlobalState -> Prop)
*/
#endif
