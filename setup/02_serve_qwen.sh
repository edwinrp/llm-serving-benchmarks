#!/usr/bin/env bash
# Serve Qwen2.5-7B-Instruct with vLLM on an RTX 4090 (24GB).
# First run downloads ~15GB of weights from Hugging Face into /workspace/hf_cache.
# Serves an OpenAI-compatible API on http://localhost:8000
# Usage (on the pod): bash 02_serve_qwen.sh
set -euo pipefail

export HF_HOME=/workspace/hf_cache

# --max-model-len 8192: cap context window at 8k tokens. The KV cache gets
# whatever VRAM is left after the ~14GB of weights; a smaller max length
# means vLLM guarantees room for more concurrent sequences.
vllm serve Qwen/Qwen2.5-7B-Instruct \
  --max-model-len 8192
