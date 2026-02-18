#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Ensure Node.js / npx is available for the Trello MCP server
if ! command -v npx &> /dev/null; then
  echo "npx not found. Please ensure Node.js is installed." >&2
  exit 1
fi

# Pre-warm the Trello MCP server package so it's cached for the session
npx --yes @delorenj/mcp-server-trello --help &>/dev/null || true
