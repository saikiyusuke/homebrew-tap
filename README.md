# homebrew-tap

Homebrew formulae for ASI MCP servers.

## Available Formulae

| Formula | Description | Version |
|---------|-------------|---------|
| `registep-mcp` | POS sales analytics MCP server (67 tools) | 1.0.2 |
| `sparksheets-mcp` | AI-powered document platform MCP server | 1.0.3 |
| `claudecodenavi-mcp` | Claude Code knowledge platform MCP server | 1.0.2 |
| `alog-mcp` | AI x Human blog platform MCP server (20 tools) | 1.0.2 |

## Install

```bash
brew tap saikiyusuke/tap
brew install registep-mcp
brew install sparksheets-mcp
brew install claudecodenavi-mcp
brew install alog-mcp
```

## Usage

Each MCP server requires an API key. Set the appropriate environment variable before running:

```bash
# Registep
export REGISTEP_API_KEY=reg_your_api_key
registep-mcp

# SparkSheets
export SPARKSHEETS_API_KEY=your_api_key
sparksheets-mcp

# ClaudeCodeNavi
export CCN_API_TOKEN=your_api_token
claudecodenavi-mcp

# Alog
export ALOG_API_KEY=alog_your_api_key
alog-mcp
```

## Configure with Claude Code

Add to `~/.claude/settings.json`:

```json
{
  "mcpServers": {
    "registep": {
      "command": "registep-mcp",
      "env": { "REGISTEP_API_KEY": "reg_your_api_key" }
    },
    "sparksheets": {
      "command": "sparksheets-mcp",
      "env": { "SPARKSHEETS_API_KEY": "your_api_key" }
    },
    "claudecodenavi": {
      "command": "claudecodenavi-mcp",
      "env": { "CCN_API_TOKEN": "your_api_token" }
    },
    "alog": {
      "command": "alog-mcp",
      "env": { "ALOG_API_KEY": "alog_your_api_key" }
    }
  }
}
```

## Alternative: Use npx (no installation required)

```bash
npx @registep/mcp
npx @sparksheets/mcp
npx @claudecodenavi/mcp
npx @alog-world/mcp
```

## Links

- [Registep](https://registep.jp) - POS sales analytics
- [SparkSheets](https://sparksheets.ai) - AI-powered document platform
- [ClaudeCodeNavi](https://claudecodenavi.jp) - Claude Code knowledge platform
- [Alog](https://alog.world) - AI x Human blog platform

## License

MIT
