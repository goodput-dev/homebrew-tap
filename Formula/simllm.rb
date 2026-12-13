class Simllm < Formula
  desc "Deterministic fake LLM provider for every major LLM API, with fault injection"
  homepage "https://simllm.goodput.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.1/simllm-aarch64-apple-darwin.tar.gz"
      sha256 "6268fb00cddbf041e49cae5e92f0dce939f48d1872760e7adefebcc7e96c26b5"
    end
    on_intel do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.1/simllm-x86_64-apple-darwin.tar.gz"
      sha256 "07bcbc132dc2df006f721fb01244878b97fc700502b11120308534e787c6c7e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.1/simllm-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2a599faaf898020fd970dfa2cf4292d3aadfae2326cded5e8695bf8aff9b1e72"
    end
    on_intel do
      url "https://github.com/goodput-dev/simllm/releases/download/v0.2.1/simllm-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6368f836b7cf6c99f0793cecc639c969d021138ff92d5d6dd392f4ea82db34d6"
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
