class Mcpproxy < Formula
  desc "Smart MCP Proxy - Intelligent tool discovery and proxying for MCP servers"
  homepage "https://github.com/smart-mcp-proxy/mcpproxy-go"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.79.0/mcpproxy-0.79.0-darwin-arm64.tar.gz"
      sha256 "8e771e62630cd6ae91093dca662216a89942c84e653ec26d24507b497685b0a7"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.79.0/mcpproxy-0.79.0-darwin-amd64.tar.gz"
      sha256 "ae0a683161841bf0ea429cbc4ace5bf3cb51230e604b216ee78a0cb4cc924d8b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.79.0/mcpproxy-0.79.0-linux-arm64.tar.gz"
      sha256 "037bf1483f7fe39a091b81f0fa9723f31c95ddd8258bc5f558683bb3bdde9366"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.79.0/mcpproxy-0.79.0-linux-amd64.tar.gz"
      sha256 "650985bbcad96141e3fb54b6228434ba58e51f7fe52ca00234df6af25737f06f"
    end
  end

  def install
    bin.install "mcpproxy"
    bin.install "mcpproxy-tray" if OS.mac? && File.exist?("mcpproxy-tray")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpproxy --version")
  end
end
