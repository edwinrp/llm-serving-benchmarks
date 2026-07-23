# Knowledge Goal 1 — What is an inference engine?

> Fill in every answer **in your own words**. If you can't, that's the signal to go back and ask.
> Test: could you explain this to a colleague at lunch, no notes?

## What is an inference engine? What's the "Tomcat analogy"?

An inference engine is the server software that makes inference fast and efficient — vLLM and SGLang are the two we're comparing. Its jobs are unglamorous and systems-y:

1. load the weights into GPU memory
2. manage the KV cache
3. batch many concurrent requests onto one GPU efficiently
4. expose it as an HTTP API

Tomcat analogy: like Tomcat hosting a Java app, the engine doesn't contain the intelligence — it hosts the model and handles memory, batching, and serving.

Watch out: "inference engine" also has an older 1980s expert-system meaning (rules + forward/backward chaining) — Google and even LLMs will give you that definition. Not what this project is about. Here, "inference" just means *running* a trained model (vs training = adjusting the weights).

## What's the difference between the engine (vLLM), the model (Qwen), and the hub (Hugging Face)?

vLLM is the inference engine; the model (Qwen) is the weights the engine loads; the hub (Hugging Face) is the place to store and download the model — the Docker Hub of models.

## What does "OpenAI-compatible endpoint" mean, and why does it matter commercially?

_(your answer here)_

## Observed on 2026-07-23 (first serve session)

- `vllm serve Qwen/Qwen2.5-7B-Instruct --max-model-len 8192` on RTX 4090
- vLLM version: 0.25.1
- Server ready = "Application startup complete", serving on port 8000
- Request to `/v1/chat/completions` returned OpenAI-format JSON
