class Mcpproxy < Formula
  desc "Smart MCP Proxy - Intelligent tool discovery and proxying for MCP servers"
  homepage "https://github.com/smart-mcp-proxy/mcpproxy-go"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.77.0/mcpproxy-0.77.0-darwin-arm64.tar.gz"
      sha256 "f6c27a3cdf0d544f5a32a98af707edc7b942c2b531e0abb38cad98fde5982cd3"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.77.0/mcpproxy-0.77.0-darwin-amd64.tar.gz"
      sha256 "330c62a7efea8e023ffc6ce01a5fca7d23f8657d810e52c9308ec77ed8a98e29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.77.0/mcpproxy-0.77.0-linux-arm64.tar.gz"
      sha256 "65ca1f6f041a89d53fe4364ad3c656a66c4328d17d14b8758790391588f9bb0a"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.77.0/mcpproxy-0.77.0-linux-amd64.tar.gz"
      sha256 "c9dc970e24988d893236444f789a3775cbcaa139108d5b87825627521e16ff06"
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
