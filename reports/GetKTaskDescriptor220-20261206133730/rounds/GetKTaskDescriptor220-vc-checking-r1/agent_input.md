# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "GetKTaskDescriptor220-vc-checking-r1",
  "round": "GetKTaskDescriptor220-vc-checking-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/task/GetKTaskDescriptor.c",
    "formal_directory": "VC/task",
    "formal_case_lib": "VC/task/GetKTaskDescriptor220_lib.v",
    "goal_file": "VC/task/GetKTaskDescriptor220_goal.v",
    "proof_auto_file": "VC/task/GetKTaskDescriptor220_proof_auto.v",
    "proof_manual_file": "VC/task/GetKTaskDescriptor220_proof_manual.v",
    "goal_check_file": "VC/task/GetKTaskDescriptor220_goal_check.v",
    "case_name": "GetKTaskDescriptor220",
    "active_case_theory": "CRTOS_Verify.VC.task"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-checking-r1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-checking-r1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-checking-r1/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/GetKTaskDescriptor220-20261206133730/rounds/GetKTaskDescriptor220-vc-checking-r1/GetKTaskDescriptor220_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of_GetKTaskDescriptor_return_wit_1": {
        "name": "proof_of_GetKTaskDescriptor_return_wit_1",
        "parent": null,
        "statement": "Lemma proof_of_GetKTaskDescriptor_return_wit_1 : GetKTaskDescriptor_return_wit_1.\n"
      },
      "proof_of_GetKTaskDescriptor_return_wit_2": {
        "name": "proof_of_GetKTaskDescriptor_return_wit_2",
        "parent": null,
        "statement": "Lemma proof_of_GetKTaskDescriptor_return_wit_2 : GetKTaskDescriptor_return_wit_2.\n"
      },
      "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1": {
        "name": "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1",
        "parent": "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure",
        "statement": "Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1 : GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1.\n"
      },
      "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure": {
        "name": "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure",
        "parent": null,
        "statement": "Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure : GetKTaskDescriptor_partial_solve_wit_5_pure.\n"
      },
      "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1": {
        "name": "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1",
        "parent": "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure",
        "statement": "Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1 : GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1.\n"
      },
      "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure": {
        "name": "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure",
        "parent": null,
        "statement": "Lemma proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure : GetKTaskDescriptor_partial_solve_wit_6_pure.\n"
      },
      "proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial": {
        "name": "proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial",
        "parent": "proof_of_GetKTaskDescriptor_which_implies_wit_1",
        "statement": "Lemma proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial : GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial.\n"
      },
      "proof_of_GetKTaskDescriptor_which_implies_wit_1": {
        "name": "proof_of_GetKTaskDescriptor_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of_GetKTaskDescriptor_which_implies_wit_1 : GetKTaskDescriptor_which_implies_wit_1.\n"
      },
      "proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial": {
        "name": "proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial",
        "parent": "proof_of_GetKTaskDescriptor_which_implies_wit_2",
        "statement": "Lemma proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial : GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial.\n"
      },
      "proof_of_GetKTaskDescriptor_which_implies_wit_2": {
        "name": "proof_of_GetKTaskDescriptor_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of_GetKTaskDescriptor_which_implies_wit_2 : GetKTaskDescriptor_which_implies_wit_2.\n"
      }
    },
    "top_level": [
      "proof_of_GetKTaskDescriptor_return_wit_1",
      "proof_of_GetKTaskDescriptor_return_wit_2",
      "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure",
      "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure",
      "proof_of_GetKTaskDescriptor_which_implies_wit_1",
      "proof_of_GetKTaskDescriptor_which_implies_wit_2"
    ],
    "split_goals": {
      "proof_of_GetKTaskDescriptor_return_wit_1": [],
      "proof_of_GetKTaskDescriptor_return_wit_2": [],
      "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure": [
        "proof_of_GetKTaskDescriptor_partial_solve_wit_5_pure_split_goal_1"
      ],
      "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure": [
        "proof_of_GetKTaskDescriptor_partial_solve_wit_6_pure_split_goal_1"
      ],
      "proof_of_GetKTaskDescriptor_which_implies_wit_1": [
        "proof_of_GetKTaskDescriptor_which_implies_wit_1_split_goal_spatial"
      ],
      "proof_of_GetKTaskDescriptor_which_implies_wit_2": [
        "proof_of_GetKTaskDescriptor_which_implies_wit_2_split_goal_spatial"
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
      "GetKTaskDescriptor220-20261206133730",
      "--round",
      "GetKTaskDescriptor220-vc-checking-r1"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
