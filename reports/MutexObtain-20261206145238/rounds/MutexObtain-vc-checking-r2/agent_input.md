# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "MutexObtain-vc-checking-r2",
  "round": "MutexObtain-vc-checking-r2",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/_MutexObtain.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/MutexObtain_lib.v",
    "goal_file": "VC/mutex/MutexObtain_goal.v",
    "proof_auto_file": "VC/mutex/MutexObtain_proof_auto.v",
    "proof_manual_file": "VC/mutex/MutexObtain_proof_manual.v",
    "goal_check_file": "VC/mutex/MutexObtain_goal_check.v",
    "case_name": "MutexObtain",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "present",
  "report": "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-checking-r2/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-checking-r2/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-checking-r2/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/MutexObtain-20261206145238/rounds/MutexObtain-vc-checking-r2/MutexObtain_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_1_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_1_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_1_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_1_nonnull_oc : _MutexObtain_entail_wit_1_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_2_null_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_2_null_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_2_null",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_2_null_split_goal_1 : _MutexObtain_entail_wit_2_null_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_2_null": {
        "name": "proof_of__MutexObtain_entail_wit_2_null",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_2_null : _MutexObtain_entail_wit_2_null.\n"
      },
      "proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_3_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_3_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_3_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_3_nonnull_oc : _MutexObtain_entail_wit_3_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_4_null_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_4_null_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_4_null",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_4_null_split_goal_1 : _MutexObtain_entail_wit_4_null_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_4_null": {
        "name": "proof_of__MutexObtain_entail_wit_4_null",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_4_null : _MutexObtain_entail_wit_4_null.\n"
      },
      "proof_of__MutexObtain_entail_wit_5_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_5_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_5_nonnull_oc : _MutexObtain_entail_wit_5_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_1_nonnull_oc : _MutexObtain_entail_wit_6_1_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_2_nonnull_oc : _MutexObtain_entail_wit_6_2_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3": {
        "name": "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3",
        "parent": "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3.\n"
      },
      "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_6_3_nonnull_oc : _MutexObtain_entail_wit_6_3_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_7_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_7_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_7_nonnull_oc : _MutexObtain_entail_wit_7_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_8_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_8_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial": {
        "name": "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial",
        "parent": "proof_of__MutexObtain_entail_wit_8_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_entail_wit_8_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_8_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_8_nonnull_oc : _MutexObtain_entail_wit_8_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_9_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_9_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_9_nonnull_oc : _MutexObtain_entail_wit_9_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_10_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_10_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_10_nonnull_oc : _MutexObtain_entail_wit_10_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_11_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_11_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial": {
        "name": "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial",
        "parent": "proof_of__MutexObtain_entail_wit_11_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_entail_wit_11_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_11_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_11_nonnull_oc : _MutexObtain_entail_wit_11_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3": {
        "name": "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3",
        "parent": "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_3.\n"
      },
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4": {
        "name": "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4",
        "parent": "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_4.\n"
      },
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5": {
        "name": "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5",
        "parent": "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_5.\n"
      },
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6": {
        "name": "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6",
        "parent": "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6 : _MutexObtain_entail_wit_12_nonnull_oc_split_goal_6.\n"
      },
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_12_nonnull_oc : _MutexObtain_entail_wit_12_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_13_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_13_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_13_nonnull_oc : _MutexObtain_entail_wit_13_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_14_1_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_14_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_14_1_nonnull_oc : _MutexObtain_entail_wit_14_1_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_14_2_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_14_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_14_2_nonnull_oc : _MutexObtain_entail_wit_14_2_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_15_1_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_15_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_15_1_nonnull_oc : _MutexObtain_entail_wit_15_1_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_15_2_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_15_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_15_2_nonnull_oc : _MutexObtain_entail_wit_15_2_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_16_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_16_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_16_nonnull_oc : _MutexObtain_entail_wit_16_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_17_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_17_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_17_nonnull_oc : _MutexObtain_entail_wit_17_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_18_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_18_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial": {
        "name": "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial",
        "parent": "proof_of__MutexObtain_entail_wit_18_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_entail_wit_18_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_18_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_18_nonnull_oc : _MutexObtain_entail_wit_18_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_19_1_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_19_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_19_1_nonnull_oc : _MutexObtain_entail_wit_19_1_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_19_2_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_19_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_19_2_nonnull_oc : _MutexObtain_entail_wit_19_2_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_19_3_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_19_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_19_3_nonnull_oc : _MutexObtain_entail_wit_19_3_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_20_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_20_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_20_nonnull_oc : _MutexObtain_entail_wit_20_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_21_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_21_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_21_nonnull_oc : _MutexObtain_entail_wit_21_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_22_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial": {
        "name": "proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial",
        "parent": "proof_of__MutexObtain_entail_wit_22_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_entail_wit_22_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_22_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_22_nonnull_oc : _MutexObtain_entail_wit_22_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_23_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_23_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_23_nonnull_oc : _MutexObtain_entail_wit_23_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_24_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial": {
        "name": "proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial",
        "parent": "proof_of__MutexObtain_entail_wit_24_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_entail_wit_24_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_24_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_24_nonnull_oc : _MutexObtain_entail_wit_24_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_25_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_25_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_25_nonnull_oc : _MutexObtain_entail_wit_25_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexObtain_entail_wit_26_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2": {
        "name": "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2",
        "parent": "proof_of__MutexObtain_entail_wit_26_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2 : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_2.\n"
      },
      "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial": {
        "name": "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial",
        "parent": "proof_of__MutexObtain_entail_wit_26_nonnull_oc",
        "statement": "Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial : _MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_entail_wit_26_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_26_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_26_nonnull_oc : _MutexObtain_entail_wit_26_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_entail_wit_27_nonnull_oc": {
        "name": "proof_of__MutexObtain_entail_wit_27_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_entail_wit_27_nonnull_oc : _MutexObtain_entail_wit_27_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_return_wit_1_nonnull_oc": {
        "name": "proof_of__MutexObtain_return_wit_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_return_wit_1_nonnull_oc : _MutexObtain_return_wit_1_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_return_wit_2_nonnull_oc": {
        "name": "proof_of__MutexObtain_return_wit_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_return_wit_2_nonnull_oc : _MutexObtain_return_wit_2_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_return_wit_3_nonnull_oc": {
        "name": "proof_of__MutexObtain_return_wit_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_return_wit_3_nonnull_oc : _MutexObtain_return_wit_3_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_return_wit_4_nonnull_oc": {
        "name": "proof_of__MutexObtain_return_wit_4_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_return_wit_4_nonnull_oc : _MutexObtain_return_wit_4_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_return_wit_7_nonnull_oc": {
        "name": "proof_of__MutexObtain_return_wit_7_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_return_wit_7_nonnull_oc : _MutexObtain_return_wit_7_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_return_wit_8_nonnull_oc": {
        "name": "proof_of__MutexObtain_return_wit_8_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_return_wit_8_nonnull_oc : _MutexObtain_return_wit_8_nonnull_oc.\n"
      },
      "proof_of__MutexObtain_return_wit_9_null_split_goal_1": {
        "name": "proof_of__MutexObtain_return_wit_9_null_split_goal_1",
        "parent": "proof_of__MutexObtain_return_wit_9_null",
        "statement": "Lemma proof_of__MutexObtain_return_wit_9_null_split_goal_1 : _MutexObtain_return_wit_9_null_split_goal_1.\n"
      },
      "proof_of__MutexObtain_return_wit_9_null": {
        "name": "proof_of__MutexObtain_return_wit_9_null",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_return_wit_9_null : _MutexObtain_return_wit_9_null.\n"
      },
      "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1": {
        "name": "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1",
        "parent": "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.\n"
      },
      "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure": {
        "name": "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure : _MutexObtain_partial_solve_wit_1_nonnull_oc_pure.\n"
      },
      "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1": {
        "name": "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1",
        "parent": "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1 : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1.\n"
      },
      "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure": {
        "name": "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure : _MutexObtain_partial_solve_wit_5_nonnull_oc_pure.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial : _MutexObtain_which_implies_wit_1_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_1": {
        "name": "proof_of__MutexObtain_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_1 : _MutexObtain_which_implies_wit_1.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_2",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial : _MutexObtain_which_implies_wit_2_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_2": {
        "name": "proof_of__MutexObtain_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_2 : _MutexObtain_which_implies_wit_2.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_3",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial : _MutexObtain_which_implies_wit_3_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_3": {
        "name": "proof_of__MutexObtain_which_implies_wit_3",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_3 : _MutexObtain_which_implies_wit_3.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_5",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial : _MutexObtain_which_implies_wit_5_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_5": {
        "name": "proof_of__MutexObtain_which_implies_wit_5",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_5 : _MutexObtain_which_implies_wit_5.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_6",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial : _MutexObtain_which_implies_wit_6_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_6": {
        "name": "proof_of__MutexObtain_which_implies_wit_6",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_6 : _MutexObtain_which_implies_wit_6.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_8",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial : _MutexObtain_which_implies_wit_8_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_8": {
        "name": "proof_of__MutexObtain_which_implies_wit_8",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_8 : _MutexObtain_which_implies_wit_8.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_9",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial : _MutexObtain_which_implies_wit_9_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_9": {
        "name": "proof_of__MutexObtain_which_implies_wit_9",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_9 : _MutexObtain_which_implies_wit_9.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_10",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial : _MutexObtain_which_implies_wit_10_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_10": {
        "name": "proof_of__MutexObtain_which_implies_wit_10",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_10 : _MutexObtain_which_implies_wit_10.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_11",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial : _MutexObtain_which_implies_wit_11_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_11": {
        "name": "proof_of__MutexObtain_which_implies_wit_11",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_11 : _MutexObtain_which_implies_wit_11.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_12",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial : _MutexObtain_which_implies_wit_12_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_12": {
        "name": "proof_of__MutexObtain_which_implies_wit_12",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_12 : _MutexObtain_which_implies_wit_12.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_13",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial : _MutexObtain_which_implies_wit_13_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_13": {
        "name": "proof_of__MutexObtain_which_implies_wit_13",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_13 : _MutexObtain_which_implies_wit_13.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_15_split_goal_1": {
        "name": "proof_of__MutexObtain_which_implies_wit_15_split_goal_1",
        "parent": "proof_of__MutexObtain_which_implies_wit_15",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_1 : _MutexObtain_which_implies_wit_15_split_goal_1.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_15",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial : _MutexObtain_which_implies_wit_15_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_15": {
        "name": "proof_of__MutexObtain_which_implies_wit_15",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_15 : _MutexObtain_which_implies_wit_15.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_16",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial : _MutexObtain_which_implies_wit_16_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_16": {
        "name": "proof_of__MutexObtain_which_implies_wit_16",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_16 : _MutexObtain_which_implies_wit_16.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_17",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial : _MutexObtain_which_implies_wit_17_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_17": {
        "name": "proof_of__MutexObtain_which_implies_wit_17",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_17 : _MutexObtain_which_implies_wit_17.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_18",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial : _MutexObtain_which_implies_wit_18_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_18": {
        "name": "proof_of__MutexObtain_which_implies_wit_18",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_18 : _MutexObtain_which_implies_wit_18.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_19",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial : _MutexObtain_which_implies_wit_19_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_19": {
        "name": "proof_of__MutexObtain_which_implies_wit_19",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_19 : _MutexObtain_which_implies_wit_19.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_20",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial : _MutexObtain_which_implies_wit_20_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_20": {
        "name": "proof_of__MutexObtain_which_implies_wit_20",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_20 : _MutexObtain_which_implies_wit_20.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_21",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial : _MutexObtain_which_implies_wit_21_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_21": {
        "name": "proof_of__MutexObtain_which_implies_wit_21",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_21 : _MutexObtain_which_implies_wit_21.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_23",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial : _MutexObtain_which_implies_wit_23_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_23": {
        "name": "proof_of__MutexObtain_which_implies_wit_23",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_23 : _MutexObtain_which_implies_wit_23.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial": {
        "name": "proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial",
        "parent": "proof_of__MutexObtain_which_implies_wit_24",
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial : _MutexObtain_which_implies_wit_24_split_goal_spatial.\n"
      },
      "proof_of__MutexObtain_which_implies_wit_24": {
        "name": "proof_of__MutexObtain_which_implies_wit_24",
        "parent": null,
        "statement": "Lemma proof_of__MutexObtain_which_implies_wit_24 : _MutexObtain_which_implies_wit_24.\n"
      },
      "proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic": {
        "name": "proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic",
        "parent": null,
        "statement": "Lemma proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic : LinklistSuspend_mutex_ic_entail_mutex_prio_ic.\n"
      }
    },
    "top_level": [
      "proof_of__MutexObtain_entail_wit_1_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_2_null",
      "proof_of__MutexObtain_entail_wit_3_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_4_null",
      "proof_of__MutexObtain_entail_wit_5_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_7_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_8_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_9_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_10_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_11_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_13_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_14_1_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_14_2_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_15_1_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_15_2_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_16_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_17_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_18_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_19_1_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_19_2_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_19_3_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_20_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_21_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_22_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_23_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_24_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_25_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_26_nonnull_oc",
      "proof_of__MutexObtain_entail_wit_27_nonnull_oc",
      "proof_of__MutexObtain_return_wit_1_nonnull_oc",
      "proof_of__MutexObtain_return_wit_2_nonnull_oc",
      "proof_of__MutexObtain_return_wit_3_nonnull_oc",
      "proof_of__MutexObtain_return_wit_4_nonnull_oc",
      "proof_of__MutexObtain_return_wit_7_nonnull_oc",
      "proof_of__MutexObtain_return_wit_8_nonnull_oc",
      "proof_of__MutexObtain_return_wit_9_null",
      "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure",
      "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure",
      "proof_of__MutexObtain_which_implies_wit_1",
      "proof_of__MutexObtain_which_implies_wit_2",
      "proof_of__MutexObtain_which_implies_wit_3",
      "proof_of__MutexObtain_which_implies_wit_5",
      "proof_of__MutexObtain_which_implies_wit_6",
      "proof_of__MutexObtain_which_implies_wit_8",
      "proof_of__MutexObtain_which_implies_wit_9",
      "proof_of__MutexObtain_which_implies_wit_10",
      "proof_of__MutexObtain_which_implies_wit_11",
      "proof_of__MutexObtain_which_implies_wit_12",
      "proof_of__MutexObtain_which_implies_wit_13",
      "proof_of__MutexObtain_which_implies_wit_15",
      "proof_of__MutexObtain_which_implies_wit_16",
      "proof_of__MutexObtain_which_implies_wit_17",
      "proof_of__MutexObtain_which_implies_wit_18",
      "proof_of__MutexObtain_which_implies_wit_19",
      "proof_of__MutexObtain_which_implies_wit_20",
      "proof_of__MutexObtain_which_implies_wit_21",
      "proof_of__MutexObtain_which_implies_wit_23",
      "proof_of__MutexObtain_which_implies_wit_24",
      "proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic"
    ],
    "split_goals": {
      "proof_of__MutexObtain_entail_wit_1_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_1_nonnull_oc_split_goal_1"
      ],
      "proof_of__MutexObtain_entail_wit_2_null": [
        "proof_of__MutexObtain_entail_wit_2_null_split_goal_1"
      ],
      "proof_of__MutexObtain_entail_wit_3_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_3_nonnull_oc_split_goal_1"
      ],
      "proof_of__MutexObtain_entail_wit_4_null": [
        "proof_of__MutexObtain_entail_wit_4_null_split_goal_1"
      ],
      "proof_of__MutexObtain_entail_wit_5_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_6_1_nonnull_oc_split_goal_2"
      ],
      "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_6_2_nonnull_oc_split_goal_2"
      ],
      "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_2",
        "proof_of__MutexObtain_entail_wit_6_3_nonnull_oc_split_goal_3"
      ],
      "proof_of__MutexObtain_entail_wit_7_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_8_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_2",
        "proof_of__MutexObtain_entail_wit_8_nonnull_oc_split_goal_spatial"
      ],
      "proof_of__MutexObtain_entail_wit_9_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_10_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_11_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_2",
        "proof_of__MutexObtain_entail_wit_11_nonnull_oc_split_goal_spatial"
      ],
      "proof_of__MutexObtain_entail_wit_12_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_2",
        "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_3",
        "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_4",
        "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_5",
        "proof_of__MutexObtain_entail_wit_12_nonnull_oc_split_goal_6"
      ],
      "proof_of__MutexObtain_entail_wit_13_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_14_1_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_14_2_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_15_1_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_15_2_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_16_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_17_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_18_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_2",
        "proof_of__MutexObtain_entail_wit_18_nonnull_oc_split_goal_spatial"
      ],
      "proof_of__MutexObtain_entail_wit_19_1_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_19_2_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_19_3_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_20_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_21_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_22_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_22_nonnull_oc_split_goal_spatial"
      ],
      "proof_of__MutexObtain_entail_wit_23_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_24_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_24_nonnull_oc_split_goal_spatial"
      ],
      "proof_of__MutexObtain_entail_wit_25_nonnull_oc": [],
      "proof_of__MutexObtain_entail_wit_26_nonnull_oc": [
        "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_1",
        "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_2",
        "proof_of__MutexObtain_entail_wit_26_nonnull_oc_split_goal_spatial"
      ],
      "proof_of__MutexObtain_entail_wit_27_nonnull_oc": [],
      "proof_of__MutexObtain_return_wit_1_nonnull_oc": [],
      "proof_of__MutexObtain_return_wit_2_nonnull_oc": [],
      "proof_of__MutexObtain_return_wit_3_nonnull_oc": [],
      "proof_of__MutexObtain_return_wit_4_nonnull_oc": [],
      "proof_of__MutexObtain_return_wit_7_nonnull_oc": [],
      "proof_of__MutexObtain_return_wit_8_nonnull_oc": [],
      "proof_of__MutexObtain_return_wit_9_null": [
        "proof_of__MutexObtain_return_wit_9_null_split_goal_1"
      ],
      "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure": [
        "proof_of__MutexObtain_partial_solve_wit_1_nonnull_oc_pure_split_goal_1"
      ],
      "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure": [
        "proof_of__MutexObtain_partial_solve_wit_5_nonnull_oc_pure_split_goal_1"
      ],
      "proof_of__MutexObtain_which_implies_wit_1": [
        "proof_of__MutexObtain_which_implies_wit_1_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_2": [
        "proof_of__MutexObtain_which_implies_wit_2_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_3": [
        "proof_of__MutexObtain_which_implies_wit_3_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_5": [
        "proof_of__MutexObtain_which_implies_wit_5_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_6": [
        "proof_of__MutexObtain_which_implies_wit_6_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_8": [
        "proof_of__MutexObtain_which_implies_wit_8_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_9": [
        "proof_of__MutexObtain_which_implies_wit_9_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_10": [
        "proof_of__MutexObtain_which_implies_wit_10_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_11": [
        "proof_of__MutexObtain_which_implies_wit_11_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_12": [
        "proof_of__MutexObtain_which_implies_wit_12_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_13": [
        "proof_of__MutexObtain_which_implies_wit_13_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_15": [
        "proof_of__MutexObtain_which_implies_wit_15_split_goal_1",
        "proof_of__MutexObtain_which_implies_wit_15_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_16": [
        "proof_of__MutexObtain_which_implies_wit_16_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_17": [
        "proof_of__MutexObtain_which_implies_wit_17_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_18": [
        "proof_of__MutexObtain_which_implies_wit_18_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_19": [
        "proof_of__MutexObtain_which_implies_wit_19_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_20": [
        "proof_of__MutexObtain_which_implies_wit_20_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_21": [
        "proof_of__MutexObtain_which_implies_wit_21_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_23": [
        "proof_of__MutexObtain_which_implies_wit_23_split_goal_spatial"
      ],
      "proof_of__MutexObtain_which_implies_wit_24": [
        "proof_of__MutexObtain_which_implies_wit_24_split_goal_spatial"
      ],
      "proof_of_LinklistSuspend_mutex_ic_entail_mutex_prio_ic": []
    }
  },
  "max_witnesses_per_group": 12,
  "annotation_comparisons": [
    {
      "source": {
        "attempt": "MutexObtain-vc-checking-r1",
        "name": "proof_of__MutexObtain_entail_wit_10_nonnull_oc",
        "annotation_location": "_MutexObtain, positive-acquisition branch, Assert after recursive_cnt++ and before CriticalAreaUnLock"
      },
      "current": [
        "proof_of__MutexObtain_entail_wit_10_nonnull_oc",
        "proof_of__MutexObtain_which_implies_wit_15"
      ],
      "old_gap": "The closing entailment owned the wrapped UShort value unsigned_last_nbits(original.mutex_value - 1, 16), but the restoration wand required the unwrapped difference. The old premises included positivity but no upper bound.",
      "change": "Produce original.mutex_value <= 65535 from the original UShort store at the positive-branch which-implies restoration (new pure split 1, via valid_store_ushort). Both generated closing entailment alternatives now retain that bound. Symexec emits the exact original.mutex_value - 1 store, matching the unchanged wand input. The intermediate auto partial-solve witness 20 carries the bound unchanged.",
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
      "MutexObtain-20261206145238",
      "--round",
      "MutexObtain-vc-checking-r2"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
