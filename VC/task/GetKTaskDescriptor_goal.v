From SimpleC.Verification Require Import VCPrelude.
From MonadLib.MonadErr
      Require Import MonadErrBasic MonadErrHoare monadesafe_lib.
Import Monad MonadNotation.
Local Open Scope monad.
Require Import CRTOS_Verify.lib.task.GetKTaskDescriptor.
Local Open Scope sac.

(*----- Function GetKTaskDescriptor -----*)

Definition GetKTaskDescriptor_safety_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  ((( &( "lock" ) )) # Int  |->_)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition GetKTaskDescriptor_safety_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  ((( &( "task" ) )) # Ptr  |->_)
  **  ((( &( "lock" ) )) # Int  |-> 0)
  **  (OutsideCritical sg before )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition GetKTaskDescriptor_safety_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (saved: Z) (task: Z)  (PreH1 : (task = 0)) (PreH2 : (Crtos_RTrans before current )) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (InsideCritical sg current )
|--
  “ (0 <= INT_MAX) ”
  &&  “ ((INT_MIN) <= 0) ”
.

Definition GetKTaskDescriptor_entail_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState)  (PreH1 : (Crtos_RTrans before current )) (PreH2 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  EX (current_2: VarGlobalState) ,
  “ (0 = 0) ”
  &&  “ (Crtos_RTrans before current_2 ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X ) ”
  &&  (InsideCritical sg current_2 )
  **  (os_inv sg current_2 )
.

Definition GetKTaskDescriptor_return_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (OutsideCritical sg current )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (((current.(os_assign) ).(assignRunningTask) ))) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (((current.(os_assign) ).(assignRunningTask) ))) X ) ”
  &&  emp
).

Definition GetKTaskDescriptor_return_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) = 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (OutsideCritical sg current )
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (after)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (task)) X ) ”
  &&  (OutsideCritical sg after )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) = 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  TT && emp 
|--
  EX (after: VarGlobalState) ,
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (current)) ((@ MonadErr.ret  (VarGlobalState -> Prop) Z) (0)) X ) ”
  &&  emp
).

Definition GetKTaskDescriptor_partial_solve_wit_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop)))  (PreH1 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (OutsideCritical sg before )
|--
  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X ) ”
  &&  (OutsideCritical sg before )
.

Definition GetKTaskDescriptor_partial_solve_wit_2 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (task = 0)) (PreH2 : (Crtos_RTrans before current )) (PreH3 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (InsideCritical sg current )
  **  (os_inv sg current )
|--
  “ (task = 0) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X ) ”
  &&  (os_inv sg current )
  **  (InsideCritical sg current )
.

Definition GetKTaskDescriptor_partial_solve_wit_3 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) = 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  “ (((current.(os_assign) ).(assignRunningTask) ) = 0) ”
  &&  “ (task = 0) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X ) ”
  &&  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
.

Definition GetKTaskDescriptor_partial_solve_wit_4 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
|--
  “ (((current.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (task = 0) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X ) ”
  &&  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
  **  (InsideCritical sg current )
.

Definition GetKTaskDescriptor_partial_solve_wit_5_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (saved: Z) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (saved: Z) (task: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (((current.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH4 : (task = 0)) (PreH5 : (Crtos_RTrans before current )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
).

Definition GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (saved: Z) (task: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (((current.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH4 : (task = 0)) (PreH5 : (Crtos_RTrans before current )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
.

Definition GetKTaskDescriptor_partial_solve_wit_5_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) <> 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
  &&  “ (((current.(os_assign) ).(assignRunningTask) ) <> 0) ”
  &&  “ (task = 0) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
.

Definition GetKTaskDescriptor_partial_solve_wit_5 := GetKTaskDescriptor_partial_solve_wit_5_pure -> GetKTaskDescriptor_partial_solve_wit_5_aux.

Definition GetKTaskDescriptor_partial_solve_wit_6_pure :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (saved: Z) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) = 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (saved: Z) (task: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (((current.(os_assign) ).(assignRunningTask) ) = 0)) (PreH4 : (task = 0)) (PreH5 : (Crtos_RTrans before current )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
).

Definition GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1 :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (saved: Z) (task: Z)  (PreH1 : (saved <= INT_MAX)) (PreH2 : (saved >= INT_MIN)) (PreH3 : (((current.(os_assign) ).(assignRunningTask) ) = 0)) (PreH4 : (task = 0)) (PreH5 : (Crtos_RTrans before current )) (PreH6 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  ((( &( "lock" ) )) # Int  |-> saved)
  **  ((( &( "task" ) )) # Ptr  |-> task)
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
.

Definition GetKTaskDescriptor_partial_solve_wit_6_aux :=
forall (sg: StableGlobalState) (before: VarGlobalState) (X: (Z -> ((VarGlobalState -> Prop) -> Prop))) (current: VarGlobalState) (task: Z)  (PreH1 : (((current.(os_assign) ).(assignRunningTask) ) = 0)) (PreH2 : (task = 0)) (PreH3 : (Crtos_RTrans before current )) (PreH4 : ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X )),
  (os_inv sg current )
  **  (InsideCritical sg current )
|--
  “ (Crtos_GTrans current current ) ”
  &&  “ (((current.(os_assign) ).(assignRunningTask) ) = 0) ”
  &&  “ (task = 0) ”
  &&  “ (Crtos_RTrans before current ) ”
  &&  “ ((@ monadesafe_lib.safeExec  (VarGlobalState -> Prop) Z) (LastSeen (before)) abs_get_ktask_descriptor X ) ”
  &&  (InsideCritical sg current )
  **  (os_inv sg current )
.

Definition GetKTaskDescriptor_partial_solve_wit_6 := GetKTaskDescriptor_partial_solve_wit_6_pure -> GetKTaskDescriptor_partial_solve_wit_6_aux.

Definition GetKTaskDescriptor_which_implies_wit_1 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  (os_inv sg current )
|--
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  (os_inv sg current )
|--
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
).

Definition GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  (os_inv sg current )
|--
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
.

Definition GetKTaskDescriptor_which_implies_wit_2 :=
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
|--
  (os_inv sg current )
) \/
(
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
|--
  (os_inv sg current )
).

Definition GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial :=
forall (sg: StableGlobalState) (before: VarGlobalState) (current: VarGlobalState) ,
  ((&(( &( "Assign" ) )->ₛ "os_running_task")) # Ptr  |-> ((current.(os_assign) ).(assignRunningTask) ))
  **  (wand (store_ptr (&(( &( "Assign" ) )->ₛ "os_running_task")) (((current.(os_assign) ).(assignRunningTask) ))) (os_inv (sg) (current)) )
|--
  (os_inv sg current )
.

Module Type VC_Correct.


Axiom proof_of_GetKTaskDescriptor_safety_wit_1 : GetKTaskDescriptor_safety_wit_1.
Axiom proof_of_GetKTaskDescriptor_safety_wit_2 : GetKTaskDescriptor_safety_wit_2.
Axiom proof_of_GetKTaskDescriptor_safety_wit_3 : GetKTaskDescriptor_safety_wit_3.
Axiom proof_of_GetKTaskDescriptor_entail_wit_1 : GetKTaskDescriptor_entail_wit_1.
Axiom proof_of_GetKTaskDescriptor_return_wit_1 : GetKTaskDescriptor_return_wit_1.
Axiom proof_of_GetKTaskDescriptor_return_wit_2 : GetKTaskDescriptor_return_wit_2.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_1 : GetKTaskDescriptor_partial_solve_wit_1.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_2 : GetKTaskDescriptor_partial_solve_wit_2.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_3 : GetKTaskDescriptor_partial_solve_wit_3.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_4 : GetKTaskDescriptor_partial_solve_wit_4.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure : GetKTaskDescriptor_partial_solve_wit_5_pure.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_5 : GetKTaskDescriptor_partial_solve_wit_5.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure : GetKTaskDescriptor_partial_solve_wit_6_pure.
Axiom proof_of_GetKTaskDescriptor_partial_solve_wit_6 : GetKTaskDescriptor_partial_solve_wit_6.
Axiom proof_of_GetKTaskDescriptor_which_implies_wit_1 : GetKTaskDescriptor_which_implies_wit_1.
Axiom proof_of_GetKTaskDescriptor_which_implies_wit_2 : GetKTaskDescriptor_which_implies_wit_2.

End VC_Correct.
