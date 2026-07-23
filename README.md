# llm-serving-benchmarks

Benchmarking LLM inference engines (vLLM vs SGLang) on a rented GPU, then deploying on GKE — with a focus on **cost per 1M tokens**.

> Status: Week 1 of 3 — work in progress. See [PLAYBOOK.md](PLAYBOOK.md) for the full plan.

## What this is

- Serving **Qwen2.5-7B-Instruct** (FP16 and AWQ-quantized) on an RTX 4090 (RunPod), later on a spot L4 node on GKE.
- Comparing **vLLM** and **SGLang** across concurrency levels 1 / 8 / 32 / 64 on three metrics: TTFT, tokens/sec, and cost per 1M output tokens.
- Everything reproducible: setup is shell scripts, not prose.

## Repo layout

| Folder | Contents |
|---|---|
| `setup/` | Scripts to go from fresh GPU pod → serving endpoint |
| `benchmarks/` | Benchmark sweep scripts |
| `k8s/` | GKE deployment manifests (Week 3) |
| `results/` | Raw benchmark output (JSON/CSV) + charts, plus the [cost log](results/cost_log.md) |
| `docs/notes/` | Knowledge base — the five core concepts, written up as I learn them |

## Results

_(Coming in Week 2 — raw data and charts will land in `results/`.)_

## Honesty note

What this repo reaches in 3 weeks is **production-shaped** (probes, resource requests, scripted setup, recovery tested) — not battle-hardened. Limitations are stated where they exist.
