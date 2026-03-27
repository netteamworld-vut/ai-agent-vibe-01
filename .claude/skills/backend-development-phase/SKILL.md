---
name: backend-development-pharse
description: Orchestrates the full backend development lifecycle — implements all features from the backend implementation guide, reviews against requirements, iterates until >=90% completion, then produces a final report. Keywords: backend, backend phase, implement backend, backend development, API, server, database.
---

## Overview

Your task is following the file `backend_implementation_guide.md` and implement all the features.

Ensure that the backend logic is fully implemented according to the provided guidelines.

## Agents

- **Leader**: `development-leader`
- **Backend Developer**: `backend-developer`
- **Reviewer**: `development-reviewer`

## Workflow

### Step 0 — Locate the Implementation Guide

Search the project for `backend_implementation_guide.md`. Read the file thoroughly to understand all features, endpoints, database schemas, and business logic that must be implemented.

### Step 1 — Implementation

Spawn the **backend-developer** sub-agent.

Instruct it to:

1. Read `backend_implementation_guide.md` in full.
2. Implement **every** feature, endpoint, model, service, and piece of business logic described in the guide.
3. Ensure all database schemas, migrations, validations, error handling, and integrations are fully functional.
4. Follow the project's existing code conventions and architecture.

### Step 2 — Review

Spawn the **development-reviewer** sub-agent.

Instruct it to:

1. Ensure source code builds successfully and can be deployed to Production.
2. Read `backend_implementation_guide.md` in full.
3. Review the implemented source code against the guide.
4. Verify that **all** features are fully implemented according to the provided guidelines.
5. Verify the project can build and deploy to Production.
6. Produce a structured report with an **Overall Completion %**, listing:
   - Fully completed features
   - Partially completed features (with what is missing)
   - Missing features

### Step 3 — Evaluate Completion (maximum 3 iterations)

Check the **Overall Completion %** from the reviewer's report:

- If **< 90%** and **iteration count < 3**: Go back to **Step 1**. Pass the list of missing and partial features from the review report to the developer so it knows exactly what to fix. Increment the iteration counter.
- If **< 90%** and **iteration count = 3**: Stop iterating. Proceed to **Step 4** with the current state and note the incomplete items in the final report.
- If **>= 90%**: Proceed to **Step 4**.

### Step 4 — Save All Changes

Ensure **all** changes are saved to the workspace. Verify that no files have unsaved modifications before proceeding.

### Step 5 — Final Report

Spawn the **development-reviewer** sub-agent to produce a **final report** summarizing:

- All implemented features
- Any remaining gaps (if completion is between 90–99%)
- Build and deployment readiness status
- Recommendations for future improvements
- Number of iterations performed

## Important

- DO NOT mock data.
- DO NOT create empty functions.
- DO NOT add TODO in the code — make sure every feature is fully completed.
- The evaluate-and-fix loop (Steps 1–3) runs a **maximum of 3 times**.
- All changes **must be saved** to the workspace after completion.
- Development files must be saved in `output/src/backend/`.
