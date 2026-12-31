# thoughtpunch/homebrew-tap

Official Homebrew tap for `@thoughtpunch` open-source CLI and MCP tools.

## Install

```bash
brew tap thoughtpunch/tap
brew install solar-monitor
```

Or in a single command:

```bash
brew install thoughtpunch/tap/kill-claude
brew install thoughtpunch/tap/murmurs
brew install thoughtpunch/tap/postscanmail
brew install thoughtpunch/tap/solar-monitor
```

## Available Formulas

| Formula | Description | Source |
|---|---|---|
| `kill-claude` | Python library, CLI & Textual TUI to migrate Claude/Anthropic configs to `AGENTS.md` and enforce CI/hook bans | [thoughtpunch/kill-claude](https://github.com/thoughtpunch/kill-claude) |
| `murmurs` | Read-only macOS CLI and MCP server for Apple Voice Memos and on-device transcripts | [thoughtpunch/murmurs](https://github.com/thoughtpunch/murmurs) |
| `postscanmail` | Unofficial CLI (`psm`), local OCR archive, and MCP server (`postscanmail-mcp`) for PostScan Mail | [thoughtpunch/postscanmail-mcp](https://github.com/thoughtpunch/postscanmail-mcp) |
| `solar-monitor` | Universal home solar & battery monitoring CLI (`solar-monitor`) and MCP server (`solar-monitor-mcp`) | [thoughtpunch/solar-monitor](https://github.com/thoughtpunch/solar-monitor) |

## Verify Installation

```bash
solar-monitor --version
solar-monitor status --adapter demo
solar-monitor mcp-config --client all
```
