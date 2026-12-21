# Goodput Homebrew tap

[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)

```sh
brew tap goodput-dev/tap
brew install goodput-dev/tap/<tool>
```

Each formula installs a prebuilt binary from the tool's GitHub release (macOS arm64/x86_64, Linux arm64/x86_64).

| Formula | Tool |
|---|---|
| `ultrallm` | OpenAI-compatible LLM gateway, a LiteLLM alternative |
| `lmstore` | Traces, evals and coding-agent telemetry store |
| `simllm` | Deterministic fake LLM provider and traffic/bench tool |
| `route-switch` | Prompt-optimising LLM router |
| `lmdistill` | Capture LLM traffic, find tasks to distil, train students on hosted APIs |

A formula for the `goodput` CLI will be added with its first release.

## Licence

The formulae in this tap are released under the [MIT License](LICENSE). Each tool keeps its own licence.
