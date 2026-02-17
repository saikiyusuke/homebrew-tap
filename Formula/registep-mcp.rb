class RegistepMcp < Formula
  desc "MCP server for Registep - AI-powered POS sales analytics (67 tools)"
  homepage "https://registep.jp"
  url "https://github.com/saikiyusuke/registep-mcp/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args(prefix: false)

    libexec.install "dist"
    libexec.install "package.json"

    (bin/"registep-mcp").write <<~EOS
      #!/bin/bash
      # Registep MCP Server wrapper
      # Set REGISTEP_API_KEY environment variable before running:
      #   export REGISTEP_API_KEY=reg_your_api_key
      #
      # Usage (stdio mode, for use with Claude Code / Cursor):
      #   registep-mcp

      exec node "#{libexec}/dist/index.js" "$@"
    EOS
    chmod 0755, bin/"registep-mcp"
  end

  def caveats
    <<~EOS
      To use Registep MCP, set your API key:
        export REGISTEP_API_KEY=reg_your_api_key

      Add to Claude Code (~/.claude/settings.json):
        {
          "mcpServers": {
            "registep": {
              "command": "registep-mcp",
              "env": {
                "REGISTEP_API_KEY": "reg_your_api_key"
              }
            }
          }
        }

      Or use npx directly (no installation required):
        npx @registep/mcp
    EOS
  end

  test do
    assert_match "registep", shell_output("#{bin}/registep-mcp --help 2>&1", 1)
  end
end
