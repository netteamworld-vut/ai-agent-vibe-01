---
name: mobile-development-phase
description: Orchestrates the full mobile development lifecycle — implements all features from the mobile implementation guide, reviews against requirements, iterates until >=90% completion, then produces a final report. Keywords: mobile, mobile phase, implement mobile, mobile development, React Native, Expo, app, screens, navigation.
---

## Overview

Your task is following the file `mobile_implementation_guide.md` and implement all the features.

Ensure that the mobile logic is fully implemented according to the provided guidelines.

## Agents

- **Leader**: `development-leader`
- **Mobile Developer**: `mobile-developer`
- **Reviewer**: `development-reviewer`

## Workflow

### Step 0 — Locate the Implementation Guide

Search the project for `mobile_implementation_guide.md`. Read the file thoroughly to understand all features, screens, components, navigation, and app logic that must be implemented.

### Step 1 — Implementation

Spawn the **mobile-developer** sub-agent.

Instruct it to:

1. Read `mobile_implementation_guide.md` in full.
2. Implement **every** feature, screen, component, navigation flow, and piece of app logic described in the guide.
3. Ensure all state management, API integrations, validations, error handling, offline support, and device API integrations are fully functional.
4. Follow the project's existing code conventions and architecture.

### Step 2 — Review

Spawn the **development-reviewer** sub-agent.

Instruct it to:

1. Read `mobile_implementation_guide.md` in full.
2. Review the implemented source code against the guide.
3. Verify that **all** features are fully implemented according to the provided guidelines.
4. Verify the project can build and deploy to Production.
5. Produce a structured report with an **Overall Completion %**, listing:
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
- Development files must be saved in `output/src/moile`.