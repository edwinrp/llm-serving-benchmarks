# Knowledge Goal 1 — What is an inference engine?

> Fill in every answer **in your own words**. If you can't, that's the signal to go back and ask.
> Test: could you explain this to a colleague at lunch, no notes?

## What is an inference engine? What's the "Tomcat analogy"?

_(your answer here)_

## What's the difference between the engine (vLLM), the model (Qwen), and the hub (Hugging Face)?

_(your answer here)_

## What does "OpenAI-compatible endpoint" mean, and why does it matter commercially?

_(your answer here)_

## Observed on 2026-07-23 (first serve session)

- `vllm serve Qwen/Qwen2.5-7B-Instruct --max-model-len 8192` on RTX 4090
- vLLM version: 0.25.1
- Server ready = "Application startup complete", serving on port 8000
- Request to `/v1/chat/completions` returned OpenAI-format JSON
