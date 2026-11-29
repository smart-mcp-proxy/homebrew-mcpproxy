class Mcpproxy < Formula
  desc "Smart MCP Proxy - Intelligent tool discovery and proxying for MCP servers"
  homepage "https://github.com/smart-mcp-proxy/mcpproxy-go"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.76.0/mcpproxy-0.76.0-darwin-arm64.tar.gz"
      sha256 "78807edc1b4c4542f9c37c25fbfbeea0404eacb0e2f02b4420ed2033da98446d"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.76.0/mcpproxy-0.76.0-darwin-amd64.tar.gz"
      sha256 "91a8994f5f5021d9b8630ba98305c685b1ac3807fd4a72775ff1fe84c90465a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.76.0/mcpproxy-0.76.0-linux-arm64.tar.gz"
      sha256 "e1c085709fb3afb675ba7b9d1eff434e62057f44814921ae4d1f4e359e972f71"
    else
      url "https://github.com/smart-mcp-proxy/mcpproxy-go/releases/download/v0.76.0/mcpproxy-0.76.0-linux-amd64.tar.gz"
      sha256 "f872424981c5e0a1b2d1e7e7447478ab4ee3726ffd8701bb12462af2ac63892e"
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
