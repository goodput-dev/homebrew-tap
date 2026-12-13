# UltraLLM: an open-source, OpenAI-compatible LLM gateway in Rust.
# Installs the prebuilt release binary. Linux uses the static musl build, which has no
# local (ONNX) embeddings; neither does the Intel macOS build.
class Ultrallm < Formula
  desc "Open-source, OpenAI-compatible LLM gateway (LiteLLM proxy alternative) in Rust"
  homepage "https://ultrallm.goodput.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.1/ultrallm-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "7e375948fffc983d5fb4705553e7f34ef30cc795cd5c40766bf28dd5a55dd2ae"
    end
    on_intel do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.1/ultrallm-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "5f52e1a68a9e3999522c60d1e703f258e6e3ecb7e2b538d8a5cbcf3e31db403b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.1/ultrallm-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f62d6c2608008f07d91baf73a9fc2a532b53e52ca516aebf1a7e29b3dbaef772"
    end
    on_intel do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.1/ultrallm-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92de13c60dd9279773b1b4c1310251501fc91c6c45792935dd42357ca874dd64"
    end
  end

  def install
    bin.install "ultrallm"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ultrallm --version")
    assert_match "doctor", shell_output("#{bin}/ultrallm --help")
  end
end
