#!/usr/bin/env bash
# Smoke test: send one chat request to the running vLLM server.
# Run from a SECOND terminal on the pod while 02_serve_qwen.sh is running.
# Usage: bash 03_test_request.sh
set -euo pipefail

curl -s http://localhost:8000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "Qwen/Qwen2.5-7B-Instruct",
    "messages": [
      {"role": "user", "content": "In one sentence, what is an inference engine?"}
    ],
    "max_tokens": 100
  }' | python3 -m json.tool
