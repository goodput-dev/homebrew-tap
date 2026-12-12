class RouteSwitch < Formula
  desc "OpenAI-compatible LLM router with MIPROv2 prompt optimisation and per-route analytics"
  homepage "https://route-switch.goodput.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/route-switch/releases/download/v0.1.1/route-switch-darwin-arm64.tar.gz"
      sha256 "53b93e11f3e87707884a327929a4614db563b55ec03c0f83d8ef5b0234ff5dda"
    end
    on_intel do
      url "https://github.com/goodput-dev/route-switch/releases/download/v0.1.1/route-switch-darwin-amd64.tar.gz"
      sha256 "afa012b27bfbfc10ad00c4685050413fe45fd44431fd04e87138d7e83e198ffb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/route-switch/releases/download/v0.1.1/route-switch-linux-arm64.tar.gz"
      sha256 "78543b3dc85bdbcfd53d3e9d8123c5834240cdcdd563ffe5a015853dcc5088d6"
    end
    on_intel do
      url "https://github.com/goodput-dev/route-switch/releases/download/v0.1.1/route-switch-linux-amd64.tar.gz"
      sha256 "7bc919729ae3e76bc0069dbfa080dd8bc3ee86e0c5137be69eb485b00cb953b5"
    end
  end

  def install
    bin.install "route-switch"
    doc.install "README.md", "example-config.yaml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/route-switch --version")
  end
end
