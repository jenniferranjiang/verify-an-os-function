# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "LinklistResumeAll-vc-checking-r2",
  "round": "LinklistResumeAll-vc-checking-r2",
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
  "report": "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-checking-r2/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-checking-r2/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-checking-r2/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/LinklistResumeAll-20261206154952/rounds/LinklistResumeAll-vc-checking-r2/LinklistResumeAll_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1": {
        "name": "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1",
        "parent": "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc",
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc": {
        "name": "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc : LinklistResumeAll_entail_wit_1_published_waiters_oc.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1": {
        "name": "proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1",
        "parent": "proof_of_LinklistResumeAll_entail_wit_2_null_oc",
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1 : LinklistResumeAll_entail_wit_2_null_oc_split_goal_1.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_2_null_oc": {
        "name": "proof_of_LinklistResumeAll_entail_wit_2_null_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_2_null_oc : LinklistResumeAll_entail_wit_2_null_oc.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1": {
        "name": "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1",
        "parent": "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc",
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1 : LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc": {
        "name": "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc : LinklistResumeAll_entail_wit_3_mutex_waiters_oc.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc": {
        "name": "proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc : LinklistResumeAll_entail_wit_4_published_waiters_oc.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc": {
        "name": "proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc : LinklistResumeAll_entail_wit_5_mutex_waiters_oc.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_6_live": {
        "name": "proof_of_LinklistResumeAll_entail_wit_6_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_6_live : LinklistResumeAll_entail_wit_6_live.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_7_live": {
        "name": "proof_of_LinklistResumeAll_entail_wit_7_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_7_live : LinklistResumeAll_entail_wit_7_live.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_8_live": {
        "name": "proof_of_LinklistResumeAll_entail_wit_8_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_8_live : LinklistResumeAll_entail_wit_8_live.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_9_live": {
        "name": "proof_of_LinklistResumeAll_entail_wit_9_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_9_live : LinklistResumeAll_entail_wit_9_live.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_10_live": {
        "name": "proof_of_LinklistResumeAll_entail_wit_10_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_10_live : LinklistResumeAll_entail_wit_10_live.\n"
      },
      "proof_of_LinklistResumeAll_entail_wit_11_live": {
        "name": "proof_of_LinklistResumeAll_entail_wit_11_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_entail_wit_11_live : LinklistResumeAll_entail_wit_11_live.\n"
      },
      "proof_of_LinklistResumeAll_return_wit_1_live": {
        "name": "proof_of_LinklistResumeAll_return_wit_1_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_return_wit_1_live : LinklistResumeAll_return_wit_1_live.\n"
      },
      "proof_of_LinklistResumeAll_return_wit_2_live": {
        "name": "proof_of_LinklistResumeAll_return_wit_2_live",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_return_wit_2_live : LinklistResumeAll_return_wit_2_live.\n"
      },
      "proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1": {
        "name": "proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1",
        "parent": "proof_of_LinklistResumeAll_return_wit_3_null_oc",
        "statement": "Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1 : LinklistResumeAll_return_wit_3_null_oc_split_goal_1.\n"
      },
      "proof_of_LinklistResumeAll_return_wit_3_null_oc": {
        "name": "proof_of_LinklistResumeAll_return_wit_3_null_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_return_wit_3_null_oc : LinklistResumeAll_return_wit_3_null_oc.\n"
      },
      "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1": {
        "name": "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1",
        "parent": "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure",
        "statement": "Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1.\n"
      },
      "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure": {
        "name": "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure : LinklistResumeAll_partial_solve_wit_15_live_pure.\n"
      },
      "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1": {
        "name": "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1",
        "parent": "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure",
        "statement": "Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1 : LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1.\n"
      },
      "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure": {
        "name": "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure : LinklistResumeAll_partial_solve_wit_16_live_pure.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_1": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_1 : LinklistResumeAll_which_implies_wit_1.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_2": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_2 : LinklistResumeAll_which_implies_wit_2.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_5",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial : LinklistResumeAll_which_implies_wit_5_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_5": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_5",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_5 : LinklistResumeAll_which_implies_wit_5.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_6",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial : LinklistResumeAll_which_implies_wit_6_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_6": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_6",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_6 : LinklistResumeAll_which_implies_wit_6.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_7": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_7",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_7 : LinklistResumeAll_which_implies_wit_7.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_8": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_8",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_8 : LinklistResumeAll_which_implies_wit_8.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_9",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial : LinklistResumeAll_which_implies_wit_9_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_9": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_9",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_9 : LinklistResumeAll_which_implies_wit_9.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_10",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial : LinklistResumeAll_which_implies_wit_10_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_10": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_10",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_10 : LinklistResumeAll_which_implies_wit_10.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_11",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial : LinklistResumeAll_which_implies_wit_11_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_11": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_11",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_11 : LinklistResumeAll_which_implies_wit_11.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_12",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial : LinklistResumeAll_which_implies_wit_12_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_12": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_12",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_12 : LinklistResumeAll_which_implies_wit_12.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_13": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_13",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_13 : LinklistResumeAll_which_implies_wit_13.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_14": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_14",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_14 : LinklistResumeAll_which_implies_wit_14.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_17",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial : LinklistResumeAll_which_implies_wit_17_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_17": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_17",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_17 : LinklistResumeAll_which_implies_wit_17.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial",
        "parent": "proof_of_LinklistResumeAll_which_implies_wit_18",
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial : LinklistResumeAll_which_implies_wit_18_split_goal_spatial.\n"
      },
      "proof_of_LinklistResumeAll_which_implies_wit_18": {
        "name": "proof_of_LinklistResumeAll_which_implies_wit_18",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_which_implies_wit_18 : LinklistResumeAll_which_implies_wit_18.\n"
      },
      "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc": {
        "name": "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.\n"
      },
      "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic": {
        "name": "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic",
        "parent": null,
        "statement": "Lemma proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic : KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic.\n"
      }
    },
    "top_level": [
      "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc",
      "proof_of_LinklistResumeAll_entail_wit_2_null_oc",
      "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc",
      "proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc",
      "proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc",
      "proof_of_LinklistResumeAll_entail_wit_6_live",
      "proof_of_LinklistResumeAll_entail_wit_7_live",
      "proof_of_LinklistResumeAll_entail_wit_8_live",
      "proof_of_LinklistResumeAll_entail_wit_9_live",
      "proof_of_LinklistResumeAll_entail_wit_10_live",
      "proof_of_LinklistResumeAll_entail_wit_11_live",
      "proof_of_LinklistResumeAll_return_wit_1_live",
      "proof_of_LinklistResumeAll_return_wit_2_live",
      "proof_of_LinklistResumeAll_return_wit_3_null_oc",
      "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure",
      "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure",
      "proof_of_LinklistResumeAll_which_implies_wit_1",
      "proof_of_LinklistResumeAll_which_implies_wit_2",
      "proof_of_LinklistResumeAll_which_implies_wit_5",
      "proof_of_LinklistResumeAll_which_implies_wit_6",
      "proof_of_LinklistResumeAll_which_implies_wit_7",
      "proof_of_LinklistResumeAll_which_implies_wit_8",
      "proof_of_LinklistResumeAll_which_implies_wit_9",
      "proof_of_LinklistResumeAll_which_implies_wit_10",
      "proof_of_LinklistResumeAll_which_implies_wit_11",
      "proof_of_LinklistResumeAll_which_implies_wit_12",
      "proof_of_LinklistResumeAll_which_implies_wit_13",
      "proof_of_LinklistResumeAll_which_implies_wit_14",
      "proof_of_LinklistResumeAll_which_implies_wit_17",
      "proof_of_LinklistResumeAll_which_implies_wit_18",
      "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc",
      "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic"
    ],
    "split_goals": {
      "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc": [
        "proof_of_LinklistResumeAll_entail_wit_1_published_waiters_oc_split_goal_1"
      ],
      "proof_of_LinklistResumeAll_entail_wit_2_null_oc": [
        "proof_of_LinklistResumeAll_entail_wit_2_null_oc_split_goal_1"
      ],
      "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc": [
        "proof_of_LinklistResumeAll_entail_wit_3_mutex_waiters_oc_split_goal_1"
      ],
      "proof_of_LinklistResumeAll_entail_wit_4_published_waiters_oc": [],
      "proof_of_LinklistResumeAll_entail_wit_5_mutex_waiters_oc": [],
      "proof_of_LinklistResumeAll_entail_wit_6_live": [],
      "proof_of_LinklistResumeAll_entail_wit_7_live": [],
      "proof_of_LinklistResumeAll_entail_wit_8_live": [],
      "proof_of_LinklistResumeAll_entail_wit_9_live": [],
      "proof_of_LinklistResumeAll_entail_wit_10_live": [],
      "proof_of_LinklistResumeAll_entail_wit_11_live": [],
      "proof_of_LinklistResumeAll_return_wit_1_live": [],
      "proof_of_LinklistResumeAll_return_wit_2_live": [],
      "proof_of_LinklistResumeAll_return_wit_3_null_oc": [
        "proof_of_LinklistResumeAll_return_wit_3_null_oc_split_goal_1"
      ],
      "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure": [
        "proof_of_LinklistResumeAll_partial_solve_wit_15_live_pure_split_goal_1"
      ],
      "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure": [
        "proof_of_LinklistResumeAll_partial_solve_wit_16_live_pure_split_goal_1"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_1": [],
      "proof_of_LinklistResumeAll_which_implies_wit_2": [],
      "proof_of_LinklistResumeAll_which_implies_wit_5": [
        "proof_of_LinklistResumeAll_which_implies_wit_5_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_6": [
        "proof_of_LinklistResumeAll_which_implies_wit_6_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_7": [],
      "proof_of_LinklistResumeAll_which_implies_wit_8": [],
      "proof_of_LinklistResumeAll_which_implies_wit_9": [
        "proof_of_LinklistResumeAll_which_implies_wit_9_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_10": [
        "proof_of_LinklistResumeAll_which_implies_wit_10_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_11": [
        "proof_of_LinklistResumeAll_which_implies_wit_11_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_12": [
        "proof_of_LinklistResumeAll_which_implies_wit_12_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_13": [],
      "proof_of_LinklistResumeAll_which_implies_wit_14": [],
      "proof_of_LinklistResumeAll_which_implies_wit_17": [
        "proof_of_LinklistResumeAll_which_implies_wit_17_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_which_implies_wit_18": [
        "proof_of_LinklistResumeAll_which_implies_wit_18_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc": [],
      "proof_of_KTaskWakeup_wakeup_by_id_ic_entail_registered_suspended_ic": []
    }
  },
  "max_witnesses_per_group": 12,
  "annotation_comparisons": [
    {
      "source": {
        "attempt": "LinklistResumeAll-vc-checking-r1",
        "name": "proof_of_LinklistResumeAll_which_implies_wit_13",
        "annotation_location": "annotated_C/src/kernel/mutex/LinklistResumeAll.c:184: ID-slot borrowing which-implies after restoring exstatus, mutex_waiters_oc"
      },
      "current": [
        "proof_of_LinklistResumeAll_which_implies_wit_13"
      ],
      "old_gap": "The ID-slot borrowing entailment preserved only descriptor lookup and marked-state os_inv. It did not require the source descriptor to be suspended although both conclusions required the marked descriptor to be suspended.",
      "change": "Both regenerated alternatives now carry the source descriptor status as PreH2, established for the queue head by the earlier local annotation. The requested marked-descriptor status follows because set_task_desc_exstatus preserves tdSchedMember. Existential ID, slot ownership and restore wand are unchanged.",
      "result": "resolved"
    },
    {
      "source": {
        "attempt": "LinklistResumeAll-vc-checking-r1",
        "name": "proof_of_LinklistResumeAll_which_implies_wit_14",
        "annotation_location": "annotated_C/src/kernel/mutex/LinklistResumeAll.c:184: ID-slot borrowing which-implies after restoring exstatus, published_waiters_oc"
      },
      "current": [
        "proof_of_LinklistResumeAll_which_implies_wit_14"
      ],
      "old_gap": "The ID-slot borrowing entailment preserved only descriptor lookup and marked-state os_inv. It did not require the source descriptor to be suspended although both conclusions required the marked descriptor to be suspended.",
      "change": "Both regenerated alternatives now carry the source descriptor status as PreH2, established for the queue head by the earlier local annotation. The requested marked-descriptor status follows because set_task_desc_exstatus preserves tdSchedMember. Existential ID, slot ownership and restore wand are unchanged.",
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
      "LinklistResumeAll-20261206154952",
      "--round",
      "LinklistResumeAll-vc-checking-r2"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
