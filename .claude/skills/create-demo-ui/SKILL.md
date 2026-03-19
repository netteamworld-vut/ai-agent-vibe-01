---
name: create-demo-ui
description: "Skill for creating demo UIs from WBS_Analysis.md and wbs.csv using React.js, Vite, and Material UI v7."
---

Use `WBS_Analysis.md` and `wbs.csv` to understand all features, screens, and user flows, and implement the UI using React.js, Vite, and Material UI v7.

## Requirements

- Read `WBS_Analysis.md` and `wbs.csv` to understand all features, screens, and user flows before writing any code.
- Use **mock data** for all data — no real API calls or backend integration.
- Focus entirely on **UI and UX quality**: layout, spacing, typography, component hierarchy, and interaction feel.
- The UI must be **fully responsive** across desktop, tablet, and mobile breakpoints using MUI's responsive system (`sx`, `useMediaQuery`, `Grid`, `Stack`).
- The design must be **visually appealing without gradients** — use solid colors, elevation, and MUI's default or customized palette instead.

## Tech Stack

- **React.js** with functional components and hooks
- **Vite** as the build tool
- **Material UI v7** (`@mui/material`) for all UI components — no other UI libraries
- **React Router** for multi-screen navigation (if the WBS defines multiple screens)

## UI/UX Guidelines

- Use MUI's `ThemeProvider` and `createTheme` to define a consistent color palette and typography scale.
- No gradients anywhere — use flat solid colors, subtle shadows (`elevation`), and clean borders.
- Use MUI components natively: `AppBar`, `Drawer`, `Card`, `DataGrid`, `Dialog`, `Tabs`, `Stepper`, `Chip`, `Avatar`, `Tooltip`, etc. as appropriate to the features.
- Prioritize clean hierarchy: clear headings, readable body text, adequate whitespace.
- Navigation should work correctly across all defined screens/sections.
- Mobile layout must use bottom navigation or a hamburger drawer — never a horizontal navbar that overflows.
- All interactive elements (buttons, links, filters, forms) must be functional with mock data wired in.

## Deliverables

1. A working Vite + React project scaffolded and runnable with `npm install && npm run dev`.
2. All screens and flows described in `WBS_Analysis.md` and `wbs.csv` implemented with mock data.
3. Responsive layout verified at three breakpoints: mobile (≤600px), tablet (601–1024px), desktop (>1024px).
4. No placeholder "coming soon" screens — every section must have representative mock content.
