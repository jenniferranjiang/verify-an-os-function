# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "LinklistResume-vc-checking-r2",
  "round": "LinklistResume-vc-checking-r2",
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
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/LinklistResume-20261206152506/rounds/LinklistResume-vc-checking-r2/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/LinklistResume-20261206152506/rounds/LinklistResume-vc-checking-r2/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/LinklistResume-20261206152506/rounds/LinklistResume-vc-checking-r2/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/LinklistResume-20261206152506/rounds/LinklistResume-vc-checking-r2/LinklistResume_proof_manual.v",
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
  "annotation_comparisons": [
    {
      "source": {
        "attempt": "LinklistResume-vc-checking-r1",
        "name": "proof_of_LinklistResume_which_implies_wit_2",
        "annotation_location": "queue-head borrowing before CONTAINER_OF, LinklistResume.c:99\u2013106"
      },
      "current": [
        "proof_of_LinklistResume_which_implies_wit_2"
      ],
      "old_gap": "The standalone case library could not express the helper for queue-head and physical DLL field borrowing because it lacked the shared model and heap imports.",
      "change": "The seed now imports the shared LinklistResume and semaphore effect definitions, the field and separation-logic libraries, and the existing notation modules. The regenerated statement, including its resource preconditions and witnesses, is byte-identical to the reviewed version.",
      "result": "resolved"
    },
    {
      "source": {
        "attempt": "LinklistResume-vc-checking-r1",
        "name": "proof_of_LinklistResume_which_implies_wit_11",
        "annotation_location": "task ID borrowing before KTaskWakeup, LinklistResume.c:119\u2013123"
      },
      "current": [
        "proof_of_LinklistResume_which_implies_wit_11"
      ],
      "old_gap": "The standalone case library could not express the helper for registered task ID bucket and field borrowing because it lacked the shared model and heap imports.",
      "change": "The seed now imports the shared LinklistResume and semaphore effect definitions, the field and separation-logic libraries, and the existing notation modules. The regenerated statement, including its resource preconditions and witnesses, is byte-identical to the reviewed version.",
      "result": "resolved"
    },
    {
      "source": {
        "attempt": "LinklistResume-vc-checking-r1",
        "name": "proof_of_LinklistResume_return_wit_1_general_ic",
        "annotation_location": "generic wakeup step to pending-head effect at the return"
      },
      "current": [
        "proof_of_LinklistResume_return_wit_1_general_ic"
      ],
      "old_gap": "The standalone case library could not express the helper for wakeup-step to generic pending-head refinement because it lacked the shared model and heap imports.",
      "change": "The seed now imports the shared LinklistResume and semaphore effect definitions, the field and separation-logic libraries, and the existing notation modules. The regenerated statement, including its resource preconditions and witnesses, is byte-identical to the reviewed version.",
      "result": "resolved"
    },
    {
      "source": {
        "attempt": "LinklistResume-vc-checking-r1",
        "name": "proof_of_LinklistResume_general_ic_entail_semaphore_head_ic",
        "annotation_location": "semaphore_head_ic specialization of general_ic, LinklistResume.c:83"
      },
      "current": [
        "proof_of_LinklistResume_general_ic_entail_semaphore_head_ic"
      ],
      "old_gap": "The standalone case library could not express the helper for generic head effect to semaphore specialization refinement because it lacked the shared model and heap imports.",
      "change": "The seed now imports the shared LinklistResume and semaphore effect definitions, the field and separation-logic libraries, and the existing notation modules. The regenerated statement, including its resource preconditions and witnesses, is byte-identical to the reviewed version.",
      "result": "resolved"
    }
  ]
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
      "LinklistResume-20261206152506",
      "--round",
      "LinklistResume-vc-checking-r2"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
