---
name: development-phase
description: Orchestrates all development phases in parallel — launches backend, frontend, and mobile (if available) simultaneously, each following their implementation guide from output/docs, with iterative review until >=90% completion, then produces a combined final report. Keywords: development phase, full development, implement all, parallel development, backend frontend mobile.
---

# Development Phase

You are orchestrating the full development phase. Your goal is to launch backend, frontend, and mobile development **simultaneously in parallel**, following the implementation guides located in `output/docs/`.

## Agents

- **development-leader**: Coordinates the overall development lifecycle.
- **backend-developer**: Implements backend features.
- **frontend-developer**: Implements frontend features.
- **mobile-developer**: Implements mobile features.
- **development-reviewer**: Reviews each implementation against its guide.

---

## Step 1 — Locate Implementation Guides

Check `output/docs/` for the following files:

| File | Required |
|------|----------|
| `backend_implementation_guide.md` | Yes |
| `frontend_implementation_guide.md` | Yes |
| `mobile_implementation_guide.md` | Optional |

- If `backend_implementation_guide.md` or `frontend_implementation_guide.md` is missing, **stop** and ask the user to run `/planning-phase` first.
- If `mobile_implementation_guide.md` is absent, proceed without the mobile phase and note it in the final report.

---

## Step 2 — Launch All Development Phases in Parallel

In a **single response**, spawn all applicable development sub-agents as **simultaneous parallel Agent tool calls**. Do NOT wait for one to finish before starting the next.

### Backend Sub-Agent

Invoke the **backend-development-phase** skill (or spawn a `backend-developer` agent) with the following instructions:

1. Read `output/docs/backend_implementation_guide.md` in full.
2. Implement **every** feature, endpoint, model, service, and piece of business logic described in the guide.
3. Ensure all database schemas, migrations, validations, error handling, and integrations are fully functional.
4. Follow the project's existing code conventions and architecture.
5. Save all output to `output/src/backend/`.

### Frontend Sub-Agent

Invoke the **frontend-developement-phase** skill (or spawn a `frontend-developer` agent) with the following instructions:

1. Read `output/docs/frontend_implementation_guide.md` in full.
2. Implement **every** feature, page, component, route, form, and piece of UI logic described in the guide.
3. Ensure all state management, API integrations, validations, error handling, and responsive layouts are fully functional.
4. Follow the project's existing code conventions and architecture.
5. Save all output to `output/src/frontend/`.

### Mobile Sub-Agent *(only if `mobile_implementation_guide.md` exists)*

Invoke the **mobile-development-phase** skill (or spawn a `mobile-developer` agent) with the following instructions:

1. Read `output/docs/mobile_implementation_guide.md` in full.
2. Implement **every** feature, screen, component, navigation flow, and piece of app logic described in the guide.
3. Ensure all state management, API integrations, validations, error handling, offline support, and device API integrations are fully functional.
4. Follow the project's existing code conventions and architecture.
5. Save all output to `output/src/mobile/`.

---

## Step 3 — Review Each Implementation

After all parallel agents complete, spawn the **development-reviewer** agent **once per layer** (these can also run in parallel):

For each layer, instruct the reviewer to:

1. Read the corresponding `output/docs/*_implementation_guide.md` in full.
2. Review the implemented source code against the guide.
3. Verify **all** features are fully implemented.
4. Verify the project can build and deploy to Production.
5. Produce a structured report with an **Overall Completion %**, listing:
   - Fully completed features
   - Partially completed features (with what is missing)
   - Missing features

---

## Step 4 — Evaluate & Iterate (maximum 3 iterations per layer)

For each layer independently, check the **Overall Completion %**:

- If **< 90%** and **iteration count < 3**: Re-spawn the developer agent for that layer with the list of missing/partial features. Increment iteration counter.
- If **< 90%** and **iteration count = 3**: Stop iterating for that layer. Note incomplete items in the final report.
- If **>= 90%**: Mark the layer as complete.

Layers iterate **independently** — a completed layer does not wait for others.

---

## Step 5 — Save All Changes

Ensure **all** changes across backend, frontend, and mobile are saved to the workspace before proceeding.

---

## Step 6 — Final Combined Report

Produce a final report saved to `output/docs/Development_Phase_Report.md` containing:

- **Summary**: Overall outcome of the development phase
- **Backend Status**: Completion %, implemented features, gaps (if any), iterations performed
- **Frontend Status**: Completion %, implemented features, gaps (if any), iterations performed
- **Mobile Status**: Completion %, implemented features, gaps (if any), iterations performed *(or "Not applicable" if guide was absent)*
- **Build & Deployment Readiness**: Readiness status for each layer
- **Risks & Gaps**: Any items below 90% or unresolved issues
- **Next Steps**: Recommended actions (e.g., proceed to testing phase)

Present the final report to the user for **HITL approval** before marking the development phase as complete.

---

## Rules

- **Parallel execution is mandatory**: All three development phases MUST be launched in the same response as simultaneous Agent tool calls.
- **Implementation guides source**: Always read guides from `output/docs/`, not from any other location.
- **DO NOT mock data.**
- **DO NOT create empty functions.**
- **DO NOT add TODO in the code** — every feature must be fully completed.
- **Maximum 3 iterations** per layer. Escalate to user if target cannot be met.
- **All changes must be saved** to the workspace after completion.
- Output directories: `output/src/backend/`, `output/src/frontend/`, `output/src/mobile/`.
