# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "KMutexReleaseAllByHolder-vc-checking-r3",
  "round": "KMutexReleaseAllByHolder-vc-checking-r3",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/KMutexReleaseAllByHolder.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/KMutexReleaseAllByHolder_lib.v",
    "goal_file": "VC/mutex/KMutexReleaseAllByHolder_goal.v",
    "proof_auto_file": "VC/mutex/KMutexReleaseAllByHolder_proof_auto.v",
    "proof_manual_file": "VC/mutex/KMutexReleaseAllByHolder_proof_manual.v",
    "goal_check_file": "VC/mutex/KMutexReleaseAllByHolder_goal_check.v",
    "case_name": "KMutexReleaseAllByHolder",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-checking-r3/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-checking-r3/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-checking-r3/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/KMutexReleaseAllByHolder-20261206180630/rounds/KMutexReleaseAllByHolder-vc-checking-r3/KMutexReleaseAllByHolder_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1 : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic : KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1 : KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_2_null : KMutexReleaseAllByHolder_entail_wit_2_null.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live : KMutexReleaseAllByHolder_entail_wit_3_1_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live : KMutexReleaseAllByHolder_entail_wit_3_2_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_4_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_4_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_4_live : KMutexReleaseAllByHolder_entail_wit_4_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live : KMutexReleaseAllByHolder_entail_wit_5_1_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live : KMutexReleaseAllByHolder_entail_wit_5_2_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live : KMutexReleaseAllByHolder_entail_wit_6_1_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live : KMutexReleaseAllByHolder_entail_wit_6_2_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live : KMutexReleaseAllByHolder_entail_wit_6_3_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live : KMutexReleaseAllByHolder_entail_wit_6_4_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_return_wit_2_live": {
        "name": "proof_of_KMutexReleaseAllByHolder_return_wit_2_live",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_return_wit_2_live : KMutexReleaseAllByHolder_return_wit_2_live.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2",
        "parent": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3",
        "parent": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3 : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1 : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure": {
        "name": "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure : KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_1 : KMutexReleaseAllByHolder_which_implies_wit_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_2 : KMutexReleaseAllByHolder_which_implies_wit_2.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_4 : KMutexReleaseAllByHolder_which_implies_wit_4.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_5": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_5",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_5 : KMutexReleaseAllByHolder_which_implies_wit_5.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_7 : KMutexReleaseAllByHolder_which_implies_wit_7.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_8 : KMutexReleaseAllByHolder_which_implies_wit_8.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_9 : KMutexReleaseAllByHolder_which_implies_wit_9.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_10 : KMutexReleaseAllByHolder_which_implies_wit_10.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_11": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_11",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_11 : KMutexReleaseAllByHolder_which_implies_wit_11.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_13 : KMutexReleaseAllByHolder_which_implies_wit_13.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_14": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_14",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_14 : KMutexReleaseAllByHolder_which_implies_wit_14.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_16 : KMutexReleaseAllByHolder_which_implies_wit_16.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2 : KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_17 : KMutexReleaseAllByHolder_which_implies_wit_17.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1 : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_18 : KMutexReleaseAllByHolder_which_implies_wit_18.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial",
        "parent": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20",
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial : KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_20 : KMutexReleaseAllByHolder_which_implies_wit_20.\n"
      },
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_21": {
        "name": "proof_of_KMutexReleaseAllByHolder_which_implies_wit_21",
        "parent": null,
        "statement": "Lemma proof_of_KMutexReleaseAllByHolder_which_implies_wit_21 : KMutexReleaseAllByHolder_which_implies_wit_21.\n"
      },
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic": {
        "name": "proof_of_LinklistResume_general_ic_entail_mutex_head_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResume_general_ic_entail_mutex_head_ic : LinklistResume_general_ic_entail_mutex_head_ic.\n"
      }
    },
    "top_level": [
      "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_4_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live",
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live",
      "proof_of_KMutexReleaseAllByHolder_return_wit_2_live",
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure",
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure",
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure",
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure",
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_1",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_5",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_11",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_14",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20",
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_21",
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic"
    ],
    "split_goals": {
      "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic": [
        "proof_of_KMutexReleaseAllByHolder_entail_wit_1_nonnull_ic_split_goal_1"
      ],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null": [
        "proof_of_KMutexReleaseAllByHolder_entail_wit_2_null_split_goal_1"
      ],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_3_1_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_3_2_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_4_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_1_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_2_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_3_live": [],
      "proof_of_KMutexReleaseAllByHolder_entail_wit_6_4_live": [],
      "proof_of_KMutexReleaseAllByHolder_return_wit_2_live": [],
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure": [
        "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_3_live_pure_split_goal_1"
      ],
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure": [
        "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_6_live_pure_split_goal_1"
      ],
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure": [
        "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_10_live_pure_split_goal_1"
      ],
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure": [
        "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_1",
        "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_2",
        "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_22_live_pure_split_goal_3"
      ],
      "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure": [
        "proof_of_KMutexReleaseAllByHolder_partial_solve_wit_26_live_pure_split_goal_1"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_1": [],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_2_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_4_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_5": [],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_7_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_8_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_9_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_10_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_11": [],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_13_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_14": [],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_16_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_1",
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_17_split_goal_2"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_1",
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_18_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20": [
        "proof_of_KMutexReleaseAllByHolder_which_implies_wit_20_split_goal_spatial"
      ],
      "proof_of_KMutexReleaseAllByHolder_which_implies_wit_21": [],
      "proof_of_LinklistResume_general_ic_entail_mutex_head_ic": []
    }
  },
  "max_witnesses_per_group": 12,
  "annotation_comparisons": [
    {
      "source": {
        "attempt": "KMutexReleaseAllByHolder-vc-proving-r1:prefix_commit",
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live",
        "annotation_location": "KMutexReleaseAllByHolder.c:267 common post-branch Assert, case-library seed for prefix_commit helpers"
      },
      "current": [
        "proof_of_KMutexReleaseAllByHolder_entail_wit_5_1_live"
      ],
      "old_gap": "The original group-development probe could not resolve the qualified StableGlobalState binder in the case library seed and group owners could not add model imports under group validation. This was a library dependency gap, not a logical counterexample to the entailment.",
      "change": "Add the existing project mutex-release model and notation dependencies to the canonical case library seed during annotation. Standalone seed design compilation now succeeds with these model imports. The regenerated current statement matches the group snapshot declaration and the previously accepted annotation goal bit-for-bit, retaining its prefix-effect and ownership obligations.",
      "result": "resolved"
    },
    {
      "source": {
        "attempt": "KMutexReleaseAllByHolder-vc-proving-r1:prefix_commit",
        "name": "proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live",
        "annotation_location": "KMutexReleaseAllByHolder.c:267 common post-branch Assert, case-library seed for prefix_commit helpers"
      },
      "current": [
        "proof_of_KMutexReleaseAllByHolder_entail_wit_5_2_live"
      ],
      "old_gap": "The original group-development probe could not resolve the qualified StableGlobalState binder in the case library seed and group owners could not add model imports under group validation. This was a library dependency gap, not a logical counterexample to the entailment.",
      "change": "Add the existing project mutex-release model and notation dependencies to the canonical case library seed during annotation. Standalone seed design compilation now succeeds with these model imports. The regenerated current statement matches the group snapshot declaration and the previously accepted annotation goal bit-for-bit, retaining its prefix-effect and ownership obligations.",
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
      "KMutexReleaseAllByHolder-20261206180630",
      "--round",
      "KMutexReleaseAllByHolder-vc-checking-r3"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
