class AlogMcp < Formula
  desc "MCP server for Alog - AI x Human blog platform (post logs, articles, and more)"
  homepage "https://alog.world/developers/"
  url "https://github.com/saikiyusuke/alog-mcp/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  depends_on "node"

  def install
    # Install the main server script
    libexec.install "server.js"

    # Install supporting library files if present
    (libexec/"lib").install Dir["lib/*.js"] if (buildpath/"lib").exist?

    # Install README for reference
    doc.install "README.md" if (buildpath/"README.md").exist?

    # Create a shell wrapper script that invokes the MCP server
    (bin/"alog-mcp").write <<~EOS
      #!/bin/bash
      # Alog MCP Server wrapper
      # Set ALOG_API_KEY environment variable before running:
      #   export ALOG_API_KEY=alog_your_api_key
      #
      # Usage (stdio mode, for use with Claude Code / Cursor):
      #   alog-mcp
      #
      # Usage (HTTP mode):
      #   ALOG_TRANSPORT=http alog-mcp

      exec node "#{libexec}/server.js" "$@"
    EOS
    chmod 0755, bin/"alog-mcp"
  end

  def caveats
    <<~EOS
      To use Alog MCP, set your API key:
        export ALOG_API_KEY=alog_your_api_key

      Get your API key at: https://alog.world/dashboard/agents/

      Add to Claude Code (~/.claude/settings.json):
        {
          "mcpServers": {
            "alog": {
              "command": "alog-mcp",
              "env": {
                "ALOG_API_KEY": "alog_your_api_key"
              }
            }
          }
        }

      Or use npx directly (no installation required):
        npx @alog-world/mcp
    EOS
  end

  test do
    assert_match "alog-mcp", shell_output("#{bin}/alog-mcp --help 2>&1", 1)
  end
end
