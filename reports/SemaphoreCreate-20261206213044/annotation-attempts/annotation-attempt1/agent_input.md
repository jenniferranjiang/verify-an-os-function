# annotation

Read /home/xinra/QualifiedCProgramming/.agents/skills/annotation-designing/SKILL.md and its required documents.

Edit only the listed annotation sources. Generated files change only through symexec. A frozen user spec needs user approval and main's unfreeze before changes. Keep correcting gaps in this attempt; every failed VC comparison must be resolved.

```json
{
  "attempt": "SemaphoreCreate-annotation-r1",
  "round": "SemaphoreCreate-annotation-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/semaphore/_SemaphoreCreateOC.c",
    "formal_directory": "VC/semaphore",
    "formal_case_lib": "VC/semaphore/SemaphoreCreate_lib.v",
    "goal_file": "VC/semaphore/SemaphoreCreate_goal.v",
    "proof_auto_file": "VC/semaphore/SemaphoreCreate_proof_auto.v",
    "proof_manual_file": "VC/semaphore/SemaphoreCreate_proof_manual.v",
    "goal_check_file": "VC/semaphore/SemaphoreCreate_goal_check.v",
    "case_name": "SemaphoreCreate",
    "active_case_theory": "CRTOS_Verify.VC.semaphore"
  },
  "formal_case_lib_policy": "present",
  "report": "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/annotation-attempts/annotation-attempt1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/annotation-attempts/annotation-attempt1/agent_output.md",
  "feedback": "frozen specification changed: {'section': 'extern_coq', 'entry': 'RoleSlotAbs', 'kind': 'removed'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'MsgQueueStable', 'kind': 'removed'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'MsgQueueState', 'kind': 'removed'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'os_recycle', 'kind': 'changed', 'baseline': 'VarGlobalState -> RoleSlotAbs', 'current': 'VarGlobalState -> ServiceSlotAbs'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'role_id', 'kind': 'removed'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'os_idle', 'kind': 'changed', 'baseline': 'VarGlobalState -> list RoleSlotAbs', 'current': 'VarGlobalState -> list ServiceSlotAbs'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'os_msgqueue_stable', 'kind': 'removed'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'os_msgqueues', 'kind': 'removed'}\nfrozen specification changed: {'section': 'extern_coq', 'entry': 'msgqueue_inv', 'kind': 'removed'}\nfrozen specification changed: {'section': 'lib.declarations', 'entry': 'published_world_wf__publish', 'kind': 'changed', 'baseline': 'Lemma\\npublished_world_wf__publish\\n:\\nforall\\nsg\\nst\\np\\nid\\nval\\n,\\nos_world_wf\\nsg\\nst\\n->\\nos_world_wf\\nsg\\n(\\nreplace_semaphores\\n(\\nsemaphore_publish\\np\\nid\\nval\\n(\\nos_semaphores\\nst\\n)\\n)\\nst\\n)\\n.\\nProof\\n.\\nintros\\nsg\\nst\\np\\nid\\nval\\nH\\n.\\ndestruct\\nH\\nas\\n[\\nHcontext\\nHrecycler\\nHidle\\nHcoverage\\n]\\n.\\nconstructor\\n;\\ntry\\nassumption\\n.\\nQed\\n.', 'current': 'Lemma\\npublished_world_wf__publish\\n:\\nforall\\nsg\\nst\\np\\nid\\nval\\n,\\nos_world_wf\\nsg\\nst\\n->\\nos_world_wf\\nsg\\n(\\nreplace_semaphores\\n(\\nsemaphore_publish\\np\\nid\\nval\\n(\\nos_semaphores\\nst\\n)\\n)\\nst\\n)\\n.\\nProof\\n.\\nintros\\nsg\\nst\\np\\nid\\nval\\nH\\n.\\ndestruct\\nH\\nas\\n[\\nHcontext\\nHrecycler\\nHidle\\nHnodup\\nHdomain\\n]\\n.\\nconstructor\\n;\\ntry\\nassumption\\n.\\n-\\nunfold\\nservice_slot_wf\\nin\\n*.\\nsimpl\\n.\\ndestruct\\n(\\nservice_phase\\n(\\nos_recycle\\nst\\n)\\n)\\n;\\ntry\\nassumption\\n.\\ndestruct\\nHrecycler\\nas\\n[\\ndesc\\nHd\\n]\\n.\\nexists\\ndesc\\n.\\ndestruct\\nHd\\n.\\nconstructor\\n;\\nassumption\\n.\\n-\\neapply\\nList\\n.\\nForall_impl\\n;\\n[\\n|\\nexact\\nHidle\\n]\\n.\\nintros\\nslot\\nHslot\\n.\\nunfold\\nservice_slot_wf\\nin\\n*.\\ndestruct\\n(\\nservice_phase\\nslot\\n)\\n;\\ntry\\nassumption\\n.\\ndestruct\\nHslot\\nas\\n[\\ndesc\\nHd\\n]\\n.\\nexists\\ndesc\\n.\\ndestruct\\nHd\\n.\\nconstructor\\n;\\nassumption\\n.\\nQed\\n.'}\nfrozen specification changed: {'section': 'lib.declarations', 'entry': 'dllseg_fresh_value__open_id', 'kind': 'changed', 'baseline': 'Lemma\\ndllseg_fresh_value__open_id\\n:\\nforall\\nwait\\nsem\\nl\\nx\\npx\\ny\\npy\\n,\\ndllseg\\n(\\nstore_semaphore\\nwait\\n)\\nx\\npx\\ny\\npy\\n(\\nmap\\nsemaphore_link_node\\nl\\n)\\n**\\n&\\n(\\nsem\\n#\\n\"Semaphore\"\\n->\\n\u209b\\n\"value\"\\n)\\n#\\nUShort\\n|->\\n0\\n|--\\n\u201c\\n~\\nIn\\nsem\\n(\\nmap\\nsemaphore_addr\\nl\\n)\\n\u201d\\n.\\nProof\\n.\\nintros\\nwait\\nsem\\nl\\n.\\ninduction\\nl\\nas\\n[\\n|\\na\\nl\\nIH\\n]\\n;\\nintros\\nx\\npx\\ny\\npy\\n.\\n-\\nsimpl\\n.\\nIntros_p\\nHends\\n.\\ndump_pre_spatial\\n.\\nsimpl\\n.\\ntauto\\n.\\n-\\nsimpl\\ndllseg\\n.\\nIntros\\nz\\n.\\ndestruct\\n(\\nZ\\n.\\neq_dec\\nsem\\n(\\nsemaphore_addr\\na\\n)\\n)\\nas\\n[\\nHeq\\n|\\nHneq\\n]\\n.\\n+\\nunfold\\nstore_semaphore\\n.\\nIntros_p\\nHa\\n.\\nsubst\\nsem\\n.\\nunfold\\nstore_ushort\\n.\\nIntros_p\\nH1\\n.\\nIntros_p\\nH2\\n.\\nsepcon_right_assoc\\n.\\nlet\\np\\n:=\\nconstr\\n:\\n(\\nsemaphore_addr\\na\\n)\\nin\\nsep_apply_l_atomic\\n(\\ndup_store_2bytes\\n(\\n&\\n(\\np\\n#\\n\"Semaphore\"\\n->\\n\u209b\\n\"value\"\\n)\\n)\\n(\\nsemaphore_value\\na\\n)\\n0\\n)\\n.\\nIntros_p\\nHfalse\\n.\\ncontradiction\\n.\\n+\\nsepcon_right_assoc\\n.\\nsep_apply_l_atomic\\n(\\nIH\\nz\\nx\\ny\\npy\\n)\\n.\\nIntros_p\\nHfresh\\n.\\ndump_pre_spatial\\n.\\nsimpl\\n.\\nintuition\\n.\\nQed\\n.', 'current': 'Lemma\\ndllseg_fresh_value__open_id\\n:\\nforall\\nwait\\nsem\\nl\\nx\\npx\\ny\\npy\\n,\\ndllseg\\n(\\nstore_semaphore\\nwait\\n)\\nx\\npx\\ny\\npy\\n(\\nmap\\nsemaphore_link_node\\nl\\n)\\n**\\n&\\n(\\nsem\\n#\\n\"Semaphore\"\\n->\\n\u209b\\n\"value\"\\n)\\n#\\nUShort\\n|->\\n0\\n|--\\n\u201c\\n~\\nIn\\nsem\\n(\\nmap\\nsemaphore_addr\\nl\\n)\\n\u201d\\n.\\nProof\\n.\\nintros\\nwait\\nsem\\nl\\n.\\ninduction\\nl\\nas\\n[\\n|\\na\\nl\\nIH\\n]\\n;\\nintros\\nx\\npx\\ny\\npy\\n.\\n-\\nsimpl\\n.\\nIntros_p\\nHends\\n.\\ndump_pre_spatial\\n.\\nsimpl\\n.\\ntauto\\n.\\n-\\nsimpl\\ndllseg\\n.\\nIntros\\nz\\n.\\ndestruct\\n(\\nZ\\n.\\neq_dec\\nsem\\n(\\nsemaphore_addr\\na\\n)\\n)\\nas\\n[\\nHeq\\n|\\nHneq\\n]\\n.\\n+\\nunfold\\nstore_semaphore\\n.\\nIntros_p\\nHa\\n.\\nsubst\\nsem\\n.\\nsepcon_right_assoc\\n.\\nlet\\np\\n:=\\nconstr\\n:\\n(\\nsemaphore_addr\\na\\n)\\nin\\nlet\\nfield\\n:=\\nconstr\\n:\\n(\\n&\\n(\\np\\n#\\n\"Semaphore\"\\n->\\n\u209b\\n\"value\"\\n)\\n)\\nin\\nsep_apply_l_atomic\\n(\\nstore_ushort_undef_store_ushort\\nfield\\n(\\nsemaphore_value\\na\\n)\\n)\\n;\\nsep_apply_l_atomic\\n(\\nstore_ushort_undef_store_ushort\\nfield\\n0\\n)\\n;\\nsep_apply_l_atomic\\n(\\nundef_store_int_exclusive\\n2\\n2\\nfield\\nltac\\n:\\n(\\nlia\\n)\\n)\\n.\\nIntros_p\\nHfalse\\n.\\ncontradiction\\n.\\n+\\nsepcon_right_assoc\\n.\\nsep_apply_l_atomic\\n(\\nIH\\nz\\nx\\ny\\npy\\n)\\n.\\nIntros_p\\nHfresh\\n.\\ndump_pre_spatial\\n.\\nsimpl\\n.\\nintuition\\n.\\nQed\\n.'}\nfrozen specification changed: {'section': 'lib.declarations', 'entry': 'atomic_normal_return__returns', 'kind': 'changed', 'baseline': 'Lemma\\natomic_normal_return__returns\\n{\\nA\\n:\\nType\\n}\\n(\\ncmd\\n:\\nprogram\\nVarGlobalState\\nA\\n)\\n(\\nbefore\\nst\\nafter\\n:\\nVarGlobalState\\n)\\n(\\na\\n:\\nA\\n)\\nX\\n:\\nCrtos_RTrans\\nbefore\\nst\\n->\\nMonadErr\\n.\\nnrm\\ncmd\\nst\\na\\nafter\\n->\\nsafeExec\\n(\\nLastSeen\\nbefore\\n)\\n(\\ntask_atomic_cmd\\ncmd\\n)\\nX\\n->\\nsafeExec\\n(\\nLastSeen\\nafter\\n)\\n(\\nMonadErr\\n.\\nret\\na\\n)\\nX\\n.\\nProof\\n.\\nintros\\nHrely\\nHstep\\nHsafe\\n.\\neapply\\n(\\nhighstependret_derive\\n(\\ntask_atomic_cmd\\ncmd\\n)\\n(\\nLastSeen\\nbefore\\n)\\na\\n(\\nfun\\n_\\n=>\\nLastSeen\\nafter\\n)\\n)\\n;\\n[\\n|\\nexact\\nHsafe\\n]\\n.\\nintros\\nstates\\nHstates\\n.\\nexists\\n(\\nCrtos_RTrans\\nafter\\n)\\n.\\nsplit\\n.\\n-\\nexists\\nst\\n,\\nafter\\n.\\nsplit\\n.\\n+\\napply\\n(\\nproj2\\n(\\nHstates\\nst\\n)\\n)\\n.\\nexact\\nHrely\\n.\\n+\\nsplit\\n;\\n[\\nexact\\nHstep\\n|\\nreflexivity\\n]\\n.\\n-\\nunfold\\nLastSeen\\n.\\nreflexivity\\n.\\nQed\\n.', 'current': 'Lemma\\natomic_normal_return__returns\\n{\\nA\\n:\\nType\\n}\\n(\\ncmd\\n:\\nprogram\\nVarGlobalState\\nA\\n)\\n(\\nbefore\\nst\\nafter\\n:\\nVarGlobalState\\n)\\n(\\na\\n:\\nA\\n)\\nX\\n:\\nCrtos_RTrans\\nbefore\\nst\\n->\\ncurrent_task_running\\nst\\n->\\nMonadErr\\n.\\nnrm\\ncmd\\nst\\na\\nafter\\n->\\nsafeExec\\n(\\nLastSeen\\nbefore\\n)\\n(\\ntask_atomic_cmd\\ncmd\\n)\\nX\\n->\\nsafeExec\\n(\\nLastSeen\\nafter\\n)\\n(\\nMonadErr\\n.\\nret\\na\\n)\\nX\\n.\\nProof\\n.\\nintros\\nHrely\\nHrun\\nHstep\\nHsafe\\n.\\neapply\\n(\\nhighstependret_derive\\n(\\ntask_atomic_cmd\\ncmd\\n)\\n(\\nLastSeen\\nbefore\\n)\\na\\n(\\nfun\\n_\\n=>\\nLastSeen\\nafter\\n)\\n)\\n;\\n[\\n|\\nexact\\nHsafe\\n]\\n.\\nintros\\nstates\\nHstates\\n.\\nexists\\n(\\nCrtos_RTrans\\nafter\\n)\\n.\\nsplit\\n.\\n-\\neapply\\n(\\ntask_atomic_cmd_intro\\ncmd\\nstates\\nst\\na\\nafter\\n)\\n.\\n+\\napply\\n(\\nproj2\\n(\\nHstates\\nst\\n)\\n)\\n.\\nexact\\nHrely\\n.\\n+\\nexact\\nHrun\\n.\\n+\\nexact\\nHstep\\n.\\n-\\nunfold\\nLastSeen\\n.\\nreflexivity\\n.\\nQed\\n.'}",
  "feedback_sources": [],
  "previous_attempt": null,
  "plan": "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/annotation-attempts/annotation-attempt1/annotation_plan.json",
  "problem": {
    "problem_statement": "User approved Stage 2 and canonical overwrite of the three migrated semaphore targets at CRTOS revision 4fc346f9. Reuse existing canonical and historical manual proofs only after checking current generated witnesses. Freeze the existing target contracts and shared model semantics. Use .agents/trustbase.md and review-whitelist.md entry 001 for observation assertS. Existing callee contracts are reused-spec boundaries. Preserve native generated proof_auto including generator-emitted Admitted; no Admitted, Abort or new assumptions in manual or helper proofs. Current QCP 2.2.0 external layout, 32-bit little endian no_crules and native preprocessing. Use tools/rocq/launch-mcp run for all handoff invocations. C annotation repairs allowed within frozen contract; report any required semantic changes. Budget 150 minutes proof and proof-related compile per case. Preserve original formal stem.",
    "target_function": "_SemaphoreCreate"
  },
  "failed_vcs": [],
  "writable_files": [
    "annotated_C/src/kernel/semaphore/_SemaphoreCreateOC.c",
    "VC/semaphore/SemaphoreCreate_lib.v"
  ],
  "user_spec": {
    "functions": [
      "_SemaphoreCreate"
    ],
    "frozen": true
  }
}
```

Use exact argv and cwd. A shell-only tool must quote arguments for its actual shell. Keep the terminal session until exit; checks need exit code 0 and JSON passed.

```json
[
  {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-annotation-r1",
      "--target-kind",
      "formal-case-lib-design"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "symexec",
      "--run",
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-annotation-r1"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  {
    "argv": [
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-annotation-r1",
      "--target-kind",
      "formal-case-lib"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
