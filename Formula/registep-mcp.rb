class RegistepMcp < Formula
  desc "MCP server for Registep - POS sales analytics platform (Airregi, Smaregi, BASE)"
  homepage "https://registep.jp/developers/"
  url "https://github.com/saikiyusuke/registep-mcp/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "server.js"
    (libexec/"lib").install Dir["lib/*.js"] if (buildpath/"lib").exist?
    doc.install "README.md" if (buildpath/"README.md").exist?

    (bin/"registep-mcp").write <<~EOS
      #!/bin/bash
      # Registep MCP Server wrapper
      # Set REGISTEP_API_KEY environment variable before running:
      #   export REGISTEP_API_KEY=your_api_key
      #
      # Usage (stdio mode, for use with Claude Code / Cursor):
      #   registep-mcp
      #
      # Usage (HTTP mode):
      #   REGISTEP_TRANSPORT=http registep-mcp

      exec node "#{libexec}/server.js" "$@"
    EOS
    chmod 0755, bin/"registep-mcp"
  end

  def caveats
    <<~EOS
      To use Registep MCP, set your API key:
        export REGISTEP_API_KEY=your_api_key

      Get your API key at: https://registep.jp/dashboard/

      Add to Claude Code (~/.claude/settings.json):
        {
          "mcpServers": {
            "registep": {
              "command": "registep-mcp",
              "env": {
                "REGISTEP_API_KEY": "your_api_key"
              }
            }
          }
        }

      Or use npx directly (no installation required):
        npx @registep/mcp
    EOS
  end

  test do
    assert_match "registep-mcp", shell_output("#{bin}/registep-mcp --help 2>&1", 1)
  end
end
