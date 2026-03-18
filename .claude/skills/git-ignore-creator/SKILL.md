name: git-ignore-creator
description: "WORKFLOW SKILL — Ask the user for their tech stack and any custom ignore requirements, then create or update a `.gitignore` file using recommended standards for the detected stack. USE FOR: generating `.gitignore`, updating ignore rules, combining Node/Python/.NET/Java/etc. ignore patterns, handling editor/build/cache/log/env exclusions, and tailoring ignores to team preferences. KEYWORDS: gitignore, .gitignore, ignore file, tech stack, node_modules, dist, build, logs, env, Python, Node.js, React, Vite, .NET, Java, Go."
---



# Workflow Skill: Create or Update `.gitignore`

Use this skill when the user wants a `.gitignore` file created, improved, merged, or reviewed for a specific project.

## What this skill produces

- A `.gitignore` file that matches the user's tech stack.
- Recommended ignore entries for source control hygiene based on common standards for that stack.
- Any extra ignore rules explicitly requested by the user.
- A short summary of what was added and any noteworthy decisions.

## Use this skill when

- The user asks to create a `.gitignore`.
- The user asks to update or fix ignore rules.
- The user mentions a tech stack and wants recommended Git ignore patterns.
- The project mixes multiple ecosystems and needs a combined `.gitignore`.
- The user wants custom exclusions for generated files, secrets, caches, uploads, logs, or editor artifacts.

## Mandatory two-step workflow

### Step 1 — Ask first

Before creating or editing `.gitignore`, ask the user for:

1. Their tech stack and major tools/frameworks.
	- Examples: Node.js, React, Vite, Python, Django, .NET, Java, Gradle, Go, Rust, Terraform, Docker, VS Code, JetBrains.
2. Any special ignore requirements.
	- Examples: generated reports, local uploads, temp folders, machine-specific config files, test artifacts, coverage output, lock files, or whether `.env` should be ignored.

If the user already provided some of this information, confirm only the missing parts instead of asking everything again.

### Step 2 — Create the `.gitignore`

After the user answers, create or update the `.gitignore` so it:

1. Matches the user's stated stack and tools.
2. Follows recommended ecosystem standards.
3. Includes the user's custom ignore requirements.
4. Avoids ignoring source files or important shared configuration unless the user explicitly asks for that behavior.

## Decision rules

### If a `.gitignore` already exists

- Read it first.
- Preserve valid project-specific rules already present.
- Merge new rules without duplicating entries unnecessarily.
- Keep the file organized by sections when practical.

### If the user gives an incomplete stack

- Ask a short follow-up question focused on the missing ecosystem or tooling.
- If still unclear, use only the technologies the user confirmed rather than guessing broadly.

### If the repository clearly contains multiple stacks

- Combine the relevant ignore sections for all confirmed stacks.
- Prefer one clean root `.gitignore` unless the user specifically wants nested ignore files.

### If the user mentions secrets or environment files

- Ignore secret-bearing local files such as `.env` or equivalent local environment variants unless the user explicitly wants them tracked.
- Do not ignore sample files meant for sharing, such as `.env.example`, unless the user requests it.

### If the user asks to ignore something risky

- Call out risks before proceeding.
- Examples: ignoring lock files, shared config, migration files, or other files typically meant to be versioned.

## Quality bar

The resulting `.gitignore` should:

- be tailored to the user's actual stack
- include standard cache/build/log/editor exclusions for that stack
- include user-specific custom rules
- avoid duplicate or contradictory entries
- avoid ignoring important tracked project assets by mistake
- remain readable and easy to maintain

## Recommended execution pattern

1. Ask the user for their tech stack and custom ignore requirements.
2. Inspect the repository structure if helpful, but do not skip the user question.
3. Read any existing `.gitignore` before editing.
4. Create or update `.gitignore` with standards-aligned rules for the confirmed stack.
5. Summarize what was added, preserved, or intentionally omitted.

## Completion checklist

- The user was asked for tech stack and special ignore requirements first.
- The generated `.gitignore` reflects confirmed technologies.
- Existing valid rules were preserved if a `.gitignore` already existed.
- Custom user requirements were incorporated.
- Potentially risky ignore choices were called out when relevant.
- The final file is organized and free of obvious duplication.

## Example prompts

- "Create a `.gitignore` for my React + Vite app, and also ignore local screenshots and coverage output."
- "Update the `.gitignore` for this repo after asking me which stacks and tools I use."
- "Make a combined `.gitignore` for a Node.js frontend and a .NET backend."
- "Review my current `.gitignore`, keep the good parts, and add recommended rules for Python and VS Code."