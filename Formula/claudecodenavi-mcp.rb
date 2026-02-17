class ClaudecodenaviMcp < Formula
  desc "MCP server for ClaudeCodeNavi - Claude Code community platform (snippets, prompts, services)"
  homepage "https://claudecodenavi.jp"
  url "https://github.com/saikiyusuke/claudecodenavi-mcp/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "server.js"
    (libexec/"lib").install Dir["lib/*.js"] if (buildpath/"lib").exist?
    doc.install "README.md" if (buildpath/"README.md").exist?

    (bin/"claudecodenavi-mcp").write <<~EOS
      #!/bin/bash
      # ClaudeCodeNavi MCP Server wrapper
      # Set CCN_API_TOKEN environment variable before running:
      #   export CCN_API_TOKEN=your_api_token
      #
      # Usage (stdio mode, for use with Claude Code / Cursor):
      #   claudecodenavi-mcp
      #
      # Usage (HTTP mode):
      #   CCN_TRANSPORT=http claudecodenavi-mcp

      exec node "#{libexec}/server.js" "$@"
    EOS
    chmod 0755, bin/"claudecodenavi-mcp"
  end

  def caveats
    <<~EOS
      To use ClaudeCodeNavi MCP, set your API token:
        export CCN_API_TOKEN=your_api_token

      Get your token at: https://claudecodenavi.jp

      Add to Claude Code (~/.claude/settings.json):
        {
          "mcpServers": {
            "claudecodenavi": {
              "command": "claudecodenavi-mcp",
              "env": {
                "CCN_API_TOKEN": "your_api_token"
              }
            }
          }
        }

      Or use npx directly (no installation required):
        npx @claudecodenavi/mcp
    EOS
  end

  test do
    assert_match "claudecodenavi-mcp", shell_output("#{bin}/claudecodenavi-mcp --help 2>&1", 1)
  end
end
