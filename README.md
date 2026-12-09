# thoughtpunch/homebrew-tap

Official Homebrew tap for `@thoughtpunch` open-source CLI and MCP tools.

## Install

```bash
brew tap thoughtpunch/tap
brew install solar-monitor
```

Or in a single command:

```bash
brew install thoughtpunch/tap/solar-monitor
```

## Available Formulas

| Formula | Description | Source |
|---|---|---|
| `solar-monitor` | Universal home solar & battery monitoring CLI (`solar-monitor`) and MCP server (`solar-monitor-mcp`) | [thoughtpunch/solar-monitor](https://github.com/thoughtpunch/solar-monitor) |

## Verify Installation

```bash
solar-monitor --version
solar-monitor status --adapter demo
solar-monitor mcp-config --client all
```
