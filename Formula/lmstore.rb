class Lmstore < Formula
  desc "Trace store, web UI and LMQL queries for LLM and coding-agent telemetry"
  homepage "https://lmstore.goodput.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.0/lmstore-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "c5b97690a6bd654915fbd1df7bd4305850de7f8b22e11fc8a4f659b82cab38b6"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.0/lmstore-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7453bdb211583187ab529d78b3fb9024bdc22cfacdb64df74ec5d6efe551795d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.0/lmstore-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa70ef31acc444478c3efdee6767fbfcac31af4b8f9820d5e57cb461d3994617"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmstore/releases/download/v0.2.0/lmstore-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99de900217ab9e8fde3557a0b7723b6a4f1148da0ca5cd005f949d48a2aa1188"
    end
  end

  def install
    bin.install "lmstore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmstore --version")
  end
end
