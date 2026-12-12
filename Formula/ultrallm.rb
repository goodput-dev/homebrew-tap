# UltraLLM: an open-source, OpenAI-compatible LLM gateway in Rust.
# Installs the prebuilt release binary. Linux uses the static musl build, which has no
# local (ONNX) embeddings; neither does the Intel macOS build.
class Ultrallm < Formula
  desc "Open-source, OpenAI-compatible LLM gateway (LiteLLM proxy alternative) in Rust"
  homepage "https://ultrallm.goodput.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.1.0/ultrallm-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c4f51a2049edf8555fc32e88c76e81131b682fe4bd6ed16e0dd4e9d3597b529"
    end
    on_intel do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.1.0/ultrallm-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "6e7efb21acc68017171e9318046d92eb56587c2b9236e879c59cb1624966fc0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.1.0/ultrallm-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3153bdcf8383fc37daca78bfa4136fe36fe7a96e15a79420632d1d9c11810f92"
    end
    on_intel do
      url "https://github.com/goodput-dev/ultrallm/releases/download/v0.1.0/ultrallm-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "780e68dfa4d16790f7671019c1a6927a2eda1d3e2537b9b1009546729fa2105c"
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
