---
name: review-demo-ui
description: "Review the frontend demo codebase against WBS_Analysis.md and wbs.csv requirements. Reports completion percentage and lists all missing features."
---

## Step 1 — Identify the source code folder

Ask the user: **"What is the source code folder of the demo UI?"** (default: `/frontend`)

Wait for the user's answer before proceeding. If the user confirms the default or provides a path, use that folder for all subsequent steps.

## Step 2 — Verify the project builds

Inside the specified folder, run:

```bash
npm install && npm run build
```

- If the build **succeeds**, note it and continue.
- If the build **fails**, report the error output and stop — do not continue the review until the build passes.

## Step 3 — Read the requirements

Read both `WBS_Analysis.md` and `wbs.csv` in full to extract:

- Every **screen / page** defined
- Every **feature** and **user flow** described
- Every **UI component or section** called out (tables, forms, dashboards, dialogs, etc.)

Produce an internal flat list of all requirements before reviewing code.

## Step 4 — Review the codebase

Scan the source code folder to determine which requirements are:

- **Implemented** — feature/screen exists and is functional with mock data
- **Partially implemented** — feature/screen exists but is incomplete, empty, or missing key interactions
- **Missing** — feature/screen is not present at all

## Step 5 — Generate the report

Output a structured report in this format:

---

### Build Status
`PASS` or `FAIL` (include error summary if FAIL)

### Feature Coverage

| # | Feature / Screen | Status | Notes |
|---|-----------------|--------|-------|
| 1 | ... | ✅ Implemented / ⚠️ Partial / ❌ Missing | ... |

### Missing Features
List every ❌ Missing and ⚠️ Partial item with a short description of what is absent.

### Completion Summary

| Category | Count | % of Total |
|----------|-------|-----------|
| ✅ Implemented | X | XX% |
| ⚠️ Partially Implemented | X | XX% |
| ❌ Missing | X | XX% |
| **Total** | **N** | **100%** |

**Overall Completion: XX%**
*(Partial features count as 50% each toward the total score)*

---
