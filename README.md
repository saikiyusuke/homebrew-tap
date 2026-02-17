# Homebrew Tap for ASI inc. MCP Servers

This repository contains Homebrew Formulas for MCP (Model Context Protocol) servers developed by ASI inc.

## Installation

```bash
brew tap saikiyusuke/tap
```

## Available Formulas

| Formula | Description | npm |
|---------|-------------|-----|
| `sparksheets-mcp` | MCP server for SparkSheets | `@sparksheets/mcp` |
| `claudecodenavi-mcp` | MCP server for ClaudeCodeNavi | `@claudecodenavi/mcp` |
| `registep-mcp` | MCP server for Registep | `@registep/mcp` |
| `alog-mcp` | MCP server for Alog | `@alog-world/mcp` |

## Usage

```bash
# Install a specific MCP server
brew install saikiyusuke/tap/sparksheets-mcp

# Run it (stdio mode for Claude Code / Cursor)
sparksheets-mcp

# Or use npx directly (no installation required)
npx @sparksheets/mcp
```

## Links

- [SparkSheets](https://sparksheets.ai)
- [ClaudeCodeNavi](https://claudecodenavi.jp)
- [Registep](https://registep.jp)
- [Alog](https://alog.world)
