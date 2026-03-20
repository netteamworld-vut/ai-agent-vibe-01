# Claude Multi-Agent Project Generator

## Overview

This is a multi-agent project generation system that runs entirely within Claude Code.
It generates full-stack projects (Backend + Frontend + optional Mobile) from WBS (Work Breakdown Structure) CSV files.


### Development Workflow (Skills)

This repo uses Claude Code skills to drive a phased development process:

1. `/wbs-analysis` — Analyze wbs.csv into WBS_Analysis.md
3. `/create-demo-ui` — Build a demo UI from WBS analysis (React + Vite + Material UI v7)
4. `/review-demo-ui` — Review demo against requirements
5. `/implementation-planning-phase` — Create detailed implementation plan with milestones and timelines
    5.1 `/design-schema-creator` — Produce design tokens, database schema, API integration guide, and project specification
    5.2 `/backend-implementation-guide-creator` — Generate backend implementation guide
    5.3 `/frontend-implementation-guide-creator` — Generate frontend implementation guide
    5.4 `/mobile-implementation-guide-creator` — Generate mobile implementation guide
    5.5 `/testing-case-creator` — Generate testing cases and plan
6. `/backend-development-phase` — Implement backend with iterative review (≥90% target)
7. `/frontend-development-phase` — Implement frontend with iterative review (≥90% target)
8. `/mobile-development-phase` — Implement mobile with iterative review (≥90% target)
9. `/testing-phase` — Testing phase with iterative review (≥90% target)

## Key Architectural Constraints

- **No direct DB access** from frontend or mobile — all data flows through backend APIs
- **PaaS hosting only** — use managed services (App Service / Elastic Beanstalk)
- **Soft deletes only** — no hard deletes; all records marked inactive for audit compliance
- **Cost changes are reversals, not overwrites** — preserves audit trail
- **Submitted tenders are locked** — pricing snapshotted on submission
- **Read-only cost tracking** — costs post only via approved workflows, no manual entry
- **Offline-first mandatory** for worker timesheets; optional for daily diary


## Constraints & Considerations

- **Scalability:** Design for 100+ concurrent users, 10k+ cost records
- **Security:** RBAC, data encryption at rest/in transit, audit logging
- **Usability:** Mobile-first for workers, intuitive UI for PMs/Directors
- **Integration:** Seamless integration with Xero/MYOB/KeyPay for payroll and AP
- **Compliance:** Soft deletes, audit trails, segregation of duties for approvals
- **Performance:** Fast load times for cost tracking dashboard, efficient API design
- **Maintainability:** Modular architecture, clear documentation, CI/CD for automated testing and deployment
- **Cost-effectiveness:** Use managed services to minimize operational overhead, optimize database queries for cost efficiency

## Working Rules

- Each phase delegates to a **subagent** defined in `.claude/agents/`. Between phases, present results to the user for **Human-in-the-Loop (HITL) approval** before proceeding.
- All generated files must be saved in `/output` folder within the appropriate directories with clear naming conventions. 
    - For example, WBS analysis should be saved as `output/WBS_Analysis.md`. Demo UI code should be saved in `output/demo-ui/` directory.
- Each phase should produce a **comprehensive report** summarizing the work done, decisions made, and next steps.
- To run in parallel, you MUST invoke all applicable generator subagents in the **same response** as simultaneous Agent tool calls. Do NOT wait for one to finish before starting the next. Claude Code will execute them concurrently and wait for all to complete before your next response.
- Always include a **summary of results** at the end of each phase, highlighting key outcomes and any issues encountered.
- For implementation phases, aim for **≥90% completion** before moving to the next phase. Use iterative development and review to ensure quality and alignment with requirements.
- For testing phase, generate comprehensive test cases covering all critical paths, edge cases, and integration points. Aim for **≥90% test coverage** before finalizing.
- Maximum iterations per phase: 5. If after 5 iterations the target is not met, escalate to user for guidance on next steps.