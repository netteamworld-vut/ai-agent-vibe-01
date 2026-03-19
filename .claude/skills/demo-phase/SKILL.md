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

## Workflow

### Step 0 — Ensure WBS_Analysis Exists

Check if `WBS_Analysis.md` exists in the project. If it does **not** exist, create it (using the `wbs-analysis` skill). Do not proceed until `WBS_Analysis.md` is available.

### Step 1 — Create or Update the Demo UI

- Use the `create-demo-ui` skill.

- On the **first iteration**, the agent creates the demo from scratch based on `WBS_Analysis.md` and `wbs.csv`.
- On **subsequent iterations**, pass the reviewer's missing/partial feature list to the agent so it focuses on fixing and completing those specific items.

### Step 2 — Review the Demo UI

- Use the `review-demo-ui` skill.

- The reviewer will verify the build, audit all screens/features against `WBS_Analysis.md` and `wbs.csv`, and produce a structured report with an **Overall Completion %**.

### Step 3 — Evaluate Completion

Check the **Overall Completion %** from the reviewer's report:

- If **< 90%**: Go back to **Step 1**. Pass the list of missing and partial features from the review report to the frontend-demo-technician sub-agent so it knows exactly what to fix.
- If **>= 90%**: Proceed to **Step 4**.

### Step 4 — Final Report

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
