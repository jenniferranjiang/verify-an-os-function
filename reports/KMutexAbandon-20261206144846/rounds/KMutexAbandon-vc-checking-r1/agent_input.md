# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "KMutexAbandon-vc-checking-r1",
  "round": "KMutexAbandon-vc-checking-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/KMutexAbandon.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/KMutexAbandon_lib.v",
    "goal_file": "VC/mutex/KMutexAbandon_goal.v",
    "proof_auto_file": "VC/mutex/KMutexAbandon_proof_auto.v",
    "proof_manual_file": "VC/mutex/KMutexAbandon_proof_manual.v",
    "goal_check_file": "VC/mutex/KMutexAbandon_goal_check.v",
    "case_name": "KMutexAbandon",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "absent",
  "report": "/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-checking-r1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-checking-r1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-checking-r1/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/KMutexAbandon-20261206144846/rounds/KMutexAbandon-vc-checking-r1/KMutexAbandon_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of_KMutexAbandon_entail_wit_1_split_goal_1": {
        "name": "proof_of_KMutexAbandon_entail_wit_1_split_goal_1",
        "parent": "proof_of_KMutexAbandon_entail_wit_1",
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_1_split_goal_1 : KMutexAbandon_entail_wit_1_split_goal_1.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_1": {
        "name": "proof_of_KMutexAbandon_entail_wit_1",
        "parent": null,
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_1 : KMutexAbandon_entail_wit_1.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_2_split_goal_1": {
        "name": "proof_of_KMutexAbandon_entail_wit_2_split_goal_1",
        "parent": "proof_of_KMutexAbandon_entail_wit_2",
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_1 : KMutexAbandon_entail_wit_2_split_goal_1.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_2_split_goal_2": {
        "name": "proof_of_KMutexAbandon_entail_wit_2_split_goal_2",
        "parent": "proof_of_KMutexAbandon_entail_wit_2",
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_2 : KMutexAbandon_entail_wit_2_split_goal_2.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial": {
        "name": "proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial",
        "parent": "proof_of_KMutexAbandon_entail_wit_2",
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial : KMutexAbandon_entail_wit_2_split_goal_spatial.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_2": {
        "name": "proof_of_KMutexAbandon_entail_wit_2",
        "parent": null,
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_2 : KMutexAbandon_entail_wit_2.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_3": {
        "name": "proof_of_KMutexAbandon_entail_wit_3",
        "parent": null,
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_3 : KMutexAbandon_entail_wit_3.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_4_split_goal_1": {
        "name": "proof_of_KMutexAbandon_entail_wit_4_split_goal_1",
        "parent": "proof_of_KMutexAbandon_entail_wit_4",
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_1 : KMutexAbandon_entail_wit_4_split_goal_1.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_4_split_goal_2": {
        "name": "proof_of_KMutexAbandon_entail_wit_4_split_goal_2",
        "parent": "proof_of_KMutexAbandon_entail_wit_4",
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_2 : KMutexAbandon_entail_wit_4_split_goal_2.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_4_split_goal_3": {
        "name": "proof_of_KMutexAbandon_entail_wit_4_split_goal_3",
        "parent": "proof_of_KMutexAbandon_entail_wit_4",
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_4_split_goal_3 : KMutexAbandon_entail_wit_4_split_goal_3.\n"
      },
      "proof_of_KMutexAbandon_entail_wit_4": {
        "name": "proof_of_KMutexAbandon_entail_wit_4",
        "parent": null,
        "statement": "Lemma proof_of_KMutexAbandon_entail_wit_4 : KMutexAbandon_entail_wit_4.\n"
      },
      "proof_of_KMutexAbandon_return_wit_3": {
        "name": "proof_of_KMutexAbandon_return_wit_3",
        "parent": null,
        "statement": "Lemma proof_of_KMutexAbandon_return_wit_3 : KMutexAbandon_return_wit_3.\n"
      },
      "proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1": {
        "name": "proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1",
        "parent": "proof_of_KMutexAbandon_partial_solve_wit_3_pure",
        "statement": "Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1 : KMutexAbandon_partial_solve_wit_3_pure_split_goal_1.\n"
      },
      "proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2": {
        "name": "proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2",
        "parent": "proof_of_KMutexAbandon_partial_solve_wit_3_pure",
        "statement": "Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2 : KMutexAbandon_partial_solve_wit_3_pure_split_goal_2.\n"
      },
      "proof_of_KMutexAbandon_partial_solve_wit_3_pure": {
        "name": "proof_of_KMutexAbandon_partial_solve_wit_3_pure",
        "parent": null,
        "statement": "Lemma proof_of_KMutexAbandon_partial_solve_wit_3_pure : KMutexAbandon_partial_solve_wit_3_pure.\n"
      },
      "proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1": {
        "name": "proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1",
        "parent": "proof_of_KMutexAbandon_which_implies_wit_1",
        "statement": "Lemma proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1 : KMutexAbandon_which_implies_wit_1_split_goal_1.\n"
      },
      "proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial": {
        "name": "proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial",
        "parent": "proof_of_KMutexAbandon_which_implies_wit_1",
        "statement": "Lemma proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial : KMutexAbandon_which_implies_wit_1_split_goal_spatial.\n"
      },
      "proof_of_KMutexAbandon_which_implies_wit_1": {
        "name": "proof_of_KMutexAbandon_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of_KMutexAbandon_which_implies_wit_1 : KMutexAbandon_which_implies_wit_1.\n"
      }
    },
    "top_level": [
      "proof_of_KMutexAbandon_entail_wit_1",
      "proof_of_KMutexAbandon_entail_wit_2",
      "proof_of_KMutexAbandon_entail_wit_3",
      "proof_of_KMutexAbandon_entail_wit_4",
      "proof_of_KMutexAbandon_return_wit_3",
      "proof_of_KMutexAbandon_partial_solve_wit_3_pure",
      "proof_of_KMutexAbandon_which_implies_wit_1"
    ],
    "split_goals": {
      "proof_of_KMutexAbandon_entail_wit_1": [
        "proof_of_KMutexAbandon_entail_wit_1_split_goal_1"
      ],
      "proof_of_KMutexAbandon_entail_wit_2": [
        "proof_of_KMutexAbandon_entail_wit_2_split_goal_1",
        "proof_of_KMutexAbandon_entail_wit_2_split_goal_2",
        "proof_of_KMutexAbandon_entail_wit_2_split_goal_spatial"
      ],
      "proof_of_KMutexAbandon_entail_wit_3": [],
      "proof_of_KMutexAbandon_entail_wit_4": [
        "proof_of_KMutexAbandon_entail_wit_4_split_goal_1",
        "proof_of_KMutexAbandon_entail_wit_4_split_goal_2",
        "proof_of_KMutexAbandon_entail_wit_4_split_goal_3"
      ],
      "proof_of_KMutexAbandon_return_wit_3": [],
      "proof_of_KMutexAbandon_partial_solve_wit_3_pure": [
        "proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_1",
        "proof_of_KMutexAbandon_partial_solve_wit_3_pure_split_goal_2"
      ],
      "proof_of_KMutexAbandon_which_implies_wit_1": [
        "proof_of_KMutexAbandon_which_implies_wit_1_split_goal_1",
        "proof_of_KMutexAbandon_which_implies_wit_1_split_goal_spatial"
      ]
    }
  },
  "max_witnesses_per_group": 12,
  "annotation_comparisons": []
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
      "coq-debug",
      "--run",
      "KMutexAbandon-20261206144846",
      "--round",
      "KMutexAbandon-vc-checking-r1"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
