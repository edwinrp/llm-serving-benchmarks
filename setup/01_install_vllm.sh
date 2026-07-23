#!/usr/bin/env bash
# Install vLLM on a fresh RunPod PyTorch pod.
# Usage (on the pod): bash 01_install_vllm.sh
set -euo pipefail

# Keep model weights on the persistent volume so re-serving after a restart
# doesn't re-download ~15GB. /workspace is RunPod's volume mount.
export HF_HOME=/workspace/hf_cache
mkdir -p "$HF_HOME"

pip install -U vllm

echo "vLLM installed: $(python -c 'import vllm; print(vllm.__version__)')"
