# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "MutexAbandon220-vc-checking-r2",
  "round": "MutexAbandon220-vc-checking-r2",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/_MutexAbandon.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/MutexAbandon220_lib.v",
    "goal_file": "VC/mutex/MutexAbandon220_goal.v",
    "proof_auto_file": "VC/mutex/MutexAbandon220_proof_auto.v",
    "proof_manual_file": "VC/mutex/MutexAbandon220_proof_manual.v",
    "goal_check_file": "VC/mutex/MutexAbandon220_goal_check.v",
    "case_name": "MutexAbandon220",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/rounds/MutexAbandon220-vc-checking-r2/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/rounds/MutexAbandon220-vc-checking-r2/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/rounds/MutexAbandon220-vc-checking-r2/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/MutexAbandon220-20261206133637/rounds/MutexAbandon220-vc-checking-r2/MutexAbandon220_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexAbandon_entail_wit_1_nonnull_oc",
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexAbandon_entail_wit_1_nonnull_oc": {
        "name": "proof_of__MutexAbandon_entail_wit_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_1_nonnull_oc : _MutexAbandon_entail_wit_1_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_entail_wit_2_null_split_goal_1": {
        "name": "proof_of__MutexAbandon_entail_wit_2_null_split_goal_1",
        "parent": "proof_of__MutexAbandon_entail_wit_2_null",
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_2_null_split_goal_1 : _MutexAbandon_entail_wit_2_null_split_goal_1.\n"
      },
      "proof_of__MutexAbandon_entail_wit_2_null": {
        "name": "proof_of__MutexAbandon_entail_wit_2_null",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_2_null : _MutexAbandon_entail_wit_2_null.\n"
      },
      "proof_of__MutexAbandon_entail_wit_3_nonnull_oc": {
        "name": "proof_of__MutexAbandon_entail_wit_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_3_nonnull_oc : _MutexAbandon_entail_wit_3_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_entail_wit_4_nonnull_oc": {
        "name": "proof_of__MutexAbandon_entail_wit_4_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_4_nonnull_oc : _MutexAbandon_entail_wit_4_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexAbandon_entail_wit_5_nonnull_oc",
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexAbandon_entail_wit_5_nonnull_oc",
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2 : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_entail_wit_5_nonnull_oc",
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial : _MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_entail_wit_5_nonnull_oc": {
        "name": "proof_of__MutexAbandon_entail_wit_5_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_5_nonnull_oc : _MutexAbandon_entail_wit_5_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc": {
        "name": "proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc : _MutexAbandon_entail_wit_6_1_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc": {
        "name": "proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc : _MutexAbandon_entail_wit_6_2_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc": {
        "name": "proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc : _MutexAbandon_entail_wit_6_3_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_return_wit_1_nonnull_oc": {
        "name": "proof_of__MutexAbandon_return_wit_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_return_wit_1_nonnull_oc : _MutexAbandon_return_wit_1_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_return_wit_2_nonnull_oc": {
        "name": "proof_of__MutexAbandon_return_wit_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_return_wit_2_nonnull_oc : _MutexAbandon_return_wit_2_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_return_wit_3_nonnull_oc": {
        "name": "proof_of__MutexAbandon_return_wit_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_return_wit_3_nonnull_oc : _MutexAbandon_return_wit_3_nonnull_oc.\n"
      },
      "proof_of__MutexAbandon_return_wit_4_null_split_goal_1": {
        "name": "proof_of__MutexAbandon_return_wit_4_null_split_goal_1",
        "parent": "proof_of__MutexAbandon_return_wit_4_null",
        "statement": "Lemma proof_of__MutexAbandon_return_wit_4_null_split_goal_1 : _MutexAbandon_return_wit_4_null_split_goal_1.\n"
      },
      "proof_of__MutexAbandon_return_wit_4_null": {
        "name": "proof_of__MutexAbandon_return_wit_4_null",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_return_wit_4_null : _MutexAbandon_return_wit_4_null.\n"
      },
      "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1": {
        "name": "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1",
        "parent": "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.\n"
      },
      "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure": {
        "name": "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_1_nonnull_oc_pure.\n"
      },
      "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1": {
        "name": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1",
        "parent": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1.\n"
      },
      "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2": {
        "name": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2",
        "parent": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2.\n"
      },
      "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3": {
        "name": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3",
        "parent": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3.\n"
      },
      "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4": {
        "name": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4",
        "parent": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4 : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4.\n"
      },
      "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure": {
        "name": "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure : _MutexAbandon_partial_solve_wit_21_nonnull_oc_pure.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial : _MutexAbandon_which_implies_wit_1_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_1": {
        "name": "proof_of__MutexAbandon_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_1 : _MutexAbandon_which_implies_wit_1.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_3",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial : _MutexAbandon_which_implies_wit_3_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_3": {
        "name": "proof_of__MutexAbandon_which_implies_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_3 : _MutexAbandon_which_implies_wit_3.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_4": {
        "name": "proof_of__MutexAbandon_which_implies_wit_4",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_4 : _MutexAbandon_which_implies_wit_4.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_5",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial : _MutexAbandon_which_implies_wit_5_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_5": {
        "name": "proof_of__MutexAbandon_which_implies_wit_5",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_5 : _MutexAbandon_which_implies_wit_5.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_6",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial : _MutexAbandon_which_implies_wit_6_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_6": {
        "name": "proof_of__MutexAbandon_which_implies_wit_6",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_6 : _MutexAbandon_which_implies_wit_6.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_8",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial : _MutexAbandon_which_implies_wit_8_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_8": {
        "name": "proof_of__MutexAbandon_which_implies_wit_8",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_8 : _MutexAbandon_which_implies_wit_8.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_9",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial : _MutexAbandon_which_implies_wit_9_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_9": {
        "name": "proof_of__MutexAbandon_which_implies_wit_9",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_9 : _MutexAbandon_which_implies_wit_9.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_10": {
        "name": "proof_of__MutexAbandon_which_implies_wit_10",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_10 : _MutexAbandon_which_implies_wit_10.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_12",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial : _MutexAbandon_which_implies_wit_12_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_12": {
        "name": "proof_of__MutexAbandon_which_implies_wit_12",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_12 : _MutexAbandon_which_implies_wit_12.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_13",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial : _MutexAbandon_which_implies_wit_13_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_13": {
        "name": "proof_of__MutexAbandon_which_implies_wit_13",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_13 : _MutexAbandon_which_implies_wit_13.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_15",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial : _MutexAbandon_which_implies_wit_15_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_15": {
        "name": "proof_of__MutexAbandon_which_implies_wit_15",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_15 : _MutexAbandon_which_implies_wit_15.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_16_split_goal_1": {
        "name": "proof_of__MutexAbandon_which_implies_wit_16_split_goal_1",
        "parent": "proof_of__MutexAbandon_which_implies_wit_16",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_1 : _MutexAbandon_which_implies_wit_16_split_goal_1.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial": {
        "name": "proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial",
        "parent": "proof_of__MutexAbandon_which_implies_wit_16",
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial : _MutexAbandon_which_implies_wit_16_split_goal_spatial.\n"
      },
      "proof_of__MutexAbandon_which_implies_wit_16": {
        "name": "proof_of__MutexAbandon_which_implies_wit_16",
        "parent": null,
        "statement": "Lemma proof_of__MutexAbandon_which_implies_wit_16 : _MutexAbandon_which_implies_wit_16.\n"
      },
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic": {
        "name": "proof_of_LinklistResume_general_ic_entail_mutex_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.\n"
      }
    },
    "top_level": [
      "proof_of__MutexAbandon_entail_wit_1_nonnull_oc",
      "proof_of__MutexAbandon_entail_wit_2_null",
      "proof_of__MutexAbandon_entail_wit_3_nonnull_oc",
      "proof_of__MutexAbandon_entail_wit_4_nonnull_oc",
      "proof_of__MutexAbandon_entail_wit_5_nonnull_oc",
      "proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc",
      "proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc",
      "proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc",
      "proof_of__MutexAbandon_return_wit_1_nonnull_oc",
      "proof_of__MutexAbandon_return_wit_2_nonnull_oc",
      "proof_of__MutexAbandon_return_wit_3_nonnull_oc",
      "proof_of__MutexAbandon_return_wit_4_null",
      "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure",
      "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure",
      "proof_of__MutexAbandon_which_implies_wit_1",
      "proof_of__MutexAbandon_which_implies_wit_3",
      "proof_of__MutexAbandon_which_implies_wit_4",
      "proof_of__MutexAbandon_which_implies_wit_5",
      "proof_of__MutexAbandon_which_implies_wit_6",
      "proof_of__MutexAbandon_which_implies_wit_8",
      "proof_of__MutexAbandon_which_implies_wit_9",
      "proof_of__MutexAbandon_which_implies_wit_10",
      "proof_of__MutexAbandon_which_implies_wit_12",
      "proof_of__MutexAbandon_which_implies_wit_13",
      "proof_of__MutexAbandon_which_implies_wit_15",
      "proof_of__MutexAbandon_which_implies_wit_16",
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic"
    ],
    "split_goals": {
      "proof_of__MutexAbandon_entail_wit_1_nonnull_oc": [
        "proof_of__MutexAbandon_entail_wit_1_nonnull_oc_split_goal_1"
      ],
      "proof_of__MutexAbandon_entail_wit_2_null": [
        "proof_of__MutexAbandon_entail_wit_2_null_split_goal_1"
      ],
      "proof_of__MutexAbandon_entail_wit_3_nonnull_oc": [],
      "proof_of__MutexAbandon_entail_wit_4_nonnull_oc": [],
      "proof_of__MutexAbandon_entail_wit_5_nonnull_oc": [
        "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_1",
        "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_2",
        "proof_of__MutexAbandon_entail_wit_5_nonnull_oc_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_entail_wit_6_1_nonnull_oc": [],
      "proof_of__MutexAbandon_entail_wit_6_2_nonnull_oc": [],
      "proof_of__MutexAbandon_entail_wit_6_3_nonnull_oc": [],
      "proof_of__MutexAbandon_return_wit_1_nonnull_oc": [],
      "proof_of__MutexAbandon_return_wit_2_nonnull_oc": [],
      "proof_of__MutexAbandon_return_wit_3_nonnull_oc": [],
      "proof_of__MutexAbandon_return_wit_4_null": [
        "proof_of__MutexAbandon_return_wit_4_null_split_goal_1"
      ],
      "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure": [
        "proof_of__MutexAbandon_partial_solve_wit_1_nonnull_oc_pure_split_goal_1"
      ],
      "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure": [
        "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_1",
        "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_2",
        "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_3",
        "proof_of__MutexAbandon_partial_solve_wit_21_nonnull_oc_pure_split_goal_4"
      ],
      "proof_of__MutexAbandon_which_implies_wit_1": [
        "proof_of__MutexAbandon_which_implies_wit_1_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_3": [
        "proof_of__MutexAbandon_which_implies_wit_3_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_4": [],
      "proof_of__MutexAbandon_which_implies_wit_5": [
        "proof_of__MutexAbandon_which_implies_wit_5_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_6": [
        "proof_of__MutexAbandon_which_implies_wit_6_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_8": [
        "proof_of__MutexAbandon_which_implies_wit_8_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_9": [
        "proof_of__MutexAbandon_which_implies_wit_9_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_10": [],
      "proof_of__MutexAbandon_which_implies_wit_12": [
        "proof_of__MutexAbandon_which_implies_wit_12_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_13": [
        "proof_of__MutexAbandon_which_implies_wit_13_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_15": [
        "proof_of__MutexAbandon_which_implies_wit_15_split_goal_spatial"
      ],
      "proof_of__MutexAbandon_which_implies_wit_16": [
        "proof_of__MutexAbandon_which_implies_wit_16_split_goal_1",
        "proof_of__MutexAbandon_which_implies_wit_16_split_goal_spatial"
      ],
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic": []
    }
  },
  "max_witnesses_per_group": 12,
  "annotation_comparisons": [
    {
      "source": {
        "attempt": "MutexAbandon220-vc-checking-r1",
        "name": "proof_of__MutexAbandon_which_implies_wit_15",
        "annotation_location": "_MutexAbandon queued-waiter branch, which implies after recursive_cnt++ and before LinklistResume"
      },
      "current": [
        "proof_of__MutexAbandon_which_implies_wit_15"
      ],
      "old_gap": "Independent task and waiter binders had no equality premise, but both alternatives concluded task = waiter.",
      "change": "Add task == waiter from the CONTAINER_OF_TASK_SCHED result to the which-implies antecedent; keep the equality in its consequent to preserve the live local binding.",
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
      "MutexAbandon220-20261206133637",
      "--round",
      "MutexAbandon220-vc-checking-r2"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
