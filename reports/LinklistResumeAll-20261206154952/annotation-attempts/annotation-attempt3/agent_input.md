# annotation

Read /home/xinra/QualifiedCProgramming/.agents/skills/annotation-designing/SKILL.md and its required documents.

Edit only the listed annotation sources. Generated files change only through symexec. A frozen user spec needs user approval and main's unfreeze before changes. Keep correcting gaps in this attempt; every failed VC comparison must be resolved.

```json
{
  "attempt": "LinklistResumeAll-annotation-r3",
  "round": "LinklistResumeAll-annotation-r3",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/LinklistResumeAll.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/LinklistResumeAll_lib.v",
    "goal_file": "VC/mutex/LinklistResumeAll_goal.v",
    "proof_auto_file": "VC/mutex/LinklistResumeAll_proof_auto.v",
    "proof_manual_file": "VC/mutex/LinklistResumeAll_proof_manual.v",
    "goal_check_file": "VC/mutex/LinklistResumeAll_goal_check.v",
    "case_name": "LinklistResumeAll",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/annotation-attempts/annotation-attempt3/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/annotation-attempts/annotation-attempt3/agent_output.md",
  "feedback": "[\n  {\n    \"failure_class\": \"annotation-gap\",\n    \"kind\": \"missing-premise\",\n    \"vcs\": [\n      {\n        \"name\": \"proof_of_LinklistResumeAll_which_implies_wit_5\",\n        \"parent\": null,\n        \"annotation_location\": \"annotated_C/src/kernel/mutex/LinklistResumeAll.c:157, return the borrowed next-pointer cell after reading list->node_next in the published and mutex scopes\"\n      },\n      {\n        \"name\": \"proof_of_LinklistResumeAll_which_implies_wit_6\",\n        \"parent\": null,\n        \"annotation_location\": \"annotated_C/src/kernel/mutex/LinklistResumeAll.c:157, return the borrowed next-pointer cell after reading list->node_next in the published and mutex scopes\"\n      }\n    ],\n    \"message\": \"Both alternatives of both parent VCs omit the equality between list_2 and resume_all_queue_head(selected). The owned store_ptr is at list_2.node_next, but the antecedent of mutex_resume_next_restore is store_ptr at resume_all_queue_head(selected).node_next. Choose two distinct valid aligned disjoint slot addresses and next = 0. The left partition owns the actual pointer cell and the right partition owns the expected pointer cell. On the right partition the wand holds vacuously since every heap satisfying its antecedent overlaps the expected cell already in that partition. Choose sg.os_recycler_slot disjoint from both cells, so their union cannot supply the mandatory Int cell in os_inv. This refutes each alternative, not merely its spatial split.\",\n    \"repair_boundary\": \"C body annotation only: retain list == resume_all_queue_head(selected) in the next-slot restoration which-implies antecedent for both scopes, or use list consistently as the wand's address argument.\"\n  }\n]",
  "feedback_sources": [
    {
      "phase": "vc-checking",
      "attempt_id": "LinklistResumeAll-vc-checking-r2",
      "evidence": [
        "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-checking-r2/agent_report.json",
        "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-checking-r2/agent_output.md"
      ]
    }
  ],
  "previous_attempt": "LinklistResumeAll-vc-checking-r2",
  "plan": "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/annotation-attempts/annotation-attempt3/annotation_plan.json",
  "problem": {
    "problem_statement": "# Mutex Stage 2 shared handoff\n\nUser explicitly approved implementation proofs for every mutex function, then explicitly authorized modifying the QCP controller for this external workspace. This is not permission to weaken approved function contracts, add axioms/Admitted to manual proofs or helper lemmas, or alter original OS C. The user explicitly clarified that native QCP-generated proof_auto files may retain Admitted: preserve them, check generation freshness and compilation, and do not treat those entries as blockers or move them into manual groups. Manual proofs and new helpers must still be complete. This acceptance policy is not a claim of an axiom-free dependency closure.\n\nMain/workspace: /home/xinra/crtos-verify. Original OS source is read-only /home/xinra/crtoslatest, commit 531ac18e2. QCP 2.2.0 tools/libraries: /home/xinra/QualifiedCProgramming. Use tools/rocq/launch-mcp run as the environment launcher for structured controller commands; preserve each supplied argv and cwd. It selects Coq 8.20.1 and COQC_EXE/COQDEP_EXE correctly. Workspace JSON config selects native QCP preprocessing, arch32, little endian, no default CRules, canonical annotated_C/src/kernel inputs and VC outputs.\n\nFreeze target function spec and shared declarations at run initialization. The current predicates/specs are the approved input, including full pending metadata, numeric local bitmap representation, local IPC list states, and the current Lock contracts. Reports: .docs/Report/mutex/2026-12-06-Remaining-Runtime/2026-12-06-01-design.md and 02-review.md; older create/delete/release reviews in .docs/Report/mutex/2026-12-02-Latest-ReleaseAll/. Interpret prior run histories only as reuse candidates; old generated VC are not accepted for this revision.\n\nTrust base: .agents/trustbase.md. Review whitelist: .agents/skills/predicate-and-spec-design/references/review-whitelist.md, entry 001. No extra user whitelist. Its checked-observation exception applies; do not reject frozen contracts merely because Rely=True makes assertS observation conditions stronger than real traces. It does not discharge any actual VC. Existing source/model and byte-layout assumptions remain scoped as documented. Do not add trusted functions.\n\nOriginal mutex.c body targets: _MutexCreate, KMutexCreate, _MutexDelete, KMutexDelete, _MutexObtain, KMutexObtain, _MutexAbandon, KMutexAbandon, KMutexReleaseAllByHolder. Supporting callee proofs must respect the approved target/reused-spec boundaries; LinklistResumeAll in the mutex directory is an explicit auxiliary slice. Getter and Mutex LinklistSuspend interfaces from the remaining-function design are shared prerequisites. A reused spec is conditional proof input, not a new body verification claim. Derivation obligations of selected named specializations still need checks.\n\nBody annotations may use by local, call where, branch controls, Inv/multi-inv and other legal QCP annotations. Do not edit frozen Require/Ensure or shared model semantics to clear a VC. Report concrete proposed semantic change and stop if needed. Main does not take over owner annotations or proof spans.\n\nFollow controller actions exactly: claim owner, use supplied handoff, finalize only after owner stops writing, then proceed through parent check, final-apply and final-check. Never edit state to manufacture acceptance. Each function has a cumulative 150-minute VC proof budget, including proof-related compilation and retries; infrastructure repairs and user waits are excluded. Preserve recoverable progress on expiry or a controller blocker.\n\nUse the existing canonical mutex stems without a version suffix (`MutexCreate`, `KMutexCreate`, `MutexDelete`, `KMutexDelete`, `MutexObtain`, `KMutexObtain`, `MutexAbandon`, `KMutexAbandon`, `KMutexReleaseAllByHolder`, `LinklistResumeAll`). Let controller regeneration replace the old generated files under those names. Earlier `220` runs are proof-reuse inputs. Recheck reused proofs against the regenerated statements. Case libraries contain only case-specific definitions and lemmas. Reuse shared definitions from `lib/` and use the absent policy when the case needs no library.\n\nFinal results must separate verified bodies, assumed/reused contracts, strategy soundness, remaining witnesses and existing global Delay-window/lifecycle limitations. No claim of global OS correctness follows from a local final-check.\n\nThe final report requested by the user must list every function that passed final-check and its proof time. Preserve `timing_summary.json`, group `tool_calls.jsonl` and owner notes. Record recognisable intervals for proof reasoning/editing and its Rocq checks, separately from annotation, VC generation/review, build lock/dependency waits, controller repair, publication and final-check replay. Deduplicate group tool calls already included in owner time. Report cumulative work and real elapsed time separately for parallel groups. Mark any legacy intervals whose contents cannot be recovered as estimates or mixed time."
  },
  "failed_vcs": [
    {
      "source_attempt": "LinklistResumeAll-vc-checking-r2",
      "manual": "/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history/annotation-attempt2/after/VC/mutex/LinklistResumeAll_proof_manual.v",
      "message": "Both alternatives of both parent VCs omit the equality between list_2 and resume_all_queue_head(selected). The owned store_ptr is at list_2.node_next, but the antecedent of mutex_resume_next_restore is store_ptr at resume_all_queue_head(selected).node_next. Choose two distinct valid aligned disjoint slot addresses and next = 0. The left partition owns the actual pointer cell and the right partition owns the expected pointer cell. On the right partition the wand holds vacuously since every heap satisfying its antecedent overlaps the expected cell already in that partition. Choose sg.os_recycler_slot disjoint from both cells, so their union cannot supply the mandatory Int cell in os_inv. This refutes each alternative, not merely its spatial split.",
      "name": "proof_of_LinklistResumeAll_which_implies_wit_5",
      "parent": null,
      "annotation_location": "annotated_C/src/kernel/mutex/LinklistResumeAll.c:157, return the borrowed next-pointer cell after reading list->node_next in the published and mutex scopes"
    },
    {
      "source_attempt": "LinklistResumeAll-vc-checking-r2",
      "manual": "/home/xinra/crtos-verify/verification_runs/LinklistResumeAll-20261206154952/annotation_history/annotation-attempt2/after/VC/mutex/LinklistResumeAll_proof_manual.v",
      "message": "Both alternatives of both parent VCs omit the equality between list_2 and resume_all_queue_head(selected). The owned store_ptr is at list_2.node_next, but the antecedent of mutex_resume_next_restore is store_ptr at resume_all_queue_head(selected).node_next. Choose two distinct valid aligned disjoint slot addresses and next = 0. The left partition owns the actual pointer cell and the right partition owns the expected pointer cell. On the right partition the wand holds vacuously since every heap satisfying its antecedent overlaps the expected cell already in that partition. Choose sg.os_recycler_slot disjoint from both cells, so their union cannot supply the mandatory Int cell in os_inv. This refutes each alternative, not merely its spatial split.",
      "name": "proof_of_LinklistResumeAll_which_implies_wit_6",
      "parent": null,
      "annotation_location": "annotated_C/src/kernel/mutex/LinklistResumeAll.c:157, return the borrowed next-pointer cell after reading list->node_next in the published and mutex scopes"
    }
  ],
  "writable_files": [
    "annotated_C/src/kernel/mutex/LinklistResumeAll.c",
    "VC/mutex/LinklistResumeAll_lib.v"
  ],
  "user_spec": {
    "functions": [
      "LinklistResumeAll"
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-annotation-r3",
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-annotation-r3"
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-annotation-r3",
      "--target-kind",
      "formal-case-lib"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
