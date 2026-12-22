class Mcpproxy < Formula
  desc "Smart MCP Proxy - Intelligent tool discovery and proxying for MCP servers"
  homepage "https://github.com/smart-mcp-proxy/mcpproxy-go"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.0/mcpproxy-0.78.0-darwin-arm64.tar.gz"
      sha256 "73b316a21a2b45e9fd10b71347b282e5bde9cf0bf388136c109659dc4a917736"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.0/mcpproxy-0.78.0-darwin-amd64.tar.gz"
      sha256 "7713fcd202486941d8776d41fc4161d51e8275eeae46ae8b64b3a1cb52ea9d8d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.0/mcpproxy-0.78.0-linux-arm64.tar.gz"
      sha256 "09dd87a1eec1e7eb820c8193c2aaa07992768538c93b03bd1a1c85130474c86f"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.78.0/mcpproxy-0.78.0-linux-amd64.tar.gz"
      sha256 "555fa2e024e6fae11f80d5f10c46f6d322033e2b716a38062665772d6acbcd2e"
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
