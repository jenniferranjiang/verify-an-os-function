# running_slot proof delivery

Completed both assigned spatial split goals and their aggressive-pre-process parent VCs. The borrow proof extracts os_world_wf and assign_world_wf, derives the concrete Assign address from os_global_context/assign_context, normalizes typed and generated field addresses with the official eval_addr rule, cancels the running pointer cell, and introduces its restoring wand by adjunction. All other resources and pure facts are retained and rebuilt without duplication. The restore proof uses derivable1_wand_elim2.

No helper, library, specification, source, statement, prelude, unassigned span, or canonical file was changed. Debug observations were restricted to the provided debug script. Both assigned parent proofs only dispatch to their completed splits using Goal_apply.

Validation: group-development passed; exact group-check passed with exit code 0 and JSON status passed (23.21143 seconds, five current source files recompiled, 43 base objects reused). No forbidden proof command or added assumption was used. No blockers remain in this group. Stopped writing after terminal report.
