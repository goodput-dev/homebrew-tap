class Lmstore < Formula
  desc "Trace store, web UI and LMQL queries for LLM and coding-agent telemetry"
  homepage "https://lmstore.goodput.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.1/lmstore-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "9edba0c1aad9c2d4590f8d5c00164f43aa9898b16f3f66c406b4f11854aeb18c"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.1/lmstore-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "2f17f71c24d7c4e0984cab11a31d084cb078d9fb849dbbeb2ae974bd2833d78b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.1/lmstore-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65a47e21a2b8e1b10b27687a15b783dc4b2fbb061eef31c84eb3e2850150f15b"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.1/lmstore-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c8c920c55b4e7dfc81bb86fd3cfd373722b269bc315e83d85c8111087c6a000"
    end
  end

  def install
    bin.install "lmstore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmstore --version")
  end
end
