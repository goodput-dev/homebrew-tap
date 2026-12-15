class Lmdistill < Formula
  desc "Capture LLM traffic through an OpenAI-compatible proxy and discover tasks to distil"
  homepage "https://lmdistill.goodput.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/lmdistill/releases/download/v0.1.0/lmdistill-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c45a00ea5a70abd314c31c2c7406a4251779c72163c1b1cf4634c0a1dff2b36a"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmdistill/releases/download/v0.1.0/lmdistill-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "27e3b4d96e42ec7333c26af6e71ad85513287d5dca8115b041bf81a71c2fe073"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/lmdistill/releases/download/v0.1.0/lmdistill-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd03bd8a00225ea086c737f8ddb8b8a9ceac30b6f0c8a4aa167dae6494204092"
    end
    on_intel do
      url "https://github.com/goodput-dev/lmdistill/releases/download/v0.1.0/lmdistill-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57693c9fbc1f5679adc7cf296d7781735257f6c1148a37439f5db911c4f568c4"
    end
  end

  def install
    bin.install "lmdistill"
    doc.install "README.md", "config.example.yaml"
  end

  def caveats
    <<~EOS
      On Linux the binary needs glibc 2.35+ and OpenSSL 3 (libssl3) from the system.
      Start from the example config:
        cp #{doc}/config.example.yaml config.yaml
      Guides: https://lmdistill.goodput.dev/docs/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmdistill --version")
  end
end
