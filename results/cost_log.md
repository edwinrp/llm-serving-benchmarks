# Cost Log

Budget cap: **USD 40 total.** Every GPU session gets a row. Log it before closing the tab.

| Date | Session | Hardware | Rate | Duration | Cost | Balance after |
|---|---|---|---|---|---|---|
| 2026-07-23 | Week 1 first serve (vLLM + Qwen2.5-7B) | RTX 4090 (RunPod On-Demand) | $0.70/hr all-in | ~12 min | $0.14 | $9.86 |

## Notes
- 2026-07-23: First serve session. VRAM observed: 22,826 MiB / 24,564 MiB (weights ~14GB + KV cache pre-allocation to 90% of VRAM). First request: 39 prompt tokens, 23 completion tokens, finish_reason=stop.
