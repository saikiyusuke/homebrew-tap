class SparksheetsMcp < Formula
  desc "MCP server for SparkSheets - AI-powered document platform integration"
  homepage "https://sparksheets.ai"
  url "https://github.com/saikiyusuke/sparksheets-mcp/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "server.js"
    (libexec/"lib").install Dir["lib/*.js"] if (buildpath/"lib").exist?
    (libexec/"tools").install Dir["tools/*.js"] if (buildpath/"tools").exist?
    doc.install "README.md" if (buildpath/"README.md").exist?

    (bin/"sparksheets-mcp").write <<~EOS
      #!/bin/bash
      # SparkSheets MCP Server wrapper
      # Set SPARKSHEETS_API_KEY environment variable before running:
      #   export SPARKSHEETS_API_KEY=your_api_key
      #
      # Usage (stdio mode, for use with Claude Code / Cursor):
      #   sparksheets-mcp

      exec node "#{libexec}/server.js" "$@"
    EOS
    chmod 0755, bin/"sparksheets-mcp"
  end

  def caveats
    <<~EOS
      To use SparkSheets MCP, set your API key:
        export SPARKSHEETS_API_KEY=your_api_key

      Get your API key at: https://sparksheets.ai

      Add to Claude Code (~/.claude/settings.json):
        {
          "mcpServers": {
            "sparksheets": {
              "command": "sparksheets-mcp",
              "env": {
                "SPARKSHEETS_API_KEY": "your_api_key"
              }
            }
          }
        }

      Or use npx directly (no installation required):
        npx @sparksheets/mcp
    EOS
  end

  test do
    assert_match "sparksheets", shell_output("#{bin}/sparksheets-mcp --help 2>&1", 1)
  end
end
