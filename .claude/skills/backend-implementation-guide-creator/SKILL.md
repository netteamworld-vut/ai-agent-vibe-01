---
name: backend-implementation-guide-creator
description: Analyze WBS_Analysis.md and create a comprehensive backend_implementation_guide.md with architecture, setup instructions, database schema, and feature specifications. Keywords: backend guide, implementation guide, backend architecture, API design, database schema.
---

## Step 1 — Locate the WBS Analysis file

Ask the user: **"What is the WBS Analysis file to use?"** (default: `WBS_Analysis.md`)

Wait for the user's answer before proceeding. Use the provided path, or `WBS_Analysis.md` if the user confirms the default.

## Step 2 — Gather project configuration

Read `WBS_Analysis.md` in full. Check whether the following information is already present in the document. **Only ask the user for items that are missing:**

| Setting | Default |
|---|---|
| Tech Stack | NodeJS with TypeScript |
| User Roles | Admin, Manager, User |
| Database | PostgreSQL + Prisma, Redis |
| Infrastructure | Docker + AWS API |
| Documentation | Swagger |
| Code Quality | ESLint, Prettier |

If all settings are covered in `WBS_Analysis.md`, proceed without asking.

## Step 3 — Extract requirements from WBS Analysis

From `WBS_Analysis.md`, extract:

- All **modules / epics** and their hierarchy
- All **features** and **sub-features** under each module
- All **API endpoints** implied by the features and screens
- All **user roles** and their permission scope
- All **data entities** (forms, lists, records, relationships)
- All **non-functional requirements** (performance, security, scalability, etc.)

## Step 4 — Create `backend_implementation_guide.md`

Write a comprehensive `backend_implementation_guide.md` document with the sections below. Apply all constraints listed in Step 5.

### 4.1 — Project Overview

- Project name and description
- Selected tech stack, database, infrastructure, documentation, and code quality tools
- High-level architecture summary

### 4.2 — Project Setup Guide

- Step-by-step environment setup instructions (no code samples)
- Required tools, runtimes, and their versions
- Environment variables and configuration files needed
- How to run the project locally, run migrations, and seed data

### 4.3 — Project Structure

- Recommended folder and file structure
- Purpose of each top-level directory and key files
- Naming conventions for files, folders, and modules

### 4.4 — Architecture & Design

- High-level system design and module interactions
- Request/response flow through the application layers
- Middleware pipeline description
- Authentication and authorization strategy
- Error handling strategy

### 4.5 — Database Schema

- Complete schema for all data entities
- Field definitions: name, type, constraints (required, unique, default, etc.)
- Relationships between entities (one-to-one, one-to-many, many-to-many)
- Indexes and their purpose
- Soft delete and audit fields where applicable

### 4.6 — API Response Format

All modules must use the following consistent response format:

**Single response:**
```json
{
  "data": {},
  "message": "string",
  "error": "errorCode",
  "pagination": {}
}
```

**Paginated response:**
```json
{
  "data": [],
  "message": "string",
  "error": "errorCode",
  "pagination": {
    "total": 0,
    "page": 1,
    "itemPerPage": 10
  }
}
```

### 4.7 — User Roles & Permissions

- Define each role and its access scope
- Map roles to features and API endpoints they can access
- Describe role hierarchy and inheritance if applicable

### 4.8 — Feature Specifications

For **each feature**, document:

- Feature name and description
- Module it belongs to
- User roles that can access it
- API endpoints (method, path, purpose)
- Request and response field definitions
- Form field definitions (name, type, validation rules, required/optional)
- Business rules and validation logic
- Expected state changes

### 4.9 — Non-Functional Requirements

- Performance targets
- Security requirements
- Scalability considerations
- Logging and monitoring strategy

## Step 5 — Constraints

- **No code samples** — focus exclusively on clear, structured, and actionable documentation for developers. Describe what to build, not how to code it.
- **Focus areas** — prioritize Architecture & Design, Setup Instructions, and Database Schema.
- **Completeness** — every module and feature from `WBS_Analysis.md` must appear; nothing may be omitted or summarized away.
- **Structured hierarchy** — preserve the module → feature → sub-feature tree from the source analysis.
- **Field definitions** — include field definitions for all forms and data models (name, type, constraints).
- **Consistent response format** — enforce the single/paginated response format defined in Section 4.6 across all endpoint specifications.
- **No assumptions** — do not add features, endpoints, or entities not present in `WBS_Analysis.md`; flag ambiguities as open questions.
- **Format** — use Markdown with clear headings (`##`, `###`, `####`), tables where appropriate, and bullet lists for details.
- **Summary section** — end with a summary table showing total count of modules, features, API endpoints, data entities, and user roles.
