#!/bin/bash
# PostToolUse hook: Logs every file written/edited under output/ to a manifest.
# This creates output/docs/generated-files.log for tracking what was generated.

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // empty')
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

# Only track Write and Edit on output/ files
if [ "$TOOL_NAME" != "Write" ] && [ "$TOOL_NAME" != "Edit" ]; then
  exit 0
fi

if ! echo "$FILE_PATH" | grep -qE '(^|/)output/' ; then
  exit 0
fi

# Ensure docs directory exists
SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
mkdir -p "$SCRIPT_DIR/output/docs"

# Append to manifest with timestamp
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
echo "$TIMESTAMP | $TOOL_NAME | $FILE_PATH" >> "$SCRIPT_DIR/output/docs/generated-files.log"

exit 0
