# UltraLLM: an open-source, OpenAI-compatible LLM gateway in Rust.
# Installs the prebuilt release binary. Linux uses the static musl build, which has no
# local (ONNX) embeddings; neither does the Intel macOS build.
class Ultrallm < Formula
  desc "Open-source, OpenAI-compatible LLM gateway (LiteLLM proxy alternative) in Rust"
  homepage "https://ultrallm.goodput.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.0/ultrallm-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d225a84cbd434414ebec52a508ae21de3731ee84074486f26ed516c3bde7546e"
    end
    on_intel do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.0/ultrallm-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "0a3467698bb29280f1d1558f54ed2204de9cf7b7f269169fca3181c98a5cd8c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.0/ultrallm-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9d2910e25ba7a40c92b7884de79d6d0b1d62f5fd9852bbefea85f715da6eea65"
    end
    on_intel do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.2.0/ultrallm-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f3fdaee1b5eb47f8b0ca6aeab110c97af199dd10212697631c182c4299de8e5"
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
