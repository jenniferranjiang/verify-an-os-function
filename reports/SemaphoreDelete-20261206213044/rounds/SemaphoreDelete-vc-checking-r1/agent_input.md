# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "SemaphoreDelete-vc-checking-r1",
  "round": "SemaphoreDelete-vc-checking-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/semaphore/_SemaphoreDeleteOC.c",
    "formal_directory": "VC/semaphore",
    "formal_case_lib": "VC/semaphore/SemaphoreDelete_lib.v",
    "goal_file": "VC/semaphore/SemaphoreDelete_goal.v",
    "proof_auto_file": "VC/semaphore/SemaphoreDelete_proof_auto.v",
    "proof_manual_file": "VC/semaphore/SemaphoreDelete_proof_manual.v",
    "goal_check_file": "VC/semaphore/SemaphoreDelete_goal_check.v",
    "case_name": "SemaphoreDelete",
    "active_case_theory": "CRTOS_Verify.VC.semaphore"
  },
  "formal_case_lib_policy": "present",
  "report": "/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-checking-r1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-checking-r1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-checking-r1/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/SemaphoreDelete-20261206213044/rounds/SemaphoreDelete-vc-checking-r1/SemaphoreDelete_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of__SemaphoreDelete_entail_wit_2_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_entail_wit_2_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_entail_wit_2",
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_2_split_goal_1 : _SemaphoreDelete_entail_wit_2_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_2": {
        "name": "proof_of__SemaphoreDelete_entail_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_2 : _SemaphoreDelete_entail_wit_2.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_3_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_entail_wit_3_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_entail_wit_3",
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_1 : _SemaphoreDelete_entail_wit_3_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_3_split_goal_2": {
        "name": "proof_of__SemaphoreDelete_entail_wit_3_split_goal_2",
        "parent": "proof_of__SemaphoreDelete_entail_wit_3",
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_2 : _SemaphoreDelete_entail_wit_3_split_goal_2.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_entail_wit_3",
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial : _SemaphoreDelete_entail_wit_3_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_3": {
        "name": "proof_of__SemaphoreDelete_entail_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_3 : _SemaphoreDelete_entail_wit_3.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_4_1": {
        "name": "proof_of__SemaphoreDelete_entail_wit_4_1",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_4_1 : _SemaphoreDelete_entail_wit_4_1.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_4_2": {
        "name": "proof_of__SemaphoreDelete_entail_wit_4_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_4_2 : _SemaphoreDelete_entail_wit_4_2.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_5_1": {
        "name": "proof_of__SemaphoreDelete_entail_wit_5_1",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_5_1 : _SemaphoreDelete_entail_wit_5_1.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_5_2": {
        "name": "proof_of__SemaphoreDelete_entail_wit_5_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_5_2 : _SemaphoreDelete_entail_wit_5_2.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_5_3": {
        "name": "proof_of__SemaphoreDelete_entail_wit_5_3",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_5_3 : _SemaphoreDelete_entail_wit_5_3.\n"
      },
      "proof_of__SemaphoreDelete_entail_wit_5_4": {
        "name": "proof_of__SemaphoreDelete_entail_wit_5_4",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_entail_wit_5_4 : _SemaphoreDelete_entail_wit_5_4.\n"
      },
      "proof_of__SemaphoreDelete_return_wit_2": {
        "name": "proof_of__SemaphoreDelete_return_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_return_wit_2 : _SemaphoreDelete_return_wit_2.\n"
      },
      "proof_of__SemaphoreDelete_return_wit_3": {
        "name": "proof_of__SemaphoreDelete_return_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_return_wit_3 : _SemaphoreDelete_return_wit_3.\n"
      },
      "proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_partial_solve_wit_11_pure",
        "statement": "Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_partial_solve_wit_11_pure": {
        "name": "proof_of__SemaphoreDelete_partial_solve_wit_11_pure",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_partial_solve_wit_11_pure : _SemaphoreDelete_partial_solve_wit_11_pure.\n"
      },
      "proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_partial_solve_wit_18_pure",
        "statement": "Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_partial_solve_wit_18_pure": {
        "name": "proof_of__SemaphoreDelete_partial_solve_wit_18_pure",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_partial_solve_wit_18_pure : _SemaphoreDelete_partial_solve_wit_18_pure.\n"
      },
      "proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_partial_solve_wit_19_pure",
        "statement": "Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1 : _SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_partial_solve_wit_19_pure": {
        "name": "proof_of__SemaphoreDelete_partial_solve_wit_19_pure",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_partial_solve_wit_19_pure : _SemaphoreDelete_partial_solve_wit_19_pure.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_1_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_1_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_1",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_1_split_goal_1 : _SemaphoreDelete_which_implies_wit_1_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_1": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_1 : _SemaphoreDelete_which_implies_wit_1.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_2",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1 : _SemaphoreDelete_which_implies_wit_2_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_2",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial : _SemaphoreDelete_which_implies_wit_2_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_2": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_2 : _SemaphoreDelete_which_implies_wit_2.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_3": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_3 : _SemaphoreDelete_which_implies_wit_3.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_4",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial : _SemaphoreDelete_which_implies_wit_4_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_4": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_4",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_4 : _SemaphoreDelete_which_implies_wit_4.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_5",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1 : _SemaphoreDelete_which_implies_wit_5_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_5",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial : _SemaphoreDelete_which_implies_wit_5_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_5": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_5",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_5 : _SemaphoreDelete_which_implies_wit_5.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_6",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial : _SemaphoreDelete_which_implies_wit_6_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_6": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_6",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_6 : _SemaphoreDelete_which_implies_wit_6.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_7",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial : _SemaphoreDelete_which_implies_wit_7_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_7": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_7",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_7 : _SemaphoreDelete_which_implies_wit_7.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_8": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_8",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_8 : _SemaphoreDelete_which_implies_wit_8.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_9",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1 : _SemaphoreDelete_which_implies_wit_9_split_goal_1.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_9",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial : _SemaphoreDelete_which_implies_wit_9_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_9": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_9",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_9 : _SemaphoreDelete_which_implies_wit_9.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial",
        "parent": "proof_of__SemaphoreDelete_which_implies_wit_10",
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial : _SemaphoreDelete_which_implies_wit_10_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreDelete_which_implies_wit_10": {
        "name": "proof_of__SemaphoreDelete_which_implies_wit_10",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreDelete_which_implies_wit_10 : _SemaphoreDelete_which_implies_wit_10.\n"
      }
    },
    "top_level": [
      "proof_of__SemaphoreDelete_entail_wit_2",
      "proof_of__SemaphoreDelete_entail_wit_3",
      "proof_of__SemaphoreDelete_entail_wit_4_1",
      "proof_of__SemaphoreDelete_entail_wit_4_2",
      "proof_of__SemaphoreDelete_entail_wit_5_1",
      "proof_of__SemaphoreDelete_entail_wit_5_2",
      "proof_of__SemaphoreDelete_entail_wit_5_3",
      "proof_of__SemaphoreDelete_entail_wit_5_4",
      "proof_of__SemaphoreDelete_return_wit_2",
      "proof_of__SemaphoreDelete_return_wit_3",
      "proof_of__SemaphoreDelete_partial_solve_wit_11_pure",
      "proof_of__SemaphoreDelete_partial_solve_wit_18_pure",
      "proof_of__SemaphoreDelete_partial_solve_wit_19_pure",
      "proof_of__SemaphoreDelete_which_implies_wit_1",
      "proof_of__SemaphoreDelete_which_implies_wit_2",
      "proof_of__SemaphoreDelete_which_implies_wit_3",
      "proof_of__SemaphoreDelete_which_implies_wit_4",
      "proof_of__SemaphoreDelete_which_implies_wit_5",
      "proof_of__SemaphoreDelete_which_implies_wit_6",
      "proof_of__SemaphoreDelete_which_implies_wit_7",
      "proof_of__SemaphoreDelete_which_implies_wit_8",
      "proof_of__SemaphoreDelete_which_implies_wit_9",
      "proof_of__SemaphoreDelete_which_implies_wit_10"
    ],
    "split_goals": {
      "proof_of__SemaphoreDelete_entail_wit_2": [
        "proof_of__SemaphoreDelete_entail_wit_2_split_goal_1"
      ],
      "proof_of__SemaphoreDelete_entail_wit_3": [
        "proof_of__SemaphoreDelete_entail_wit_3_split_goal_1",
        "proof_of__SemaphoreDelete_entail_wit_3_split_goal_2",
        "proof_of__SemaphoreDelete_entail_wit_3_split_goal_spatial"
      ],
      "proof_of__SemaphoreDelete_entail_wit_4_1": [],
      "proof_of__SemaphoreDelete_entail_wit_4_2": [],
      "proof_of__SemaphoreDelete_entail_wit_5_1": [],
      "proof_of__SemaphoreDelete_entail_wit_5_2": [],
      "proof_of__SemaphoreDelete_entail_wit_5_3": [],
      "proof_of__SemaphoreDelete_entail_wit_5_4": [],
      "proof_of__SemaphoreDelete_return_wit_2": [],
      "proof_of__SemaphoreDelete_return_wit_3": [],
      "proof_of__SemaphoreDelete_partial_solve_wit_11_pure": [
        "proof_of__SemaphoreDelete_partial_solve_wit_11_pure_split_goal_1"
      ],
      "proof_of__SemaphoreDelete_partial_solve_wit_18_pure": [
        "proof_of__SemaphoreDelete_partial_solve_wit_18_pure_split_goal_1"
      ],
      "proof_of__SemaphoreDelete_partial_solve_wit_19_pure": [
        "proof_of__SemaphoreDelete_partial_solve_wit_19_pure_split_goal_1"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_1": [
        "proof_of__SemaphoreDelete_which_implies_wit_1_split_goal_1"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_2": [
        "proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_1",
        "proof_of__SemaphoreDelete_which_implies_wit_2_split_goal_spatial"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_3": [],
      "proof_of__SemaphoreDelete_which_implies_wit_4": [
        "proof_of__SemaphoreDelete_which_implies_wit_4_split_goal_spatial"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_5": [
        "proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_1",
        "proof_of__SemaphoreDelete_which_implies_wit_5_split_goal_spatial"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_6": [
        "proof_of__SemaphoreDelete_which_implies_wit_6_split_goal_spatial"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_7": [
        "proof_of__SemaphoreDelete_which_implies_wit_7_split_goal_spatial"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_8": [],
      "proof_of__SemaphoreDelete_which_implies_wit_9": [
        "proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_1",
        "proof_of__SemaphoreDelete_which_implies_wit_9_split_goal_spatial"
      ],
      "proof_of__SemaphoreDelete_which_implies_wit_10": [
        "proof_of__SemaphoreDelete_which_implies_wit_10_split_goal_spatial"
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
      "/usr/bin/python3.12",
      "/home/xinra/QualifiedCProgramming/.agents/scripts/verification-orchestrator/controller.py",
      "--main-root",
      "/home/xinra/crtos-verify",
      "coq-debug",
      "--run",
      "SemaphoreDelete-20261206213044",
      "--round",
      "SemaphoreDelete-vc-checking-r1"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
