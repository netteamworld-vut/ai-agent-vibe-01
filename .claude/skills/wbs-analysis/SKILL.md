---
name: wbs-analysis
description: Analyze `wbs.csv` and create a comprehensive document named `WBS_Analysis.md` as a Senior Business Analyst.
---

## Agents

Recommended agents to use for this skill: business-analyst

## Step 1 — Identify the WBS file

Ask the user: **"What is the WBS file to analyze?"** (default: `wbs.csv`)

Wait for the user's answer before proceeding. Use the provided path, or `wbs.csv` if the user confirms the default.

## Step 2 — Analyze the WBS file

Read the file in full and extract:

- All **modules / epics** and their hierarchy
- All **features** and **sub-features** under each module
- All **screens / pages** and the user flows they support
- All **user roles** mentioned and their access scope
- All **data entities** referenced (forms, lists, records, etc.)
- Any **non-functional requirements** (performance, security, responsiveness, etc.)

## Step 3 — Create `WBS_Analysis.md`

Write a comprehensive `WBS_Analysis.md` document. Apply the following constraints:

### Constraints

- **Completeness** — every item in the WBS must appear in the analysis; nothing may be omitted or summarised away.
- **Structured hierarchy** — preserve the module → feature → sub-feature tree from the source WBS; do not flatten it.
- **Screen inventory** — include a dedicated section listing every screen/page with its purpose, key UI elements, and the user role(s) that access it.
- **Feature detail** — for each feature, describe: what it does, the user interaction, and the expected output or state change.
- **User roles & permissions** — include a section mapping each role to the features/screens they can access.
- **Data entities** — include a section listing all data entities, their key fields, and which screens use them.
- **Non-functional requirements** — include a section capturing performance, security, responsiveness, and any other NFRs found in the WBS.
- **No assumptions** — do not add features or screens not present in the WBS; flag ambiguities as open questions instead.
- **Format** — use Markdown with clear headings (`##`, `###`), tables where appropriate, and bullet lists for feature details.
- **Summary section** — end with a summary table showing total count of modules, features, screens, and user roles.
