# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "SemaphoreCreate-vc-checking-r2",
  "round": "SemaphoreCreate-vc-checking-r2",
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
  "report": "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-checking-r2/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-checking-r2/agent_output.md",
  "feedback": null,
  "feedback_sources": [
    {
      "phase": "group",
      "attempt_id": "SemaphoreCreate-vc-proving-r1:allocation",
      "evidence": [
        "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r1/groups/group_03__allocation/group_worker_report.json",
        "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-proving-r1/groups/group_03__allocation/group_worker_output.md"
      ]
    }
  ],
  "previous_attempt": "SemaphoreCreate-vc-proving-r1",
  "group_plan": "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-checking-r2/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/SemaphoreCreate-20261206213044/rounds/SemaphoreCreate-vc-checking-r2/SemaphoreCreate_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of__SemaphoreCreate_entail_wit_1_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_1_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_entail_wit_1",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_1_split_goal_1 : _SemaphoreCreate_entail_wit_1_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_1_split_goal_2": {
        "name": "proof_of__SemaphoreCreate_entail_wit_1_split_goal_2",
        "parent": "proof_of__SemaphoreCreate_entail_wit_1",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_1_split_goal_2 : _SemaphoreCreate_entail_wit_1_split_goal_2.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_1",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_1 : _SemaphoreCreate_entail_wit_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_2_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_2_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_entail_wit_2",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_1 : _SemaphoreCreate_entail_wit_2_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_2_split_goal_2": {
        "name": "proof_of__SemaphoreCreate_entail_wit_2_split_goal_2",
        "parent": "proof_of__SemaphoreCreate_entail_wit_2",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_2 : _SemaphoreCreate_entail_wit_2_split_goal_2.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_2_split_goal_3": {
        "name": "proof_of__SemaphoreCreate_entail_wit_2_split_goal_3",
        "parent": "proof_of__SemaphoreCreate_entail_wit_2",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_3 : _SemaphoreCreate_entail_wit_2_split_goal_3.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial": {
        "name": "proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial",
        "parent": "proof_of__SemaphoreCreate_entail_wit_2",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial : _SemaphoreCreate_entail_wit_2_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_2": {
        "name": "proof_of__SemaphoreCreate_entail_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_2 : _SemaphoreCreate_entail_wit_2.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_3_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_3_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_entail_wit_3",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_1 : _SemaphoreCreate_entail_wit_3_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_3_split_goal_2": {
        "name": "proof_of__SemaphoreCreate_entail_wit_3_split_goal_2",
        "parent": "proof_of__SemaphoreCreate_entail_wit_3",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_2 : _SemaphoreCreate_entail_wit_3_split_goal_2.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_3_split_goal_3": {
        "name": "proof_of__SemaphoreCreate_entail_wit_3_split_goal_3",
        "parent": "proof_of__SemaphoreCreate_entail_wit_3",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_3 : _SemaphoreCreate_entail_wit_3_split_goal_3.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial": {
        "name": "proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial",
        "parent": "proof_of__SemaphoreCreate_entail_wit_3",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial : _SemaphoreCreate_entail_wit_3_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_3": {
        "name": "proof_of__SemaphoreCreate_entail_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_3 : _SemaphoreCreate_entail_wit_3.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_entail_wit_4_1",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1 : _SemaphoreCreate_entail_wit_4_1_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial": {
        "name": "proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial",
        "parent": "proof_of__SemaphoreCreate_entail_wit_4_1",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial : _SemaphoreCreate_entail_wit_4_1_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_4_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_4_1",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_4_1 : _SemaphoreCreate_entail_wit_4_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_entail_wit_4_2",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1 : _SemaphoreCreate_entail_wit_4_2_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2": {
        "name": "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2",
        "parent": "proof_of__SemaphoreCreate_entail_wit_4_2",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2 : _SemaphoreCreate_entail_wit_4_2_split_goal_2.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial": {
        "name": "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial",
        "parent": "proof_of__SemaphoreCreate_entail_wit_4_2",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial : _SemaphoreCreate_entail_wit_4_2_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_4_2": {
        "name": "proof_of__SemaphoreCreate_entail_wit_4_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_4_2 : _SemaphoreCreate_entail_wit_4_2.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_5_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_5_1",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_5_1 : _SemaphoreCreate_entail_wit_5_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_5_2": {
        "name": "proof_of__SemaphoreCreate_entail_wit_5_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_5_2 : _SemaphoreCreate_entail_wit_5_2.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial": {
        "name": "proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial",
        "parent": "proof_of__SemaphoreCreate_entail_wit_6",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial : _SemaphoreCreate_entail_wit_6_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_6": {
        "name": "proof_of__SemaphoreCreate_entail_wit_6",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_6 : _SemaphoreCreate_entail_wit_6.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_7_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_entail_wit_7_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_entail_wit_7",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_7_split_goal_1 : _SemaphoreCreate_entail_wit_7_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial": {
        "name": "proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial",
        "parent": "proof_of__SemaphoreCreate_entail_wit_7",
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial : _SemaphoreCreate_entail_wit_7_split_goal_spatial.\n"
      },
      "proof_of__SemaphoreCreate_entail_wit_7": {
        "name": "proof_of__SemaphoreCreate_entail_wit_7",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_entail_wit_7 : _SemaphoreCreate_entail_wit_7.\n"
      },
      "proof_of__SemaphoreCreate_return_wit_1": {
        "name": "proof_of__SemaphoreCreate_return_wit_1",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_return_wit_1 : _SemaphoreCreate_return_wit_1.\n"
      },
      "proof_of__SemaphoreCreate_return_wit_2": {
        "name": "proof_of__SemaphoreCreate_return_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_return_wit_2 : _SemaphoreCreate_return_wit_2.\n"
      },
      "proof_of__SemaphoreCreate_return_wit_3": {
        "name": "proof_of__SemaphoreCreate_return_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_return_wit_3 : _SemaphoreCreate_return_wit_3.\n"
      },
      "proof_of__SemaphoreCreate_return_wit_4": {
        "name": "proof_of__SemaphoreCreate_return_wit_4",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_return_wit_4 : _SemaphoreCreate_return_wit_4.\n"
      },
      "proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_partial_solve_wit_6_pure",
        "statement": "Lemma proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1 : _SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_partial_solve_wit_6_pure": {
        "name": "proof_of__SemaphoreCreate_partial_solve_wit_6_pure",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_partial_solve_wit_6_pure : _SemaphoreCreate_partial_solve_wit_6_pure.\n"
      },
      "proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1": {
        "name": "proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1",
        "parent": "proof_of__SemaphoreCreate_partial_solve_wit_8_pure",
        "statement": "Lemma proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1 : _SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1.\n"
      },
      "proof_of__SemaphoreCreate_partial_solve_wit_8_pure": {
        "name": "proof_of__SemaphoreCreate_partial_solve_wit_8_pure",
        "parent": null,
        "statement": "Lemma proof_of__SemaphoreCreate_partial_solve_wit_8_pure : _SemaphoreCreate_partial_solve_wit_8_pure.\n"
      }
    },
    "top_level": [
      "proof_of__SemaphoreCreate_entail_wit_1",
      "proof_of__SemaphoreCreate_entail_wit_2",
      "proof_of__SemaphoreCreate_entail_wit_3",
      "proof_of__SemaphoreCreate_entail_wit_4_1",
      "proof_of__SemaphoreCreate_entail_wit_4_2",
      "proof_of__SemaphoreCreate_entail_wit_5_1",
      "proof_of__SemaphoreCreate_entail_wit_5_2",
      "proof_of__SemaphoreCreate_entail_wit_6",
      "proof_of__SemaphoreCreate_entail_wit_7",
      "proof_of__SemaphoreCreate_return_wit_1",
      "proof_of__SemaphoreCreate_return_wit_2",
      "proof_of__SemaphoreCreate_return_wit_3",
      "proof_of__SemaphoreCreate_return_wit_4",
      "proof_of__SemaphoreCreate_partial_solve_wit_6_pure",
      "proof_of__SemaphoreCreate_partial_solve_wit_8_pure"
    ],
    "split_goals": {
      "proof_of__SemaphoreCreate_entail_wit_1": [
        "proof_of__SemaphoreCreate_entail_wit_1_split_goal_1",
        "proof_of__SemaphoreCreate_entail_wit_1_split_goal_2"
      ],
      "proof_of__SemaphoreCreate_entail_wit_2": [
        "proof_of__SemaphoreCreate_entail_wit_2_split_goal_1",
        "proof_of__SemaphoreCreate_entail_wit_2_split_goal_2",
        "proof_of__SemaphoreCreate_entail_wit_2_split_goal_3",
        "proof_of__SemaphoreCreate_entail_wit_2_split_goal_spatial"
      ],
      "proof_of__SemaphoreCreate_entail_wit_3": [
        "proof_of__SemaphoreCreate_entail_wit_3_split_goal_1",
        "proof_of__SemaphoreCreate_entail_wit_3_split_goal_2",
        "proof_of__SemaphoreCreate_entail_wit_3_split_goal_3",
        "proof_of__SemaphoreCreate_entail_wit_3_split_goal_spatial"
      ],
      "proof_of__SemaphoreCreate_entail_wit_4_1": [
        "proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_1",
        "proof_of__SemaphoreCreate_entail_wit_4_1_split_goal_spatial"
      ],
      "proof_of__SemaphoreCreate_entail_wit_4_2": [
        "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_1",
        "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_2",
        "proof_of__SemaphoreCreate_entail_wit_4_2_split_goal_spatial"
      ],
      "proof_of__SemaphoreCreate_entail_wit_5_1": [],
      "proof_of__SemaphoreCreate_entail_wit_5_2": [],
      "proof_of__SemaphoreCreate_entail_wit_6": [
        "proof_of__SemaphoreCreate_entail_wit_6_split_goal_spatial"
      ],
      "proof_of__SemaphoreCreate_entail_wit_7": [
        "proof_of__SemaphoreCreate_entail_wit_7_split_goal_1",
        "proof_of__SemaphoreCreate_entail_wit_7_split_goal_spatial"
      ],
      "proof_of__SemaphoreCreate_return_wit_1": [],
      "proof_of__SemaphoreCreate_return_wit_2": [],
      "proof_of__SemaphoreCreate_return_wit_3": [],
      "proof_of__SemaphoreCreate_return_wit_4": [],
      "proof_of__SemaphoreCreate_partial_solve_wit_6_pure": [
        "proof_of__SemaphoreCreate_partial_solve_wit_6_pure_split_goal_1"
      ],
      "proof_of__SemaphoreCreate_partial_solve_wit_8_pure": [
        "proof_of__SemaphoreCreate_partial_solve_wit_8_pure_split_goal_1"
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
      "SemaphoreCreate-20261206213044",
      "--round",
      "SemaphoreCreate-vc-checking-r2"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
