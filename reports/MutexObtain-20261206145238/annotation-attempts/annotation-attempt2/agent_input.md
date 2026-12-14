# annotation

Read /home/xinra/QualifiedCProgramming/.agents/skills/annotation-designing/SKILL.md and its required documents.

Edit only the listed annotation sources. Generated files change only through symexec. A frozen user spec needs user approval and main's unfreeze before changes. Keep correcting gaps in this attempt; every failed VC comparison must be resolved.

```json
{
  "attempt": "MutexObtain-annotation-r2",
  "round": "MutexObtain-annotation-r2",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/_MutexObtain.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/MutexObtain_lib.v",
    "goal_file": "VC/mutex/MutexObtain_goal.v",
    "proof_auto_file": "VC/mutex/MutexObtain_proof_auto.v",
    "proof_manual_file": "VC/mutex/MutexObtain_proof_manual.v",
    "goal_check_file": "VC/mutex/MutexObtain_goal_check.v",
    "case_name": "MutexObtain",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "present",
  "report": "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/annotation-attempts/annotation-attempt2/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/annotation-attempts/annotation-attempt2/agent_output.md",
  "feedback": "[\n  {\n    \"failure_class\": \"annotation-gap\",\n    \"kind\": \"missing-premise\",\n    \"vcs\": [\n      {\n        \"name\": \"proof_of__MutexObtain_entail_wit_10_nonnull_oc\",\n        \"parent\": null,\n        \"annotation_location\": \"_MutexObtain, positive-acquisition branch, Assert after recursive_cnt++ and before CriticalAreaUnLock\"\n      }\n    ],\n    \"message\": \"The UShort decrement cell contains unsigned_last_nbits(original.mutex_value - 1, 16), whereas the restoration wand requires the unwrapped original.mutex_value - 1. Both alternative antecedents retain only original.mutex_value > 0; the old value 65537 makes the actual cell store 0 and the wand vacuous (its input would store 65536). The antecedent has no independent os_inv resource; both consequents require one. See agent_output for the full countermodel and bound source.\",\n    \"repair_boundary\": \"C body annotation only: preserve the old UShort value upper bound from its store before decrement through the assertion after the four field writes.\"\n  }\n]",
  "feedback_sources": [
    {
      "phase": "vc-checking",
      "attempt_id": "MutexObtain-vc-checking-r1",
      "evidence": [
        "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-checking-r1/agent_report.json",
        "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-checking-r1/agent_output.md"
      ]
    }
  ],
  "previous_attempt": "MutexObtain-vc-checking-r1",
  "plan": "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/annotation-attempts/annotation-attempt2/annotation_plan.json",
  "problem": {
    "problem_statement": "# Mutex Stage 2 shared handoff\n\nUser explicitly approved implementation proofs for every mutex function, then explicitly authorized modifying the QCP controller for this external workspace. This is not permission to weaken approved function contracts, add axioms/Admitted to manual proofs or helper lemmas, or alter original OS C. The user explicitly clarified that native QCP-generated proof_auto files may retain Admitted: preserve them, check generation freshness and compilation, and do not treat those entries as blockers or move them into manual groups. Manual proofs and new helpers must still be complete. This acceptance policy is not a claim of an axiom-free dependency closure.\n\nMain/workspace: /home/xinra/crtos-verify. Original OS source is read-only /home/xinra/crtoslatest, commit 531ac18e2. QCP 2.2.0 tools/libraries: /home/xinra/QualifiedCProgramming. Use tools/rocq/launch-mcp run as the environment launcher for structured controller commands; preserve each supplied argv and cwd. It selects Coq 8.20.1 and COQC_EXE/COQDEP_EXE correctly. Workspace JSON config selects native QCP preprocessing, arch32, little endian, no default CRules, canonical annotated_C/src/kernel inputs and VC outputs.\n\nFreeze target function spec and shared declarations at run initialization. The current predicates/specs are the approved input, including full pending metadata, numeric local bitmap representation, local IPC list states, and the current Lock contracts. Reports: .docs/Report/mutex/2026-12-06-Remaining-Runtime/2026-12-06-01-design.md and 02-review.md; older create/delete/release reviews in .docs/Report/mutex/2026-12-02-Latest-ReleaseAll/. Interpret prior run histories only as reuse candidates; old generated VC are not accepted for this revision.\n\nTrust base: .agents/trustbase.md. Review whitelist: .agents/skills/predicate-and-spec-design/references/review-whitelist.md, entry 001. No extra user whitelist. Its checked-observation exception applies; do not reject frozen contracts merely because Rely=True makes assertS observation conditions stronger than real traces. It does not discharge any actual VC. Existing source/model and byte-layout assumptions remain scoped as documented. Do not add trusted functions.\n\nOriginal mutex.c body targets: _MutexCreate, KMutexCreate, _MutexDelete, KMutexDelete, _MutexObtain, KMutexObtain, _MutexAbandon, KMutexAbandon, KMutexReleaseAllByHolder. Supporting callee proofs must respect the approved target/reused-spec boundaries; LinklistResumeAll in the mutex directory is an explicit auxiliary slice. Getter and Mutex LinklistSuspend interfaces from the remaining-function design are shared prerequisites. A reused spec is conditional proof input, not a new body verification claim. Derivation obligations of selected named specializations still need checks.\n\nBody annotations may use by local, call where, branch controls, Inv/multi-inv and other legal QCP annotations. Do not edit frozen Require/Ensure or shared model semantics to clear a VC. Report concrete proposed semantic change and stop if needed. Main does not take over owner annotations or proof spans.\n\nFollow controller actions exactly: claim owner, use supplied handoff, finalize only after owner stops writing, then proceed through parent check, final-apply and final-check. Never edit state to manufacture acceptance. Each function has a cumulative 150-minute VC proof budget, including proof-related compilation and retries; infrastructure repairs and user waits are excluded. Preserve recoverable progress on expiry or a controller blocker.\n\nUse the existing canonical mutex stems without a version suffix (`MutexCreate`, `KMutexCreate`, `MutexDelete`, `KMutexDelete`, `MutexObtain`, `KMutexObtain`, `MutexAbandon`, `KMutexAbandon`, `KMutexReleaseAllByHolder`, `LinklistResumeAll`). Let controller regeneration replace the old generated files under those names. Earlier `220` runs are proof-reuse inputs. Recheck reused proofs against the regenerated statements. Case libraries contain only case-specific definitions and lemmas. Reuse shared definitions from `lib/` and use the absent policy when the case needs no library.\n\nFinal results must separate verified bodies, assumed/reused contracts, strategy soundness, remaining witnesses and existing global Delay-window/lifecycle limitations. No claim of global OS correctness follows from a local final-check."
  },
  "failed_vcs": [
    {
      "source_attempt": "MutexObtain-vc-checking-r1",
      "manual": "/home/xinra/crtos-verify/verification_runs/MutexObtain-20261206145238/annotation_history/annotation-attempt1/after/VC/mutex/MutexObtain_proof_manual.v",
      "message": "The UShort decrement cell contains unsigned_last_nbits(original.mutex_value - 1, 16), whereas the restoration wand requires the unwrapped original.mutex_value - 1. Both alternative antecedents retain only original.mutex_value > 0; the old value 65537 makes the actual cell store 0 and the wand vacuous (its input would store 65536). The antecedent has no independent os_inv resource; both consequents require one. See agent_output for the full countermodel and bound source.",
      "name": "proof_of__MutexObtain_entail_wit_10_nonnull_oc",
      "parent": null,
      "annotation_location": "_MutexObtain, positive-acquisition branch, Assert after recursive_cnt++ and before CriticalAreaUnLock"
    }
  ],
  "writable_files": [
    "annotated_C/src/kernel/mutex/_MutexObtain.c",
    "VC/mutex/MutexObtain_lib.v"
  ],
  "user_spec": {
    "functions": [
      "_MutexObtain"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-annotation-r2",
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-annotation-r2"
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-annotation-r2",
      "--target-kind",
      "formal-case-lib"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
