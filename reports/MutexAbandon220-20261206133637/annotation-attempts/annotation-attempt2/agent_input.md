# annotation

Read /home/xinra/QualifiedCProgramming/.agents/skills/annotation-designing/SKILL.md and its required documents.

Edit only the listed annotation sources. Generated files change only through symexec. A frozen user spec needs user approval and main's unfreeze before changes. Keep correcting gaps in this attempt; every failed VC comparison must be resolved.

```json
{
  "attempt": "MutexAbandon220-annotation-r2",
  "round": "MutexAbandon220-annotation-r2",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/_MutexAbandon.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/MutexAbandon220_lib.v",
    "goal_file": "VC/mutex/MutexAbandon220_goal.v",
    "proof_auto_file": "VC/mutex/MutexAbandon220_proof_auto.v",
    "proof_manual_file": "VC/mutex/MutexAbandon220_proof_manual.v",
    "goal_check_file": "VC/mutex/MutexAbandon220_goal_check.v",
    "case_name": "MutexAbandon220",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/annotation-attempts/annotation-attempt2/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/annotation-attempts/annotation-attempt2/agent_output.md",
  "feedback": "[\n  {\n    \"failure_class\": \"annotation-gap\",\n    \"kind\": \"missing-premise\",\n    \"vcs\": [\n      {\n        \"name\": \"proof_of__MutexAbandon_which_implies_wit_15\",\n        \"parent\": null,\n        \"annotation_location\": \"_MutexAbandon queued-waiter branch, which implies after recursive_cnt++ and before LinklistResume\"\n      }\n    ],\n    \"message\": \"The antecedent binds task and waiter independently. It owns holder |-> waiter and the cur_prio cell at task, plus a wand from exactly the owned field bundle to the new invariant. The consequent asserts task = waiter. The holder cell stores waiter but contains no equality with the different base pointer task. Pick distinct aligned addresses with disjoint fields and the stated contents. With no invariant footprint supplied, the wand can hold vacuously when its non-empty antecedent cannot be added disjointly; it does not establish that equality. Both generated alternatives assert the same missing equality.\",\n    \"repair_boundary\": \"C body annotation only; use the earlier container-of pointer bridge in the antecedent, or drop redundant consequent equality.\"\n  }\n]",
  "feedback_sources": [
    {
      "phase": "vc-checking",
      "attempt_id": "MutexAbandon220-vc-checking-r1",
      "evidence": [
        "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/rounds/MutexAbandon220-vc-checking-r1/agent_report.json",
        "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/rounds/MutexAbandon220-vc-checking-r1/agent_output.md"
      ]
    }
  ],
  "previous_attempt": "MutexAbandon220-vc-checking-r1",
  "plan": "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/annotation-attempts/annotation-attempt2/annotation_plan.json",
  "problem": {
    "problem_statement": "# Mutex Stage 2 shared handoff\n\nUser explicitly approved implementation proofs for every mutex function, then explicitly authorized modifying the QCP controller for this external workspace. This is not permission to weaken approved function contracts, add axioms/Admitted, or alter original OS C.\n\nMain/workspace: /home/xinra/crtos-verify. Original OS source is read-only /home/xinra/crtoslatest, commit 531ac18e2. QCP 2.2.0 tools/libraries: /home/xinra/QualifiedCProgramming. Use tools/rocq/launch-mcp run as the environment launcher for structured controller commands; preserve each supplied argv and cwd. It selects Coq 8.20.1 and COQC_EXE/COQDEP_EXE correctly. Workspace JSON config selects native QCP preprocessing, arch32, little endian, no default CRules, canonical annotated_C/src/kernel inputs and VC outputs.\n\nFreeze target function spec and shared declarations at run initialization. The current predicates/specs are the approved input, including full pending metadata, numeric local bitmap representation, local IPC list states, and the current Lock contracts. Reports: .docs/Report/mutex/2026-12-06-Remaining-Runtime/2026-12-06-01-design.md and 02-review.md; older create/delete/release reviews in .docs/Report/mutex/2026-12-02-Latest-ReleaseAll/. Interpret prior run histories only as reuse candidates; old generated VC are not accepted for this revision.\n\nTrust base: .agents/trustbase.md. Review whitelist: .agents/skills/predicate-and-spec-design/references/review-whitelist.md, entry 001. No extra user whitelist. Its checked-observation exception applies; do not reject frozen contracts merely because Rely=True makes assertS observation conditions stronger than real traces. It does not discharge any actual VC. Existing source/model and byte-layout assumptions remain scoped as documented. Do not add trusted functions.\n\nOriginal mutex.c body targets: _MutexCreate, KMutexCreate, _MutexDelete, KMutexDelete, _MutexObtain, KMutexObtain, _MutexAbandon, KMutexAbandon, KMutexReleaseAllByHolder. Supporting callee proofs must respect the approved target/reused-spec boundaries; LinklistResumeAll in the mutex directory is an explicit auxiliary slice. Getter and Mutex LinklistSuspend interfaces from the remaining-function design are shared prerequisites. A reused spec is conditional proof input, not a new body verification claim. Derivation obligations of selected named specializations still need checks.\n\nBody annotations may use by local, call where, branch controls, Inv/multi-inv and other legal QCP annotations. Do not edit frozen Require/Ensure or shared model semantics to clear a VC. Report concrete proposed semantic change and stop if needed. Main does not take over owner annotations or proof spans.\n\nFollow controller actions exactly: claim owner, use supplied handoff, finalize only after owner stops writing, then proceed through parent check, final-apply and final-check. Never edit state to manufacture acceptance. Each function has a cumulative 150-minute VC proof budget, including proof-related compilation and retries; infrastructure repairs and user waits are excluded. Preserve recoverable progress on expiry or a controller blocker.\n\nFinal results must separate verified bodies, assumed/reused contracts, strategy soundness, remaining witnesses and existing global Delay-window/lifecycle limitations. No claim of global OS correctness follows from a local final-check.",
    "target_function": "_MutexAbandon"
  },
  "failed_vcs": [
    {
      "source_attempt": "MutexAbandon220-vc-checking-r1",
      "manual": "/home/xinra/crtos-verify/verification_runs/MutexAbandon220-20261206133637/annotation_history/annotation-attempt1/after/VC/mutex/MutexAbandon220_proof_manual.v",
      "message": "The antecedent binds task and waiter independently. It owns holder |-> waiter and the cur_prio cell at task, plus a wand from exactly the owned field bundle to the new invariant. The consequent asserts task = waiter. The holder cell stores waiter but contains no equality with the different base pointer task. Pick distinct aligned addresses with disjoint fields and the stated contents. With no invariant footprint supplied, the wand can hold vacuously when its non-empty antecedent cannot be added disjointly; it does not establish that equality. Both generated alternatives assert the same missing equality.",
      "name": "proof_of__MutexAbandon_which_implies_wit_15",
      "parent": null,
      "annotation_location": "_MutexAbandon queued-waiter branch, which implies after recursive_cnt++ and before LinklistResume"
    }
  ],
  "writable_files": [
    "annotated_C/src/kernel/mutex/_MutexAbandon.c",
    "VC/mutex/MutexAbandon220_lib.v"
  ],
  "user_spec": {
    "functions": [
      "_MutexAbandon"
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
      "/home/xinra/QualifiedCProgramming/.venv/bin/python",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "MutexAbandon220-20261206133637",
      "--round",
      "MutexAbandon220-annotation-r2",
      "--target-kind",
      "formal-case-lib-design"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  {
    "argv": [
      "/home/xinra/QualifiedCProgramming/.venv/bin/python",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "symexec",
      "--run",
      "MutexAbandon220-20261206133637",
      "--round",
      "MutexAbandon220-annotation-r2"
    ],
    "cwd": "/home/xinra/crtos-verify"
  },
  {
    "argv": [
      "/home/xinra/QualifiedCProgramming/.venv/bin/python",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-check",
      "--run",
      "MutexAbandon220-20261206133637",
      "--round",
      "MutexAbandon220-annotation-r2",
      "--target-kind",
      "formal-case-lib"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
