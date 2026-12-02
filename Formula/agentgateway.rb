class Agentgateway < Formula
  desc "Open source, cloud-native proxy for AI agents, LLMs and MCP/A2A traffic"
  homepage "https://agentgateway.dev"
  # Default (macOS) source. Upstream only publishes an Apple silicon binary, so
  # Intel is excluded below; the Linux blocks override this URL.
  url "https://github.com/agentgateway/agentgateway/releases/download/v1.8.1/agentgateway-darwin-arm64"
  sha256 "90351959e1d9ebf8f78eec915ea15100ef1d90eac2cbae5bb764e55aba5ce945"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/agentgateway/agentgateway/releases/download/v1.8.1/agentgateway-linux-amd64"
      sha256 "69ed119d794b772eaeab84e7384043a8557c3b336c7a1988284ad682549bb191"
    end
    on_arm do
      url "https://github.com/agentgateway/agentgateway/releases/download/v1.8.1/agentgateway-linux-arm64"
      sha256 "c80655859647440468679f93644503860ac232016ebda57364db57cfc22c4a5e"
    end
  end

  def install
    # The release asset is a bare, prebuilt binary named agentgateway-<os>-<arch>.
    binary = Dir["agentgateway-*"].first
    chmod 0755, binary
    bin.install binary => "agentgateway"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentgateway --version")
  end
end
