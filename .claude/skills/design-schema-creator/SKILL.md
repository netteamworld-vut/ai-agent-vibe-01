---
name: design-schema-creator
description: Read WBS, WBS_Analysis, and all implementation guides to produce four deliverables — design_tokens.md, database_schema.md, api_integration_guide.md, and project_specification.md. Keywords: design tokens, database schema, API integration, project specification, design system, color palette, typography, endpoints, maintenance.
---

## Step 1 — Locate source documents

Ask the user: **"Please confirm the paths for the following source files (press Enter to accept defaults):"**

| Document | Default path |
|---|---|
| WBS | `wbs.csv` |
| WBS Analysis | `WBS_Analysis.md` |
| Backend Implementation Guide | `backend_implementation_guide.md` |
| Frontend Implementation Guide | `frontend_implementation_guide.md` |
| Mobile Implementation Guide | `mobile_implementation_guide.md` |

Wait for the user's answer before proceeding. Use the provided paths, or the defaults if the user confirms.

## Step 2 — Read and extract from all source documents

Read every source file listed in Step 1 in full. Extract and cross-reference:

- All **modules / epics** and their hierarchy
- All **features** and **sub-features** under each module
- All **screens / pages** (web and mobile)
- All **user roles** and their permission scope
- All **data entities**, field definitions, and relationships
- All **API endpoints** (method, path, purpose, request/response fields)
- All **navigation flows** and screen transitions
- All **non-functional requirements**
- All **tech stack choices** across backend, frontend, and mobile

## Step 3 — Create `design_tokens.md`

Write a comprehensive design token file that serves as the single source of truth for UI design across web and mobile platforms. Include the following sections:

### 3.1 — Color Palette

- **Primary colors** — brand primary, secondary, and accent colors with hex, RGB, and HSL values
- **Semantic colors** — success, warning, error, info with their shades (light, main, dark, contrast text)
- **Neutral colors** — grey scale from 50 to 900
- **Background colors** — default, paper, elevated surfaces
- **Text colors** — primary, secondary, disabled, hint

### 3.2 — Typography

- **Font families** — primary (headings), secondary (body), monospace (code)
- **Font sizes** — scale from xs to 3xl with pixel and rem values
- **Font weights** — light, regular, medium, semi-bold, bold
- **Line heights** — tight, normal, relaxed
- **Letter spacing** — values for headings, body, and buttons

### 3.3 — Spacing & Layout

- **Spacing scale** — base unit and multipliers (4px base: 0, 0.5, 1, 2, 3, 4, 5, 6, 8, 10, 12, 16, 20, 24)
- **Border radius** — none, sm, md, lg, xl, full (pill)
- **Breakpoints** — xs, sm, md, lg, xl with pixel values
- **Container widths** — max widths per breakpoint
- **Grid** — column count, gutter widths

### 3.4 — Elevation & Shadows

- **Elevation levels** — 0 through 5 with box-shadow definitions
- **Neumorphism shadows** (for mobile) — outer shadow, inner shadow, pressed state

### 3.5 — Component Tokens

- **Button** — sizes (sm, md, lg), padding, border radius, font size per size
- **Input fields** — height, padding, border width, border color states (default, hover, focus, error)
- **Cards** — padding, border radius, elevation, gap between elements
- **Tables** — row height, header background, border color, cell padding
- **Modals / Dialogs** — max width, padding, overlay color and opacity
- **Navigation** — sidebar width, header height, mobile bottom bar height

### 3.6 — Animation & Motion

- **Duration** — instant, fast, normal, slow (in ms)
- **Easing** — ease-in, ease-out, ease-in-out curves
- **Transition properties** — default transition shorthand

### 3.7 — Icon & Asset Tokens

- **Icon sizes** — sm, md, lg with pixel values
- **Avatar sizes** — xs, sm, md, lg, xl

## Step 4 — Create `database_schema.md`

Write a comprehensive database schema document consolidating and refining the schema information from all source guides. Include the following sections:

### 4.1 — Overview

- Database engine and ORM (from backend guide)
- Schema conventions (naming, timestamps, soft delete)
- Migration strategy

### 4.2 — Entity-Relationship Summary

- High-level ER description listing all entities and their relationships
- Relationship types: one-to-one, one-to-many, many-to-many with junction tables

### 4.3 — Table Definitions

For **each data entity**, provide a table with:

| Column | Type | Constraints | Default | Description |
|---|---|---|---|---|
| id | UUID | PK, NOT NULL | auto-generated | Primary key |
| ... | ... | ... | ... | ... |

Include for every table:
- All fields with type, constraints (PK, FK, NOT NULL, UNIQUE), and defaults
- Foreign key references (format: `FK → table_name.column`)
- Audit fields: `created_at`, `updated_at`, `deleted_at` (soft delete)
- `created_by`, `updated_by` where applicable

### 4.4 — Indexes

| Table | Index Name | Columns | Type | Purpose |
|---|---|---|---|---|
| ... | ... | ... | UNIQUE / BTREE / GIN | ... |

### 4.5 — Enums & Constants

- All enum types used across tables with their allowed values
- Status fields and their state machine transitions

### 4.6 — Seed Data

- Default roles and permissions
- System configuration records
- Any initial data required for the application to function

### 4.7 — Summary

- Total count of tables, relationships, indexes, and enums

## Step 5 — Create `api_integration_guide.md`

Write a comprehensive API integration guide that frontend and mobile developers can use to integrate with the backend. Include the following sections:

### 5.1 — Base Configuration

- Base URL pattern (e.g., `{{API_BASE_URL}}/api/v1`)
- Authentication method (e.g., Bearer token in Authorization header)
- Common request headers
- Rate limiting details (if applicable)

### 5.2 — Authentication Endpoints

Document auth-related endpoints first (login, register, refresh, logout, etc.)

### 5.3 — API Endpoints by Module

For **each module**, list all endpoints. For **each endpoint**, provide:

| Field | Detail |
|---|---|
| **Endpoint** | `METHOD /path` |
| **Description** | What this endpoint does |
| **Auth Required** | Yes / No |
| **Roles Allowed** | List of roles |
| **Headers** | `Authorization: Bearer {{token}}`, `Content-Type: application/json` |
| **Path Params** | Parameter name, type, description |
| **Query Params** | Parameter name, type, required/optional, description, default |
| **Request Body** | Field name, type, required/optional, validation rules, description |
| **Success Response** | Status code + JSON body example using standard response format |
| **Error Responses** | Status code + error code + message for each error case |

### 5.4 — Standard Response Format

**Single resource:**
```json
{
  "data": {},
  "message": "string",
  "error": "errorCode",
  "pagination": null
}
```

**Paginated list:**
```json
{
  "data": [],
  "message": "string",
  "error": null,
  "pagination": {
    "total": 0,
    "page": 1,
    "itemPerPage": 10
  }
}
```

### 5.5 — Error Codes

| Error Code | HTTP Status | Description |
|---|---|---|
| UNAUTHORIZED | 401 | Missing or invalid token |
| FORBIDDEN | 403 | Insufficient permissions |
| NOT_FOUND | 404 | Resource not found |
| VALIDATION_ERROR | 422 | Request body validation failed |
| ... | ... | ... |

### 5.6 — Summary

- Total count of endpoints grouped by module and HTTP method

## Step 6 — Create `project_specification.md`

Write a comprehensive project specification that serves as the master reference for the maintenance phase. Include the following sections:

### 6.1 — Project Overview

- Project name, description, and business objectives
- Target users and use cases
- Tech stack summary (backend, frontend, mobile)

### 6.2 — Architecture Summary

- System architecture diagram description (components and their interactions)
- Backend architecture (layers, middleware pipeline, auth flow)
- Frontend architecture (component hierarchy, state management, routing)
- Mobile architecture (navigation structure, offline strategy)
- Infrastructure and deployment overview

### 6.3 — Module & Feature Registry

For **each module**, provide:

- Module name and purpose
- Features list with brief descriptions
- Associated screens (web and mobile)
- Associated API endpoints
- Associated database tables
- User roles with access

### 6.4 — Cross-Reference Matrix

| Feature | Backend Endpoints | Frontend Screens | Mobile Screens | DB Tables | Roles |
|---|---|---|---|---|---|
| ... | ... | ... | ... | ... | ... |

### 6.5 — User Roles & Permissions Matrix

| Permission / Feature | Admin | Manager | User |
|---|---|---|---|
| ... | Full | Read/Write | Read |

### 6.6 — Environment & Configuration

- Environment variables across all platforms (backend, frontend, mobile)
- Configuration files and their purpose
- Third-party service integrations and their configuration

### 6.7 — Non-Functional Requirements

- Performance targets (backend response times, frontend load times, mobile startup)
- Security requirements (authentication, authorization, data protection)
- Scalability considerations
- Accessibility requirements
- Device and browser compatibility

### 6.8 — Glossary

- Key terms and their definitions used throughout the project

### 6.9 — Summary

- Total counts: modules, features, API endpoints, screens (web), screens (mobile), database tables, user roles

## Step 7 — Constraints

- **No code samples** — all deliverables are documentation only. Describe values, structures, and specifications; do not include implementation code.
- **Consistency** — all four deliverables must be consistent with each other and with the source documents. Entity names, field names, endpoint paths, and role names must match across all files.
- **Completeness** — every module, feature, entity, and endpoint from the source documents must appear in the relevant deliverables. Nothing may be omitted or summarized away.
- **Source fidelity** — do not add features, endpoints, entities, or design elements not present in the source documents. Flag ambiguities as open questions.
- **Standard response format** — all API endpoint specifications must use the standard response format defined in Section 5.4.
- **Format** — use Markdown with clear headings (`##`, `###`, `####`), tables where appropriate, and bullet lists for details.
- **Deliverable order** — create files in this order: `design_tokens.md`, `database_schema.md`, `api_integration_guide.md`, `project_specification.md`.
