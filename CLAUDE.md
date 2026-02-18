# Claude Code Configuration

This repository stores Claude Code configuration, including MCP (Model Context Protocol) server definitions and session hooks.

## MCP Servers

### Trello (`@delorenj/mcp-server-trello`)

Provides Claude Code with access to Trello boards, lists, and cards.

**Configuration file:** `.mcp.json`

**Required environment variables (set before use):**
- `TRELLO_API_KEY` — Your Trello API key (get it from https://trello.com/power-ups/admin)
- `TRELLO_TOKEN` — Your Trello user token (generated after authorizing the API key)

> **Note:** Do not commit real API keys or tokens to this repository.

## Session Hooks

### SessionStart (`.claude/hooks/session-start.sh`)

Runs at the start of each remote Claude Code session to pre-warm the Trello MCP server package, ensuring it's cached and ready without delays during the session.

Only executes in remote environments (`CLAUDE_CODE_REMOTE=true`).

## Repository Structure

```
.
├── .claude/
│   ├── hooks/
│   │   └── session-start.sh   # SessionStart hook for web sessions
│   └── settings.json          # Claude Code hook registration
├── .mcp.json                  # MCP server definitions
└── CLAUDE.md                  # This file
```
