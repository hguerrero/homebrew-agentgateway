class Agentgateway < Formula
  desc "Open source, cloud-native proxy for AI agents, LLMs and MCP/A2A traffic"
  homepage "https://agentgateway.dev"
  # Default (macOS) source. Upstream only publishes an Apple silicon binary, so
  # Intel is excluded below; the Linux blocks override this URL.
  url "https://github.com/agentgateway/agentgateway/releases/download/v1.9.0/agentgateway-darwin-arm64"
  sha256 "23b1e6a07c984ab6f1b3dd1ddc51fd14083998b9c08f36c059225e57f457ca2a"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/agentgateway/agentgateway/releases/download/v1.9.0/agentgateway-linux-amd64"
      sha256 "7116cbf0095f142ed3c614aea80fb6738c917097038282fc30b0e30654d7c72c"
    end
    on_arm do
      url "https://github.com/agentgateway/agentgateway/releases/download/v1.9.0/agentgateway-linux-arm64"
      sha256 "7eeb2ae5cd373e01a01decff8372191011cecbde9134b63325a43246b6a42a8a"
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
