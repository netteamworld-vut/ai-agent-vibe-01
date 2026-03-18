---
name: fe-mui
description: "WORKFLOW SKILL — Build, refactor, and troubleshoot React UIs with Material UI (MUI). USE FOR: @mui/material setup, component selection, responsive layouts, sx prop, styled(), theme overrides, CSS theme variables/dark mode, TypeScript typing, Next.js integration, bundle-size optimization, and testing. KEYWORDS: Material UI, MUI, @mui/material, Emotion, ThemeProvider, createTheme, sx, styled, CSS variables, dark mode, Next.js, TypeScript, accessibility."
---



# Frontend Workflow: Material UI (MUI)

Use this skill when the user is building or modifying a React UI with Material UI and needs a practical, end-to-end implementation workflow.

## What this skill produces

- A concrete implementation plan for MUI UI work (new feature, refactor, or bugfix).
- Code decisions aligned with MUI best practices for styling, theming, and performance.
- A verification checklist covering accessibility, responsiveness, and correctness.

## Use this skill when

- The user mentions Material UI / MUI / `@mui/material` / Emotion.
- The task involves `sx`, `styled()`, theme customization, or design tokens.
- The user needs dark mode, CSS variables, or SSR-safe color-scheme handling.
- The project uses Next.js and needs MUI integration.
- The user asks about import performance, TypeScript typing, or component composition in MUI.
- Find instruction for component from `references/guide.md`.

## Documentation fetch requirement
- If the user asks for any MUI guide, how-to, best-practice, or reference-style help, always fetch `references/guide.md` first.
- Use that fetched content as the primary source for guidance before proposing implementation details.

## Inputs to collect before coding

1. Runtime and framework: React version, Vite/CRA/Next.js (App Router vs Pages Router).
2. Styling preference: Emotion (default) or styled-components.
3. Scope of customization:
	- One-off instance
	- Reusable custom component
	- Global theme override
	- Global CSS baseline override
4. TypeScript strictness and existing theme augmentation strategy.
5. Requirements for dark mode, SSR, localization, and accessibility.

## Decision guide (styling strategy)

Use the narrowest strategy that solves the requirement:

1. **One-off customization** → use `sx` on component instance.
2. **Reusable pattern** → create component with `styled()`.
3. **App-wide consistency** → use `createTheme({ components: ... })` with `defaultProps`, `styleOverrides`, and `variants`.
4. **Global HTML-level styling** → use `GlobalStyles` or `MuiCssBaseline.styleOverrides`.

## Step-by-step workflow

1. **Set up dependencies correctly**
	- Default install: `@mui/material`, `@emotion/react`, `@emotion/styled`.
	- Ensure `react` / `react-dom` peer dependencies are compatible.
	- If using React 18 or below, align `react-is` with your React version.

2. **Bootstrap app-level foundations**
	- Add responsive viewport meta.
	- Add `CssBaseline` and ensure default font strategy (Roboto or custom font).
	- Wrap app with `ThemeProvider`.

3. **Implement UI with component-first composition**
	- Prefer semantic and accessible MUI components.
	- For responsive layouts, use theme breakpoints via `sx` object syntax.
	- Use `Box`, `Stack`, `Grid` where layout utility is needed.

4. **Apply the right customization level**
	- `sx` for local styling and rapid iteration.
	- `styled()` for reusable components with dynamic props.
	- Theme-level `components` overrides for consistent app-wide behavior.
	- Avoid unstable hashed class selectors; target stable global slot/state classes only when needed.

5. **Handle theming and color schemes**
	- Centralize tokens in `createTheme` (`palette`, `typography`, `spacing`, `breakpoints`, etc.).
	- For modern dark mode and SSR experience, enable `cssVariables: true`.
	- Use `theme.vars` and `theme.applyStyles('dark', ...)` for dark styles.
	- Do not branch on `theme.palette.mode` in SSR-sensitive paths where flicker can occur.

6. **TypeScript correctness**
	- Prefer strict TS settings when possible.
	- Use module augmentation for custom theme tokens and custom variants/colors.
	- For CSS vars typing, include `@mui/material/themeCssVarsAugmentation`.
	- For `component` prop and wrapped components, use `forwardRef` and correct generic prop typing.

7. **Performance and import hygiene**
	- Prefer path imports (`@mui/material/Button`) over barrel imports (`@mui/material`) for faster dev startup/rebuilds.
	- Apply the same rule to icons (`@mui/icons-material/Delete` vs named import).
	- In Next.js 13.5+, leverage built-in import optimization.

8. **Framework integration checks (especially Next.js)**
	- Use the official MUI Next.js integration package and cache provider wrappers.
	- Ensure SSR styles land in `<head>`.
	- If enabling CSS layers or custom cache options, configure explicitly.
	- For App Router dark mode, place `InitColorSchemeScript` correctly and account for hydration warnings.

9. **Testing and validation**
	- Prefer user-centric tests (query by role/text), not MUI internals.
	- Verify keyboard accessibility and focus states.
	- Validate responsive behavior across breakpoints.
	- Verify no dark-mode SSR flicker.
	- Confirm no new TypeScript or lint errors.

## Completion checklist

- Dependencies and peer versions are valid.
- UI requirement is met with the narrowest maintainable customization strategy.
- Theme changes are centralized and typed.
- Imports follow performance-friendly path import pattern.
- Accessibility and responsive behavior are validated.
- Tests (or smoke checks) cover behavior from user perspective.

## Example prompts

- "Build a settings page with MUI using `Grid`, `Card`, and form controls, with responsive `sx` styling."
- "Refactor these repeated button styles into theme `components` overrides and variants."
- "Enable dark mode with MUI CSS theme variables and prevent SSR flicker in Next.js App Router."
- "Migrate barrel imports in this MUI codebase to path imports for better dev performance."
- "Create a reusable `styled()` MUI input with custom success/error visuals and strict TS types."