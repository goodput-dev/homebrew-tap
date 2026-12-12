class Lmstore < Formula
  desc "Trace store, web UI and LMQL queries for LLM and coding-agent telemetry"
  homepage "https://lmstore.goodput.dev"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.1.0/lmstore-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c25758b502123f6ca1f0ffa5af7edb6d9b4fe99864758a371dc81a2a91c096ef"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.1.0/lmstore-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "32e9062c47ae42880ad87a849a3a16c3311c4adb68a9f10fa270918250f4edcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.1.0/lmstore-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fed4638fe0ba45e52b6b6bc4fb9175be5eb4f0e7ad0a01c9f19cdb7cbb7095d"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.1.0/lmstore-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69f374dc67d65f5cb8cc2b2feb410e14f1c69b486c85426f1e2e17179ffe7a27"
    end
  end

  def install
    bin.install "lmstore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmstore --version")
  end
end
