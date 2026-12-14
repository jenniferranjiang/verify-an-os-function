# vc-checking

Read /home/xinra/QualifiedCProgramming/.agents/skills/vc-checking/SKILL.md and its required documents.

Canonical sources are read-only. Add Show only to the debug copy. Follow the structural scan and split-first workflow. Plan array order defines dispatch order.

```json
{
  "attempt": "MutexDelete220-vc-checking-r1",
  "round": "MutexDelete220-vc-checking-r1",
  "main_root": "/home/xinra/crtos-verify",
  "target_files": {
    "c_file": "annotated_C/src/kernel/mutex/_MutexDelete.c",
    "formal_directory": "VC/mutex",
    "formal_case_lib": "VC/mutex/MutexDelete220_lib.v",
    "goal_file": "VC/mutex/MutexDelete220_goal.v",
    "proof_auto_file": "VC/mutex/MutexDelete220_proof_auto.v",
    "proof_manual_file": "VC/mutex/MutexDelete220_proof_manual.v",
    "goal_check_file": "VC/mutex/MutexDelete220_goal_check.v",
    "case_name": "MutexDelete220",
    "active_case_theory": "CRTOS_Verify.VC.mutex"
  },
  "formal_case_lib_policy": "create",
  "report": "/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-checking-r1/agent_report.json",
  "notes": "/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-checking-r1/agent_output.md",
  "feedback": null,
  "feedback_sources": [],
  "previous_attempt": null,
  "group_plan": "/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-checking-r1/group_plan.json",
  "debug_manual": "/home/xinra/crtos-verify/reports/MutexDelete220-20261206134357/rounds/MutexDelete220-vc-checking-r1/MutexDelete220_proof_manual.v",
  "obligations": {
    "by_name": {
      "proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1": {
        "name": "proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1",
        "parent": "proof_of__MutexDelete_entail_wit_1_nonnull_oc",
        "statement": "Lemma proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1 : _MutexDelete_entail_wit_1_nonnull_oc_split_goal_1.\n"
      },
      "proof_of__MutexDelete_entail_wit_1_nonnull_oc": {
        "name": "proof_of__MutexDelete_entail_wit_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_entail_wit_1_nonnull_oc : _MutexDelete_entail_wit_1_nonnull_oc.\n"
      },
      "proof_of__MutexDelete_entail_wit_2_null_split_goal_1": {
        "name": "proof_of__MutexDelete_entail_wit_2_null_split_goal_1",
        "parent": "proof_of__MutexDelete_entail_wit_2_null",
        "statement": "Lemma proof_of__MutexDelete_entail_wit_2_null_split_goal_1 : _MutexDelete_entail_wit_2_null_split_goal_1.\n"
      },
      "proof_of__MutexDelete_entail_wit_2_null": {
        "name": "proof_of__MutexDelete_entail_wit_2_null",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_entail_wit_2_null : _MutexDelete_entail_wit_2_null.\n"
      },
      "proof_of__MutexDelete_entail_wit_3_nonnull_oc": {
        "name": "proof_of__MutexDelete_entail_wit_3_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_entail_wit_3_nonnull_oc : _MutexDelete_entail_wit_3_nonnull_oc.\n"
      },
      "proof_of__MutexDelete_entail_wit_4_nonnull_oc": {
        "name": "proof_of__MutexDelete_entail_wit_4_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_entail_wit_4_nonnull_oc : _MutexDelete_entail_wit_4_nonnull_oc.\n"
      },
      "proof_of__MutexDelete_entail_wit_5_nonnull_oc": {
        "name": "proof_of__MutexDelete_entail_wit_5_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_entail_wit_5_nonnull_oc : _MutexDelete_entail_wit_5_nonnull_oc.\n"
      },
      "proof_of__MutexDelete_entail_wit_6_1_nonnull_oc": {
        "name": "proof_of__MutexDelete_entail_wit_6_1_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_entail_wit_6_1_nonnull_oc : _MutexDelete_entail_wit_6_1_nonnull_oc.\n"
      },
      "proof_of__MutexDelete_entail_wit_6_2_nonnull_oc": {
        "name": "proof_of__MutexDelete_entail_wit_6_2_nonnull_oc",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_entail_wit_6_2_nonnull_oc : _MutexDelete_entail_wit_6_2_nonnull_oc.\n"
      },
      "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1": {
        "name": "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1",
        "parent": "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1.\n"
      },
      "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2": {
        "name": "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2",
        "parent": "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2.\n"
      },
      "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure": {
        "name": "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure : _MutexDelete_partial_solve_wit_1_nonnull_oc_pure.\n"
      },
      "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1": {
        "name": "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1",
        "parent": "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1.\n"
      },
      "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2": {
        "name": "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2",
        "parent": "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2.\n"
      },
      "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3": {
        "name": "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3",
        "parent": "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure",
        "statement": "Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3 : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3.\n"
      },
      "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure": {
        "name": "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure : _MutexDelete_partial_solve_wit_6_nonnull_oc_pure.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_1_split_goal_1": {
        "name": "proof_of__MutexDelete_which_implies_wit_1_split_goal_1",
        "parent": "proof_of__MutexDelete_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_1 : _MutexDelete_which_implies_wit_1_split_goal_1.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_1_split_goal_2": {
        "name": "proof_of__MutexDelete_which_implies_wit_1_split_goal_2",
        "parent": "proof_of__MutexDelete_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_2 : _MutexDelete_which_implies_wit_1_split_goal_2.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_1_split_goal_3": {
        "name": "proof_of__MutexDelete_which_implies_wit_1_split_goal_3",
        "parent": "proof_of__MutexDelete_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_3 : _MutexDelete_which_implies_wit_1_split_goal_3.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_1_split_goal_4": {
        "name": "proof_of__MutexDelete_which_implies_wit_1_split_goal_4",
        "parent": "proof_of__MutexDelete_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_4 : _MutexDelete_which_implies_wit_1_split_goal_4.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial": {
        "name": "proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial",
        "parent": "proof_of__MutexDelete_which_implies_wit_1",
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial : _MutexDelete_which_implies_wit_1_split_goal_spatial.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_1": {
        "name": "proof_of__MutexDelete_which_implies_wit_1",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_1 : _MutexDelete_which_implies_wit_1.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial": {
        "name": "proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial",
        "parent": "proof_of__MutexDelete_which_implies_wit_2",
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial : _MutexDelete_which_implies_wit_2_split_goal_spatial.\n"
      },
      "proof_of__MutexDelete_which_implies_wit_2": {
        "name": "proof_of__MutexDelete_which_implies_wit_2",
        "parent": null,
        "statement": "Lemma proof_of__MutexDelete_which_implies_wit_2 : _MutexDelete_which_implies_wit_2.\n"
      },
      "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc": {
        "name": "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc",
        "parent": null,
        "statement": "Lemma proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc : LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc.\n"
      }
    },
    "top_level": [
      "proof_of__MutexDelete_entail_wit_1_nonnull_oc",
      "proof_of__MutexDelete_entail_wit_2_null",
      "proof_of__MutexDelete_entail_wit_3_nonnull_oc",
      "proof_of__MutexDelete_entail_wit_4_nonnull_oc",
      "proof_of__MutexDelete_entail_wit_5_nonnull_oc",
      "proof_of__MutexDelete_entail_wit_6_1_nonnull_oc",
      "proof_of__MutexDelete_entail_wit_6_2_nonnull_oc",
      "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure",
      "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure",
      "proof_of__MutexDelete_which_implies_wit_1",
      "proof_of__MutexDelete_which_implies_wit_2",
      "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc"
    ],
    "split_goals": {
      "proof_of__MutexDelete_entail_wit_1_nonnull_oc": [
        "proof_of__MutexDelete_entail_wit_1_nonnull_oc_split_goal_1"
      ],
      "proof_of__MutexDelete_entail_wit_2_null": [
        "proof_of__MutexDelete_entail_wit_2_null_split_goal_1"
      ],
      "proof_of__MutexDelete_entail_wit_3_nonnull_oc": [],
      "proof_of__MutexDelete_entail_wit_4_nonnull_oc": [],
      "proof_of__MutexDelete_entail_wit_5_nonnull_oc": [],
      "proof_of__MutexDelete_entail_wit_6_1_nonnull_oc": [],
      "proof_of__MutexDelete_entail_wit_6_2_nonnull_oc": [],
      "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure": [
        "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_1",
        "proof_of__MutexDelete_partial_solve_wit_1_nonnull_oc_pure_split_goal_2"
      ],
      "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure": [
        "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_1",
        "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_2",
        "proof_of__MutexDelete_partial_solve_wit_6_nonnull_oc_pure_split_goal_3"
      ],
      "proof_of__MutexDelete_which_implies_wit_1": [
        "proof_of__MutexDelete_which_implies_wit_1_split_goal_1",
        "proof_of__MutexDelete_which_implies_wit_1_split_goal_2",
        "proof_of__MutexDelete_which_implies_wit_1_split_goal_3",
        "proof_of__MutexDelete_which_implies_wit_1_split_goal_4",
        "proof_of__MutexDelete_which_implies_wit_1_split_goal_spatial"
      ],
      "proof_of__MutexDelete_which_implies_wit_2": [
        "proof_of__MutexDelete_which_implies_wit_2_split_goal_spatial"
      ],
      "proof_of_LinklistResumeAll_published_waiters_oc_entail_mutex_waiters_oc": []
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
      "MutexDelete220-20261206134357",
      "--round",
      "MutexDelete220-vc-checking-r1"
    ],
    "cwd": "/home/xinra/crtos-verify"
  }
]
```

Write the terminal report last, stop writing, and notify main to finalize.
