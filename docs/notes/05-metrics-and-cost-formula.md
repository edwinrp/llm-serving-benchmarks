# Knowledge Goal 5 — The three metrics + the cost formula

> The cost angle is the differentiator. This is the billing-platform-guy home turf.

## TTFT — what is it, and which user experience does it capture?

_(your answer here)_

## TPOT / ITL — what is it, and which user experience does it capture?

_(your answer here)_

## Throughput (tokens/sec) — why is this the COST metric rather than a UX metric?

_(your answer here)_

## The cost formula. Write it out, then compute one real example with today's numbers ($0.70/hr, assume 1,000 tokens/sec at full load)

_(your answer here)_

## Why is "cheap per hour" not the same as "cheap per token"? (use the RTX 4000 Ada discussion)

_(your answer here)_

## Trap we already hit: why was the vLLM log's "2.3 tokens/s" misleading?

_(your answer here)_

## Observed on 2026-07-23

- First request: 39 prompt tokens, 23 completion tokens, finish_reason=stop
- vLLM log averages throughput over its 10s window → idle time dilutes the number
