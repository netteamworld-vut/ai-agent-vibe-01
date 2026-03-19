#!/bin/bash
# PreToolUse hook: Prevents writing files outside the output/ directory during generation.
# This guards against subagents accidentally writing to the template source files.

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Only check Write and Edit tools
if [ "$TOOL_NAME" != "Write" ] && [ "$TOOL_NAME" != "Edit" ]; then
  exit 0
fi

# Allow if no file path (shouldn't happen)
if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# Allow writes to output/ directory
if echo "$FILE_PATH" | grep -qE '(^|/)output/' ; then
  exit 0
fi

# Allow writes to .claude/ directory (settings, hooks, etc.)
if echo "$FILE_PATH" | grep -qE '(^|/)\.claude/' ; then
  exit 0
fi

# Allow writes to common config files
if echo "$FILE_PATH" | grep -qE '(CLAUDE\.md|README\.md|\.gitignore)$' ; then
  exit 0
fi

# Block writes to template source files (agents, skills, wbs, hooks)
if echo "$FILE_PATH" | grep -qE '(^|/)(agents|skills|wbs|hooks)/' ; then
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "Cannot write to template source files during generation. Write to output/ instead."
    }
  }'
  exit 0
fi

# Allow everything else
exit 0
