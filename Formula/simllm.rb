class Simllm < Formula
  desc "Deterministic fake LLM provider (OpenAI and Anthropic APIs) with fault injection"
  homepage "https://simllm.goodput.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.1.0/simllm-aarch64-apple-darwin.tar.gz"
      sha256 "5f5b3cfda44627b4440b43faae05e3e7b332da96c4d5b1d601bb4bbc5a9973dc"
    end
    on_intel do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.1.0/simllm-x86_64-apple-darwin.tar.gz"
      sha256 "23d6d3d333794d399796db12461225168f7d854a88f653f8007fb22a5d5274f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.1.0/simllm-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55de63b6d520440b92f500ca97b74db4f86fb7d76482e71b388facb624e7f1f7"
    end
    on_intel do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.1.0/simllm-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2879a3577830e11068c07f15810d217e5c670935c0eea7fa430d141996026da5"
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
