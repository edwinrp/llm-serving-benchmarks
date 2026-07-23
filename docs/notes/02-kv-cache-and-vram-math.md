# Knowledge Goal 2 — KV cache + the VRAM math

> This is the one clients and interviewers actually ask. Know it cold.

## Why does a 7B model need ~14GB of VRAM just to load?

_(your answer here — show the multiplication)_

## We observed 22,826 MiB used on a 24GB card. Where did the other ~8GB go?

_(your answer here)_

## What exactly does the KV cache store? Why does it exist at all?

_(your answer here — hint: what would the model have to re-do for every new token without it?)_

## Why was VRAM ~22GB even when the server was idle (0 requests)?

_(your answer here — hint: pre-allocation)_

## What does `--max-model-len 8192` trade off?

_(your answer here)_

## What is PagedAttention? (fill in after Thursday's reading)

_(your answer here)_

## What is continuous batching? (fill in after Thursday's reading)

_(your answer here)_

## Observed on 2026-07-23

- Idle GPU before load: ~0.5GB / 24,564 MiB
- After model load + startup: **22,826 MiB** used, process `VLLM::EngineCore`
- GPU-Util 0%, power 12W/450W while idle — memory full, compute asleep
- vLLM default claims ~90% of VRAM: 24,564 × 0.9 ≈ 22,108 MiB ≈ what we saw
