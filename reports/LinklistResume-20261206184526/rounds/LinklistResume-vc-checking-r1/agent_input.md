# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "LinklistResume-vc-checking-r1",
  "round": "LinklistResume-vc-checking-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/semaphore/LinklistResume.c",
    "formal_directory": "VC/semaphore",
    "formal_case_lib": "VC/semaphore/LinklistResume_lib.v",
    "goal_file": "VC/semaphore/LinklistResume_goal.v",
    "proof_auto_file": "VC/semaphore/LinklistResume_proof_auto.v",
    "proof_manual_file": "VC/semaphore/LinklistResume_proof_manual.v",
    "goal_check_file": "VC/semaphore/LinklistResume_goal_check.v",
    "case_name": "LinklistResume",
    "active_case_theory": "CRTOS_Verify.VC.semaphore"
  },
  "formal_case_lib_policy": "present",
  "report": "/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-checking-r1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-checking-r1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-checking-r1/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/LinklistResume-20261206184526/rounds/LinklistResume-vc-checking-r1/LinklistResume_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of_LinklistResume_entail_wit_1_general_ic_split_goal_1": {
        "name": "proof_of_LinklistResume_entail_wit_1_general_ic_split_goal_1",
        "parent": "proof_of_LinklistResume_entail_wit_1_general_ic",
        "statement": "Lemma proof_of_LinklistResume_entail_wit_1_general_ic_split_goal_1 : LinklistResume_entail_wit_1_general_ic_split_goal_1.\n"
      },
      "proof_of_LinklistResume_entail_wit_1_general_ic": {
        "name": "proof_of_LinklistResume_entail_wit_1_general_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_entail_wit_1_general_ic : LinklistResume_entail_wit_1_general_ic.\n"
      },
      "proof_of_LinklistResume_entail_wit_2_null_ic_split_goal_1": {
        "name": "proof_of_LinklistResume_entail_wit_2_null_ic_split_goal_1",
        "parent": "proof_of_LinklistResume_entail_wit_2_null_ic",
        "statement": "Lemma proof_of_LinklistResume_entail_wit_2_null_ic_split_goal_1 : LinklistResume_entail_wit_2_null_ic_split_goal_1.\n"
      },
      "proof_of_LinklistResume_entail_wit_2_null_ic": {
        "name": "proof_of_LinklistResume_entail_wit_2_null_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_entail_wit_2_null_ic : LinklistResume_entail_wit_2_null_ic.\n"
      },
      "proof_of_LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1": {
        "name": "proof_of_LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1",
        "parent": "proof_of_LinklistResume_entail_wit_3_mutex_head_ic",
        "statement": "Lemma proof_of_LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1 : LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1.\n"
      },
      "proof_of_LinklistResume_entail_wit_3_mutex_head_ic": {
        "name": "proof_of_LinklistResume_entail_wit_3_mutex_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_entail_wit_3_mutex_head_ic : LinklistResume_entail_wit_3_mutex_head_ic.\n"
      },
      "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1": {
        "name": "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1",
        "parent": "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic",
        "statement": "Lemma proof_of_LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1 : LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1.\n"
      },
      "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic": {
        "name": "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_entail_wit_4_semaphore_head_ic : LinklistResume_entail_wit_4_semaphore_head_ic.\n"
      },
      "proof_of_LinklistResume_return_wit_1_general_ic": {
        "name": "proof_of_LinklistResume_return_wit_1_general_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_return_wit_1_general_ic : LinklistResume_return_wit_1_general_ic.\n"
      },
      "proof_of_LinklistResume_return_wit_2_mutex_head_ic": {
        "name": "proof_of_LinklistResume_return_wit_2_mutex_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_return_wit_2_mutex_head_ic : LinklistResume_return_wit_2_mutex_head_ic.\n"
      },
      "proof_of_LinklistResume_return_wit_3_semaphore_head_ic": {
        "name": "proof_of_LinklistResume_return_wit_3_semaphore_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_return_wit_3_semaphore_head_ic : LinklistResume_return_wit_3_semaphore_head_ic.\n"
      },
      "proof_of_LinklistResume_return_wit_4_null_ic_split_goal_1": {
        "name": "proof_of_LinklistResume_return_wit_4_null_ic_split_goal_1",
        "parent": "proof_of_LinklistResume_return_wit_4_null_ic",
        "statement": "Lemma proof_of_LinklistResume_return_wit_4_null_ic_split_goal_1 : LinklistResume_return_wit_4_null_ic_split_goal_1.\n"
      },
      "proof_of_LinklistResume_return_wit_4_null_ic": {
        "name": "proof_of_LinklistResume_return_wit_4_null_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_return_wit_4_null_ic : LinklistResume_return_wit_4_null_ic.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_1_split_goal_1": {
        "name": "proof_of_LinklistResume_which_implies_wit_1_split_goal_1",
        "parent": "proof_of_LinklistResume_which_implies_wit_1",
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_1_split_goal_1 : LinklistResume_which_implies_wit_1_split_goal_1.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_1": {
        "name": "proof_of_LinklistResume_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_1 : LinklistResume_which_implies_wit_1.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_2": {
        "name": "proof_of_LinklistResume_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_2 : LinklistResume_which_implies_wit_2.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_3": {
        "name": "proof_of_LinklistResume_which_implies_wit_3",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_3 : LinklistResume_which_implies_wit_3.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_4": {
        "name": "proof_of_LinklistResume_which_implies_wit_4",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_4 : LinklistResume_which_implies_wit_4.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial": {
        "name": "proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial",
        "parent": "proof_of_LinklistResume_which_implies_wit_8",
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial : LinklistResume_which_implies_wit_8_split_goal_spatial.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_8": {
        "name": "proof_of_LinklistResume_which_implies_wit_8",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_8 : LinklistResume_which_implies_wit_8.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial": {
        "name": "proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial",
        "parent": "proof_of_LinklistResume_which_implies_wit_9",
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial : LinklistResume_which_implies_wit_9_split_goal_spatial.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_9": {
        "name": "proof_of_LinklistResume_which_implies_wit_9",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_9 : LinklistResume_which_implies_wit_9.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial": {
        "name": "proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial",
        "parent": "proof_of_LinklistResume_which_implies_wit_10",
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial : LinklistResume_which_implies_wit_10_split_goal_spatial.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_10": {
        "name": "proof_of_LinklistResume_which_implies_wit_10",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_10 : LinklistResume_which_implies_wit_10.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_11": {
        "name": "proof_of_LinklistResume_which_implies_wit_11",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_11 : LinklistResume_which_implies_wit_11.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_12": {
        "name": "proof_of_LinklistResume_which_implies_wit_12",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_12 : LinklistResume_which_implies_wit_12.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_13": {
        "name": "proof_of_LinklistResume_which_implies_wit_13",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_13 : LinklistResume_which_implies_wit_13.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial": {
        "name": "proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial",
        "parent": "proof_of_LinklistResume_which_implies_wit_17",
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial : LinklistResume_which_implies_wit_17_split_goal_spatial.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_17": {
        "name": "proof_of_LinklistResume_which_implies_wit_17",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_17 : LinklistResume_which_implies_wit_17.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial": {
        "name": "proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial",
        "parent": "proof_of_LinklistResume_which_implies_wit_18",
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial : LinklistResume_which_implies_wit_18_split_goal_spatial.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_18": {
        "name": "proof_of_LinklistResume_which_implies_wit_18",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_18 : LinklistResume_which_implies_wit_18.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial": {
        "name": "proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial",
        "parent": "proof_of_LinklistResume_which_implies_wit_19",
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial : LinklistResume_which_implies_wit_19_split_goal_spatial.\n"
      },
      "proof_of_LinklistResume_which_implies_wit_19": {
        "name": "proof_of_LinklistResume_which_implies_wit_19",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_which_implies_wit_19 : LinklistResume_which_implies_wit_19.\n"
      },
      "proof_of_LinklistResume_general_ic_entail_semaphore_head_ic": {
        "name": "proof_of_LinklistResume_general_ic_entail_semaphore_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_general_ic_entail_semaphore_head_ic : LinklistResume_general_ic_entail_semaphore_head_ic.\n"
      },
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic": {
        "name": "proof_of_LinklistResume_general_ic_entail_mutex_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.\n"
      },
      "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic": {
        "name": "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic",
        "parent": null,
        "statement": "Lemma proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.\n"
      }
    },
    "top_level": [
      "proof_of_LinklistResume_entail_wit_1_general_ic",
      "proof_of_LinklistResume_entail_wit_2_null_ic",
      "proof_of_LinklistResume_entail_wit_3_mutex_head_ic",
      "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic",
      "proof_of_LinklistResume_return_wit_1_general_ic",
      "proof_of_LinklistResume_return_wit_2_mutex_head_ic",
      "proof_of_LinklistResume_return_wit_3_semaphore_head_ic",
      "proof_of_LinklistResume_return_wit_4_null_ic",
      "proof_of_LinklistResume_which_implies_wit_1",
      "proof_of_LinklistResume_which_implies_wit_2",
      "proof_of_LinklistResume_which_implies_wit_3",
      "proof_of_LinklistResume_which_implies_wit_4",
      "proof_of_LinklistResume_which_implies_wit_8",
      "proof_of_LinklistResume_which_implies_wit_9",
      "proof_of_LinklistResume_which_implies_wit_10",
      "proof_of_LinklistResume_which_implies_wit_11",
      "proof_of_LinklistResume_which_implies_wit_12",
      "proof_of_LinklistResume_which_implies_wit_13",
      "proof_of_LinklistResume_which_implies_wit_17",
      "proof_of_LinklistResume_which_implies_wit_18",
      "proof_of_LinklistResume_which_implies_wit_19",
      "proof_of_LinklistResume_general_ic_entail_semaphore_head_ic",
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic",
      "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic"
    ],
    "split_goals": {
      "proof_of_LinklistResume_entail_wit_1_general_ic": [
        "proof_of_LinklistResume_entail_wit_1_general_ic_split_goal_1"
      ],
      "proof_of_LinklistResume_entail_wit_2_null_ic": [
        "proof_of_LinklistResume_entail_wit_2_null_ic_split_goal_1"
      ],
      "proof_of_LinklistResume_entail_wit_3_mutex_head_ic": [
        "proof_of_LinklistResume_entail_wit_3_mutex_head_ic_split_goal_1"
      ],
      "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic": [
        "proof_of_LinklistResume_entail_wit_4_semaphore_head_ic_split_goal_1"
      ],
      "proof_of_LinklistResume_return_wit_1_general_ic": [],
      "proof_of_LinklistResume_return_wit_2_mutex_head_ic": [],
      "proof_of_LinklistResume_return_wit_3_semaphore_head_ic": [],
      "proof_of_LinklistResume_return_wit_4_null_ic": [
        "proof_of_LinklistResume_return_wit_4_null_ic_split_goal_1"
      ],
      "proof_of_LinklistResume_which_implies_wit_1": [
        "proof_of_LinklistResume_which_implies_wit_1_split_goal_1"
      ],
      "proof_of_LinklistResume_which_implies_wit_2": [],
      "proof_of_LinklistResume_which_implies_wit_3": [],
      "proof_of_LinklistResume_which_implies_wit_4": [],
      "proof_of_LinklistResume_which_implies_wit_8": [
        "proof_of_LinklistResume_which_implies_wit_8_split_goal_spatial"
      ],
      "proof_of_LinklistResume_which_implies_wit_9": [
        "proof_of_LinklistResume_which_implies_wit_9_split_goal_spatial"
      ],
      "proof_of_LinklistResume_which_implies_wit_10": [
        "proof_of_LinklistResume_which_implies_wit_10_split_goal_spatial"
      ],
      "proof_of_LinklistResume_which_implies_wit_11": [],
      "proof_of_LinklistResume_which_implies_wit_12": [],
      "proof_of_LinklistResume_which_implies_wit_13": [],
      "proof_of_LinklistResume_which_implies_wit_17": [
        "proof_of_LinklistResume_which_implies_wit_17_split_goal_spatial"
      ],
      "proof_of_LinklistResume_which_implies_wit_18": [
        "proof_of_LinklistResume_which_implies_wit_18_split_goal_spatial"
      ],
      "proof_of_LinklistResume_which_implies_wit_19": [
        "proof_of_LinklistResume_which_implies_wit_19_split_goal_spatial"
      ],
      "proof_of_LinklistResume_general_ic_entail_semaphore_head_ic": [],
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic": [],
      "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic": []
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
      "LinklistResume-20261206184526",
      "--round",
      "LinklistResume-vc-checking-r1"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
