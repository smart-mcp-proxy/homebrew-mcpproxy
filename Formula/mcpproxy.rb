class Mcpproxy < Formula
  desc "Smart MCP Proxy - Intelligent tool discovery and proxying for MCP servers"
  homepage "https://github.com/smart-mcp-proxy/mcpproxy-go"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.1/mcpproxy-0.78.1-darwin-arm64.tar.gz"
      sha256 "21c2361b26e997619b733e918d2415d1c41978af489a2611ea5ae7ed648c88d7"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.1/mcpproxy-0.78.1-darwin-amd64.tar.gz"
      sha256 "c87919c82c5910dca86fa1cad19cd4fe910ab3943b95caec506e3a226aaa050a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.1/mcpproxy-0.78.1-linux-arm64.tar.gz"
      sha256 "0bc21777ab3fad239029c71c17c058529a05c85b755fa96316dc5107bdc7a027"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.1/mcpproxy-0.78.1-linux-amd64.tar.gz"
      sha256 "2d8670d3ee1b3d028eb57201eafff28ea073877cfb4192d19627ca140e89bc4f"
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
