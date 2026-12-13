class Simllm < Formula
  desc "Deterministic fake LLM provider for every major LLM API, with fault injection"
  homepage "https://simllm.goodput.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.0/simllm-aarch64-apple-darwin.tar.gz"
      sha256 "4e804b4460ca2afb53e0f51236acd647348c2f45a4e85bc956977117950be21e"
    end
    on_intel do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.0/simllm-x86_64-apple-darwin.tar.gz"
      sha256 "f3d285b807241f18bcb8e09240965aa892dc216634ed8bafb41767bee905fe99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.0/simllm-aarch64-unknown-linux-musl.tar.gz"
      sha256 "88076fe2eea6415631f6c8d9665fbba0d02115ea6fa50a120c6196a99225640e"
    end
    on_intel do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.0/simllm-x86_64-unknown-linux-musl.tar.gz"
      sha256 "062eadebc419be1ca64e740fdea06c0d8d9c47cbe772e4b1c4dd11d073b289de"
    end
  end

  def install
    bin.install "simllm", "simllm-traffic"
    doc.install "README.md"
    pkgshare.install "examples"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/simllm --version")
  end
end
