---
name: demo-phase
description: "Orchestrates the full demo UI lifecycle: creates/updates the demo UI, reviews it against requirements, iterates until ≥90% completion, then produces a final report. Keywords: demo, build demo, demo phase, create and review demo."
---

# Agents

Recommended agents for this skill:

- **business-analyst**: Responsible for ensuring `WBS_Analysis.md` exists and is up to date, providing the necessary analysis for the demo UI creation.
- **frontend-demo-technician**: Responsible for creating and updating the demo UI based on requirements and review feedback.
- **development-reviewer**: Responsible for reviewing the demo UI against requirements, producing structured reports with feature coverage and completion percentages, and providing feedback for improvements. 

## Overview

This skill orchestrates an iterative build-and-review loop for the demo UI. It first ensures `WBS_Analysis.md` exists, then creates or updates the demo UI, reviews it against requirements, and iterates until the demo reaches ≥90% feature completion.

## Inputs

Ask user for the following inputs at the start of the skill:
1. **Project Name**: The name of the project for which the demo UI is being created.
2. **WBS File**: The path to the `wbs.csv` file containing the Work Breakdown Structure for the project.
3. **Clear Output Directory**: A yes/no input to determine whether to clear the output directory before starting the demo creation process.
4. **Maximum Iterations**: The maximum number of iterations to perform in the build-and-review loop (default: 5).
5. **Completion Threshold**: The percentage threshold for completion to exit the loop (default: 90%).
6. **(Optional) Techstack**: If the user has a specific tech stack in mind for the demo UI, ask for that information to guide the frontend-demo-technician in their implementation.

## Workflow

### Step 0 — Ensure WBS_Analysis Exists

Check if `WBS_Analysis.md` exists in the project. If it does **not** exist, create it (using the `wbs-analysis` skill). Do not proceed until `WBS_Analysis.md` is available.

### Step 1 - Breakdown the WBS Analysis

<!-- Break all features in WBS into 3 groups which can be assigned to different agents -->
- **Group 1**: Core features and screens (e.g., main dashboard, key user flows)
- **Group 2**: Secondary features and screens (e.g., settings, user profile)
- **Group 3**: Tertiary features and screens (e.g., notifications, help center)

Assign each group to a different agent (e.g., frontend-demo-technician, business-analyst, development-reviewer) to ensure parallel progress on the demo UI creation.

### Step 2 — Create or Update the Demo UI

- Use the `create-demo-ui` skill.
- Delegate all assigned features to 3 frontend-demo-technician agents for implementation *in parallel by making multiple Agent tool calls in a single response**.
- The assigned agent(s) will create or update the demo UI based on the features assigned in Step 1, using `WBS_Analysis.md` and `wbs.csv` as references.

- On the **first iteration**, the agent creates the demo from scratch based on `WBS_Analysis.md` and `wbs.csv`.
- On **subsequent iterations**, pass the reviewer's missing/partial feature list to the agent so it focuses on fixing and completing those specific items.

### Step 3 — Review the Demo UI

- Use the `review-demo-ui` skill.

- The reviewer will verify the build, audit all screens/features against `WBS_Analysis.md` and `wbs.csv`, and produce a structured report with an **Overall Completion %**.

### Step 4 — Evaluate Completion

Check the **Overall Completion %** from the reviewer's report:

- If **< 90%**: Go back to **Step 2**. Pass the list of missing and partial features from the review report to the frontend-demo-technician sub-agent so it knows exactly what to fix.
- If **>= 90%**: Proceed to **Step 5**.

### Step 5 — Final Report

- Produce a **final report** that includes:

1. The full feature coverage table (from the last review)
2. The completion summary with percentages
3. Any remaining gaps or recommendations for future improvement
4. A clear **PASS** verdict confirming the demo meets the 90% threshold

Save the final report to a file (e.g., `Demo_Review_Report.md`) in the project root.

## Rules

- **Maximum iterations**: If completion has not reached 90% after **5 iterations**, stop the loop, produce the latest review report, and notify the user that manual intervention is needed.
- **Build failures**: If the build fails during review, the loop must fix the build in the next creation step before continuing.
- Each iteration should show a brief status update: current iteration number and the completion % from the latest review.
- All output files must be saved in `./output/demo/` with clear naming conventions (e.g., `Demo_UI_v1`, `Demo_Review_Report.md`).
