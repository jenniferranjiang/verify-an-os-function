# annotation

Read /home/xinra/QualifiedCProgramming/.agents/skills/annotation-designing/SKILL.md and its required documents.

Edit only the listed annotation sources. Generated files change only through symexec. A frozen user spec needs user approval and main's unfreeze before changes. Keep correcting gaps in this attempt; every failed VC comparison must be resolved.

```json
{
  "attempt": "SemaphoreObtainRuntime-annotation-r1",
  "round": "SemaphoreObtainRuntime-annotation-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/semaphore/_SemaphoreObtain.c",
    "formal_directory": "VC/semaphore",
    "formal_case_lib": "VC/semaphore/SemaphoreObtainRuntime_lib.v",
    "goal_file": "VC/semaphore/SemaphoreObtainRuntime_goal.v",
    "proof_auto_file": "VC/semaphore/SemaphoreObtainRuntime_proof_auto.v",
    "proof_manual_file": "VC/semaphore/SemaphoreObtainRuntime_proof_manual.v",
    "goal_check_file": "VC/semaphore/SemaphoreObtainRuntime_goal_check.v",
    "case_name": "SemaphoreObtainRuntime",
    "active_case_theory": "CRTOS_Verify.VC.semaphore"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/annotation-attempts/annotation-attempt1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/annotation-attempts/annotation-attempt1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "plan": "/home/xinra/crtos-verify/reports/SemaphoreObtainRuntime-20261206213044/annotation-attempts/annotation-attempt1/annotation_plan.json",
  "problem": {
    "problem_statement": "User approved Stage 2 and canonical overwrite of the three migrated semaphore targets at CRTOS revision 4fc346f9. Reuse existing canonical and historical manual proofs only after checking current generated witnesses. Freeze the existing target contracts and shared model semantics. Use .agents/trustbase.md and review-whitelist.md entry 001 for observation assertS. Existing callee contracts are reused-spec boundaries. Preserve native generated proof_auto including generator-emitted Admitted; no Admitted, Abort or new assumptions in manual or helper proofs. Current QCP 2.2.0 external layout, 32-bit little endian no_crules and native preprocessing. Use tools/rocq/launch-mcp run for all handoff invocations. C annotation repairs allowed within frozen contract; report any required semantic changes. Budget 150 minutes proof and proof-related compile per case. Preserve original formal stem.",
    "target_function": "_SemaphoreObtain"
  },
  "failed_vcs": [],
  "writable_files": [
    "annotated_C/src/kernel/semaphore/_SemaphoreObtain.c",
    "VC/semaphore/SemaphoreObtainRuntime_lib.v"
  ],
  "user_spec": {
    "functions": [
      "_SemaphoreObtain"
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
      "SemaphoreObtainRuntime-20261206213044",
      "--round",
      "SemaphoreObtainRuntime-annotation-r1",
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
      "SemaphoreObtainRuntime-20261206213044",
      "--round",
      "SemaphoreObtainRuntime-annotation-r1"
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
      "SemaphoreObtainRuntime-20261206213044",
      "--round",
      "SemaphoreObtainRuntime-annotation-r1",
      "--target-kind",
      "formal-case-lib"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
