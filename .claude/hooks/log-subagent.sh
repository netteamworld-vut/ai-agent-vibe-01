#!/bin/bash
# SubagentStop hook: Logs when each subagent completes for pipeline tracking.

INPUT=$(cat)
AGENT_TYPE=$(echo "$INPUT" | jq -r '.agent_type // "unknown"')

SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
mkdir -p "$SCRIPT_DIR/output/docs"

TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
echo "$TIMESTAMP | SubagentStop | $AGENT_TYPE" >> "$SCRIPT_DIR/output/docs/pipeline.log"

exit 0
