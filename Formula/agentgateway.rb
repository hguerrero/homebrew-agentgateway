class Agentgateway < Formula
  desc "Open source, cloud-native proxy for AI agents, LLMs and MCP/A2A traffic"
  homepage "https://agentgateway.dev"
  # Default (macOS) source. Upstream only publishes an Apple silicon binary, so
  # Intel is excluded below; the Linux blocks override this URL.
  url "https://github.com/agentgateway/agentgateway/releases/download/v1.8.0/agentgateway-darwin-arm64"
  sha256 "06e7baa793d07482e97e17baa225595b2f2880374ad28275d0955b2f84ece17b"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/agentgateway/agentgateway/releases/download/v1.8.0/agentgateway-linux-amd64"
      sha256 "9f10f53a1b376a67bdcd9cd7b0457d26efc6f0abd8cc108b8082baa696dd640e"
    end
    on_arm do
      url "https://github.com/agentgateway/agentgateway/releases/download/v1.8.0/agentgateway-linux-arm64"
      sha256 "a797d8d74f7536ba93b3622208e4e868f792f35999c9e1fa7ca4af09fab91e42"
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
