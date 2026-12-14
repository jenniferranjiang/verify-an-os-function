# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "MutexCreate220-vc-checking-r1",
  "round": "MutexCreate220-vc-checking-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/_MutexCreate.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/MutexCreate220_lib.v",
    "goal_file": "VC/mutex/MutexCreate220_goal.v",
    "proof_auto_file": "VC/mutex/MutexCreate220_proof_auto.v",
    "proof_manual_file": "VC/mutex/MutexCreate220_proof_manual.v",
    "goal_check_file": "VC/mutex/MutexCreate220_goal_check.v",
    "case_name": "MutexCreate220",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-checking-r1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-checking-r1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-checking-r1/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/MutexCreate220-20261206133521/rounds/MutexCreate220-vc-checking-r1/MutexCreate220_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of__MutexCreate_entail_wit_1_1_split_goal_1": {
        "name": "proof_of__MutexCreate_entail_wit_1_1_split_goal_1",
        "parent": "proof_of__MutexCreate_entail_wit_1_1",
        "statement": "Lemma proof_of__MutexCreate_entail_wit_1_1_split_goal_1 : _MutexCreate_entail_wit_1_1_split_goal_1.\n"
      },
      "proof_of__MutexCreate_entail_wit_1_1": {
        "name": "proof_of__MutexCreate_entail_wit_1_1",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_entail_wit_1_1 : _MutexCreate_entail_wit_1_1.\n"
      },
      "proof_of__MutexCreate_entail_wit_1_2_split_goal_1": {
        "name": "proof_of__MutexCreate_entail_wit_1_2_split_goal_1",
        "parent": "proof_of__MutexCreate_entail_wit_1_2",
        "statement": "Lemma proof_of__MutexCreate_entail_wit_1_2_split_goal_1 : _MutexCreate_entail_wit_1_2_split_goal_1.\n"
      },
      "proof_of__MutexCreate_entail_wit_1_2": {
        "name": "proof_of__MutexCreate_entail_wit_1_2",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_entail_wit_1_2 : _MutexCreate_entail_wit_1_2.\n"
      },
      "proof_of__MutexCreate_return_wit_2": {
        "name": "proof_of__MutexCreate_return_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_return_wit_2 : _MutexCreate_return_wit_2.\n"
      },
      "proof_of__MutexCreate_return_wit_3": {
        "name": "proof_of__MutexCreate_return_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_return_wit_3 : _MutexCreate_return_wit_3.\n"
      },
      "proof_of__MutexCreate_return_wit_4": {
        "name": "proof_of__MutexCreate_return_wit_4",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_return_wit_4 : _MutexCreate_return_wit_4.\n"
      },
      "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1": {
        "name": "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1",
        "parent": "proof_of__MutexCreate_partial_solve_wit_3_pure",
        "statement": "Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1 : _MutexCreate_partial_solve_wit_3_pure_split_goal_1.\n"
      },
      "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2": {
        "name": "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2",
        "parent": "proof_of__MutexCreate_partial_solve_wit_3_pure",
        "statement": "Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2 : _MutexCreate_partial_solve_wit_3_pure_split_goal_2.\n"
      },
      "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3": {
        "name": "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3",
        "parent": "proof_of__MutexCreate_partial_solve_wit_3_pure",
        "statement": "Lemma proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3 : _MutexCreate_partial_solve_wit_3_pure_split_goal_3.\n"
      },
      "proof_of__MutexCreate_partial_solve_wit_3_pure": {
        "name": "proof_of__MutexCreate_partial_solve_wit_3_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_partial_solve_wit_3_pure : _MutexCreate_partial_solve_wit_3_pure.\n"
      },
      "proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1": {
        "name": "proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1",
        "parent": "proof_of__MutexCreate_partial_solve_wit_13_pure",
        "statement": "Lemma proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1 : _MutexCreate_partial_solve_wit_13_pure_split_goal_1.\n"
      },
      "proof_of__MutexCreate_partial_solve_wit_13_pure": {
        "name": "proof_of__MutexCreate_partial_solve_wit_13_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_partial_solve_wit_13_pure : _MutexCreate_partial_solve_wit_13_pure.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_1_split_goal_1": {
        "name": "proof_of__MutexCreate_which_implies_wit_1_split_goal_1",
        "parent": "proof_of__MutexCreate_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_1 : _MutexCreate_which_implies_wit_1_split_goal_1.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_1_split_goal_2": {
        "name": "proof_of__MutexCreate_which_implies_wit_1_split_goal_2",
        "parent": "proof_of__MutexCreate_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_2 : _MutexCreate_which_implies_wit_1_split_goal_2.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial": {
        "name": "proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial",
        "parent": "proof_of__MutexCreate_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial : _MutexCreate_which_implies_wit_1_split_goal_spatial.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_1": {
        "name": "proof_of__MutexCreate_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_1 : _MutexCreate_which_implies_wit_1.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_2_split_goal_1": {
        "name": "proof_of__MutexCreate_which_implies_wit_2_split_goal_1",
        "parent": "proof_of__MutexCreate_which_implies_wit_2",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_1 : _MutexCreate_which_implies_wit_2_split_goal_1.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_2_split_goal_2": {
        "name": "proof_of__MutexCreate_which_implies_wit_2_split_goal_2",
        "parent": "proof_of__MutexCreate_which_implies_wit_2",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_2 : _MutexCreate_which_implies_wit_2_split_goal_2.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_2_split_goal_3": {
        "name": "proof_of__MutexCreate_which_implies_wit_2_split_goal_3",
        "parent": "proof_of__MutexCreate_which_implies_wit_2",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_3 : _MutexCreate_which_implies_wit_2_split_goal_3.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_2_split_goal_4": {
        "name": "proof_of__MutexCreate_which_implies_wit_2_split_goal_4",
        "parent": "proof_of__MutexCreate_which_implies_wit_2",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_4 : _MutexCreate_which_implies_wit_2_split_goal_4.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial": {
        "name": "proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial",
        "parent": "proof_of__MutexCreate_which_implies_wit_2",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial : _MutexCreate_which_implies_wit_2_split_goal_spatial.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_2": {
        "name": "proof_of__MutexCreate_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_2 : _MutexCreate_which_implies_wit_2.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_3_split_goal_1": {
        "name": "proof_of__MutexCreate_which_implies_wit_3_split_goal_1",
        "parent": "proof_of__MutexCreate_which_implies_wit_3",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_1 : _MutexCreate_which_implies_wit_3_split_goal_1.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_3_split_goal_2": {
        "name": "proof_of__MutexCreate_which_implies_wit_3_split_goal_2",
        "parent": "proof_of__MutexCreate_which_implies_wit_3",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_2 : _MutexCreate_which_implies_wit_3_split_goal_2.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial": {
        "name": "proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial",
        "parent": "proof_of__MutexCreate_which_implies_wit_3",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial : _MutexCreate_which_implies_wit_3_split_goal_spatial.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_3": {
        "name": "proof_of__MutexCreate_which_implies_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_3 : _MutexCreate_which_implies_wit_3.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_4": {
        "name": "proof_of__MutexCreate_which_implies_wit_4",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_4 : _MutexCreate_which_implies_wit_4.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial": {
        "name": "proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial",
        "parent": "proof_of__MutexCreate_which_implies_wit_5",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial : _MutexCreate_which_implies_wit_5_split_goal_spatial.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_5": {
        "name": "proof_of__MutexCreate_which_implies_wit_5",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_5 : _MutexCreate_which_implies_wit_5.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_6_split_goal_1": {
        "name": "proof_of__MutexCreate_which_implies_wit_6_split_goal_1",
        "parent": "proof_of__MutexCreate_which_implies_wit_6",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_1 : _MutexCreate_which_implies_wit_6_split_goal_1.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_6_split_goal_2": {
        "name": "proof_of__MutexCreate_which_implies_wit_6_split_goal_2",
        "parent": "proof_of__MutexCreate_which_implies_wit_6",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_2 : _MutexCreate_which_implies_wit_6_split_goal_2.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_6_split_goal_3": {
        "name": "proof_of__MutexCreate_which_implies_wit_6_split_goal_3",
        "parent": "proof_of__MutexCreate_which_implies_wit_6",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_3 : _MutexCreate_which_implies_wit_6_split_goal_3.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_6_split_goal_4": {
        "name": "proof_of__MutexCreate_which_implies_wit_6_split_goal_4",
        "parent": "proof_of__MutexCreate_which_implies_wit_6",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_4 : _MutexCreate_which_implies_wit_6_split_goal_4.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial": {
        "name": "proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial",
        "parent": "proof_of__MutexCreate_which_implies_wit_6",
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial : _MutexCreate_which_implies_wit_6_split_goal_spatial.\n"
      },
      "proof_of__MutexCreate_which_implies_wit_6": {
        "name": "proof_of__MutexCreate_which_implies_wit_6",
        "parent": null,
        "statement": "Lemma proof_of__MutexCreate_which_implies_wit_6 : _MutexCreate_which_implies_wit_6.\n"
      }
    },
    "top_level": [
      "proof_of__MutexCreate_entail_wit_1_1",
      "proof_of__MutexCreate_entail_wit_1_2",
      "proof_of__MutexCreate_return_wit_2",
      "proof_of__MutexCreate_return_wit_3",
      "proof_of__MutexCreate_return_wit_4",
      "proof_of__MutexCreate_partial_solve_wit_3_pure",
      "proof_of__MutexCreate_partial_solve_wit_13_pure",
      "proof_of__MutexCreate_which_implies_wit_1",
      "proof_of__MutexCreate_which_implies_wit_2",
      "proof_of__MutexCreate_which_implies_wit_3",
      "proof_of__MutexCreate_which_implies_wit_4",
      "proof_of__MutexCreate_which_implies_wit_5",
      "proof_of__MutexCreate_which_implies_wit_6"
    ],
    "split_goals": {
      "proof_of__MutexCreate_entail_wit_1_1": [
        "proof_of__MutexCreate_entail_wit_1_1_split_goal_1"
      ],
      "proof_of__MutexCreate_entail_wit_1_2": [
        "proof_of__MutexCreate_entail_wit_1_2_split_goal_1"
      ],
      "proof_of__MutexCreate_return_wit_2": [],
      "proof_of__MutexCreate_return_wit_3": [],
      "proof_of__MutexCreate_return_wit_4": [],
      "proof_of__MutexCreate_partial_solve_wit_3_pure": [
        "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_1",
        "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_2",
        "proof_of__MutexCreate_partial_solve_wit_3_pure_split_goal_3"
      ],
      "proof_of__MutexCreate_partial_solve_wit_13_pure": [
        "proof_of__MutexCreate_partial_solve_wit_13_pure_split_goal_1"
      ],
      "proof_of__MutexCreate_which_implies_wit_1": [
        "proof_of__MutexCreate_which_implies_wit_1_split_goal_1",
        "proof_of__MutexCreate_which_implies_wit_1_split_goal_2",
        "proof_of__MutexCreate_which_implies_wit_1_split_goal_spatial"
      ],
      "proof_of__MutexCreate_which_implies_wit_2": [
        "proof_of__MutexCreate_which_implies_wit_2_split_goal_1",
        "proof_of__MutexCreate_which_implies_wit_2_split_goal_2",
        "proof_of__MutexCreate_which_implies_wit_2_split_goal_3",
        "proof_of__MutexCreate_which_implies_wit_2_split_goal_4",
        "proof_of__MutexCreate_which_implies_wit_2_split_goal_spatial"
      ],
      "proof_of__MutexCreate_which_implies_wit_3": [
        "proof_of__MutexCreate_which_implies_wit_3_split_goal_1",
        "proof_of__MutexCreate_which_implies_wit_3_split_goal_2",
        "proof_of__MutexCreate_which_implies_wit_3_split_goal_spatial"
      ],
      "proof_of__MutexCreate_which_implies_wit_4": [],
      "proof_of__MutexCreate_which_implies_wit_5": [
        "proof_of__MutexCreate_which_implies_wit_5_split_goal_spatial"
      ],
      "proof_of__MutexCreate_which_implies_wit_6": [
        "proof_of__MutexCreate_which_implies_wit_6_split_goal_1",
        "proof_of__MutexCreate_which_implies_wit_6_split_goal_2",
        "proof_of__MutexCreate_which_implies_wit_6_split_goal_3",
        "proof_of__MutexCreate_which_implies_wit_6_split_goal_4",
        "proof_of__MutexCreate_which_implies_wit_6_split_goal_spatial"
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
      "MutexCreate220-20261206133521",
      "--round",
      "MutexCreate220-vc-checking-r1"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
