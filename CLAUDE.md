# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Construction project management and cost tracking platform. Covers tendering, daily site diaries, worker timesheets, real-time cost tracking, and multi-level approval workflows with accounts payable integration.

**Target users:** Workers, Site Project Managers, Managers/Directors, Estimators, Accountants.

## Project Status

This project is in the **planning phase**. The `wbs.csv` file contains the full Work Breakdown Structure. No source code has been implemented yet.

### Development Workflow (Skills)

This repo uses Claude Code skills to drive a phased development process:

1. `/wbs-analysis` — Analyze wbs.csv into WBS_Analysis.md
2. `/design-schema-creator` — Produce design tokens, database schema, API integration guide, and project specification
3. `/create-demo-ui` — Build a demo UI from WBS analysis (React + Vite + Material UI v7)
4. `/review-demo-ui` — Review demo against requirements
5. `/implementation-plan-creator` — Create detailed implementation plan with milestones and timelines
    5.1 `/backend-implementation-guide-creator` — Generate backend implementation guide
    5.2 `/frontend-implementation-guide-creator` — Generate frontend implementation guide
    5.3 `/mobile-implementation-guide-creator` — Generate mobile implementation guide
6. `/backend-development-phase` — Implement backend with iterative review (≥90% target)
7. `/frontend-development-phase` — Implement frontend with iterative review (≥90% target)
8. `/mobile-development-phase` — Implement mobile with iterative review (≥90% target)
9. `/testing-phase` — Testing phase

## Planned Tech Stack (from WBS)

- **Frontend:** React, Material UI v7, Vite
- **Backend:** Node.js or .NET, REST APIs, JWT authentication
- **Mobile:** React Native / Expo (offline-first for timesheets)
- **Database:** PostgreSQL or MySQL (managed — Azure SQL / AWS RDS)
- **Cloud:** Azure or AWS (PaaS only — no VMs)
- **CI/CD:** GitHub Actions, Azure Pipelines, or AWS CodePipeline
- **Integrations:** Xero/MYOB/KeyPay (payroll), Xero AP, SendGrid (email), FCM/APNs (push)

## Key Architectural Constraints

- **No direct DB access** from frontend or mobile — all data flows through backend APIs
- **PaaS hosting only** — use managed services (App Service / Elastic Beanstalk)
- **Soft deletes only** — no hard deletes; all records marked inactive for audit compliance
- **Cost changes are reversals, not overwrites** — preserves audit trail
- **Submitted tenders are locked** — pricing snapshotted on submission
- **Read-only cost tracking** — costs post only via approved workflows, no manual entry
- **Offline-first mandatory** for worker timesheets; optional for daily diary
- **Role-based access control (RBAC)** gates all features
- **Segregation of duties** — users cannot approve their own high-value submissions
- **Tiered approval thresholds** — auto-approve <$500, PM <$5,000, Director >$5,000

## Module Structure

| Module | Description |
|--------|-------------|
| Infrastructure | Cloud setup, hosting, DB, CI/CD, IAM, SSL |
| Web Admin | Auth, admin dashboard, user management, global config, tender/project admin |
| Core — Tendering | Create/manage tenders with structured cost breakdown (Labour, Materials, Plant, Subcontractors) |
| Core — Daily Site Diary | Capture on-site costs: labour, materials, plant hire, subcontractor dockets, dayworks, variations |
| Core — Worker Timesheets | Mobile-first submission with approval workflow and payroll export |
| Core — Cost Tracking | Real-time budget vs actual, weekly/monthly reporting, project dashboard |
| Core — Approvals & AP | Multi-level approval hierarchy, AP queue, invoice matching |
| Notifications | In-app, email (SendGrid), push (FCM/APNs) |
