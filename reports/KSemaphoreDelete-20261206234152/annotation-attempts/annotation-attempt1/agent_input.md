# annotation

Read /home/xinra/QualifiedCProgramming/.agents/skills/annotation-designing/SKILL.md and its required documents.

Edit only the listed annotation sources. Generated files change only through symexec. A frozen user spec needs user approval and main's unfreeze before changes. Keep correcting gaps in this attempt; every failed VC comparison must be resolved.

```json
{
  "attempt": "KSemaphoreDelete-annotation-r1",
  "round": "KSemaphoreDelete-annotation-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/semaphore/KSemaphoreDeleteOC.c",
    "formal_directory": "VC/semaphore",
    "formal_case_lib": "VC/semaphore/KSemaphoreDelete_lib.v",
    "goal_file": "VC/semaphore/KSemaphoreDelete_goal.v",
    "proof_auto_file": "VC/semaphore/KSemaphoreDelete_proof_auto.v",
    "proof_manual_file": "VC/semaphore/KSemaphoreDelete_proof_manual.v",
    "goal_check_file": "VC/semaphore/KSemaphoreDelete_goal_check.v",
    "case_name": "KSemaphoreDelete",
    "active_case_theory": "CRTOS_Verify.VC.semaphore"
  },
  "formal_case_lib_policy": "present",
  "report": "/home/xinra/crtos-verify/reports/KSemaphoreDelete-20261206234152/annotation-attempts/annotation-attempt1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/KSemaphoreDelete-20261206234152/annotation-attempts/annotation-attempt1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "plan": "/home/xinra/crtos-verify/reports/KSemaphoreDelete-20261206234152/annotation-attempts/annotation-attempt1/annotation_plan.json",
  "problem": {
    "problem_statement": "Use original stem and prove the OC forwarding wrapper under the approved checked deletion entry: exclude IDs referenced by published dataqueue on actual lock observations. Keep both frozen C contract spellings and the updated shared Rocq model. Reuse historical proofs. Native generated proof_auto Admitted is allowed, no assumptions in manual. Current CRTOS tool configs and trustbase apply. Body _SemaphoreDelete is validated by its separate canonical run. Use tools/rocq/launch-mcp run. Per-function proof budget 150 minutes.",
    "target_function": "KSemaphoreDelete"
  },
  "failed_vcs": [],
  "writable_files": [
    "annotated_C/src/kernel/semaphore/KSemaphoreDeleteOC.c",
    "VC/semaphore/KSemaphoreDelete_lib.v"
  ],
  "user_spec": {
    "functions": [
      "KSemaphoreDelete",
      "_SemaphoreDelete"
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
      "KSemaphoreDelete-20261206234152",
      "--round",
      "KSemaphoreDelete-annotation-r1",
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
      "KSemaphoreDelete-20261206234152",
      "--round",
      "KSemaphoreDelete-annotation-r1"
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
      "KSemaphoreDelete-20261206234152",
      "--round",
      "KSemaphoreDelete-annotation-r1",
      "--target-kind",
      "formal-case-lib"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
