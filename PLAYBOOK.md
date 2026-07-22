# Phase 1 Playbook (Weeks 1–3): Zero → Benchmarked LLM Serving on K8s

**v2 — updated with agreed goals + Claude Code workflow.**
Planning philosophy: only Phase 1 is planned in detail. Phases 2–4 stay as rough direction and get their own playbook only when Phase 1 is done. No perfect plans — plan, execute, learn, re-plan.

**Budget cap: ~USD 40 total.** GPU rental ~15–20 hours × ~$0.5/hr ≈ $10, GKE spot GPU ≈ $10–20, personal domain ≈ $10.

---

## Phase 1 Goals — the contract

### Understand (5 things — you must be able to explain these cold, no notes)
1. **What an inference engine is** — the server software that loads model weights onto a GPU and serves requests (the "Tomcat" of the LLM world).
2. **What the KV cache is + the VRAM math** — why a 7B model in FP16 needs ~14GB for weights, and where the rest of the GPU memory goes. This is the question clients and interviewers actually ask.
3. **vLLM vs SGLang** — not "which is better," but **faster at WHAT, under WHICH conditions** (TTFT vs throughput, at which concurrency level).
4. **What quantization (AWQ) is** — what you gain (smaller GPU, lower cost) and what you trade away (some quality).
5. **The three metrics + the cost formula** — TTFT, tokens/sec, and **cost per 1M tokens** = (GPU $/hr) ÷ (tokens/sec × 3600) × 1,000,000. The cost angle is your differentiator — you are the billing-platform guy.

### Produce (3 things)
6. **One public GitHub repo** (`llm-serving-benchmarks`): raw deployment + benchmarks on a rented GPU (Weeks 1–2), then GKE deployment (Week 3). Honesty rule for the README: what you reach in 3 weeks is **production-shaped** (probes, resource requests, scripted setup, recovery tested) — not battle-hardened. Say exactly that. Overclaiming is the fastest way to lose senior readers.
7. **All setup recorded as runnable scripts** — `setup.sh` beats a wiki page. Anyone (including future you, including Claude Code) should reproduce your result by running the scripts.
8. **The published article** — blog post on your own domain + LinkedIn posts (EN + CN). Without this, Phase 1 is private homework. Non-negotiable in the definition of done.

### Discipline (1 thing)
9. **Spend ≤ USD 40, terminate every pod, log actual costs.** Billing discipline is itself part of the product you will sell.

---

## Decisions (so you don't spend a week choosing)

| Question | Decision | Why |
|---|---|---|
| Which model? | **Qwen2.5-7B-Instruct** (from Hugging Face), plus its **AWQ quantized variant** | 7B-class fits a single 24GB GPU; ungated download (Llama needs a license click-through); strong in both English and Chinese — matches your future client base |
| Where to run? | **RunPod** — rent an RTX 4090 (24GB), ~$0.35–0.70/hr | Cheapest friction-free way to get a GPU with SSH. You rent by the hour, buy nothing. Vast.ai is the backup if RunPod has no stock |
| Serving engines? | **vLLM** first, **SGLang** second | vLLM = industry default; SGLang = the challenger. The comparison IS the article |
| Where does K8s come in? | **Week 3 only**: a small GKE cluster with one **spot L4 GPU node** | You know GKE from work — reuse that muscle. Spot pricing keeps it ~$0.2–0.4/hr. L4 has 24GB, enough for the AWQ model |
| Where do docs/notes live? | **One GitHub repo**: `llm-serving-benchmarks` | Scripts, manifests, raw results, charts, README. This is the proof |
| Where does the article live? | **Your own blog on a personal domain** (buy `yourname.dev` or similar, ~$10/yr) → static site (Astro, Hugo, or whatever you already know) on Cloudflare Pages → **repost to LinkedIn** | Blog = home base you own. LinkedIn = where SG/MY tech people actually see it. Hard rule: **one evening max** to set up the blog |

**Accounts to create on Day 1** (30 min): GitHub (if not active), Hugging Face, RunPod (top up $10), and register the domain.

---

## Working with Claude Code (recommended workflow)

You will write a lot of scripts, manifests, and chart code — Claude Code (desktop) is the right tool for that. Set it up like this:

1. Create the repo `llm-serving-benchmarks` locally, and **drop this playbook into the repo root** as `PLAYBOOK.md`.
2. Add a short `CLAUDE.md` in the repo root:
   - "This repo follows PLAYBOOK.md. Current week: 1. Budget cap USD 40. All setup must be reproducible shell scripts, not prose. Keep results in /results as raw JSON/CSV plus charts."
3. Then delegate the mechanical work, e.g.:
   - "Scaffold the repo structure from PLAYBOOK.md (/setup, /benchmarks, /k8s, /results) with README skeleton."
   - "Write setup.sh that installs vLLM and serves Qwen2.5-7B-Instruct with an 8192 context window."
   - "Write a benchmark sweep script for concurrency 1/8/32/64 that saves results as JSON."
   - "Turn the JSON results in /results into the three charts described in Week 2."
   - "Draft the K8s Deployment + Service manifests per Week 3, with startup/liveness/readiness probes."
4. **Division of labor**: Claude Code writes and edits code on your laptop; execution happens on the RunPod GPU (copy scripts over / git pull on the pod). Understanding stays YOUR job — the five knowledge goals above cannot be delegated. Rule of thumb: let Claude Code type, but make it explain anything you couldn't re-explain yourself.

---

## Week 1 — Serve it raw (understand the machine)

Rhythm: Tue 2h / Thu 2h / Fri 2h / Weekend 4h.

**Tue (2h): First serve.**
1. Rent a RunPod RTX 4090 pod with a PyTorch template.
2. `pip install vllm`
3. `vllm serve Qwen/Qwen2.5-7B-Instruct --max-model-len 8192` (first run downloads ~15GB of weights — start it, read docs while waiting)
4. From a second terminal: send a chat request with `curl` to `http://localhost:8000/v1/chat/completions` (it speaks the OpenAI API format).
5. Run `watch nvidia-smi` — literally watch VRAM fill up. Note the number.
6. **Terminate the pod before you log off.**

**Thu (2h): Understand what you saw.**
- Learn the VRAM math: 7B params × 2 bytes (FP16) ≈ 14GB for weights; the rest of the 24GB goes to KV cache. Read vLLM's docs on PagedAttention and continuous batching (30–45 min).
- Redeploy from scratch — but this time capture every command into `setup.sh` in your repo. Goal: pod → serving in under 15 minutes, scripted.

**Fri (2h): Quantization, hands-on.**
- Serve the AWQ variant: `vllm serve Qwen/Qwen2.5-7B-Instruct-AWQ`
- Compare against Tuesday's notes: VRAM used, response feel, any quality difference you can notice by hand.
- Write the numbers into the repo README as a small table.

**Weekend (4h): Base camp.**
- 2h: set up the blog (domain → Cloudflare Pages → hello-world post). STOP at 2h even if it's ugly.
- 2h: clean up the repo — folder structure (`/setup`, `/benchmarks`, `/k8s`, `/results`), README describing the project, push everything.

**Week 1 self-check**: Can you explain, without notes — why does a 7B model need ~14GB? What does the KV cache store? What does "OpenAI-compatible endpoint" mean?

---

## Week 2 — Benchmark properly (create the data)

**Tue (2h): Metrics + first sweep.**
- Learn the three numbers that matter: **TTFT** (time to first token — the "feels fast" metric), **TPOT/ITL** (time per output token — the streaming speed), **throughput** (total tokens/sec — the cost metric).
- Use vLLM's built-in benchmark tool (`vllm bench serve`) to run a concurrency sweep: 1, 8, 32, 64 simultaneous requests. Save every result file to `/results`.

**Thu (2h): The challenger.**
- Fresh pod. Install SGLang, serve the same model, run the identical sweep. Same prompts, same concurrency levels — change only the engine, or the comparison is worthless.

**Fri (2h): The money angle.**
- Repeat the sweep on the AWQ variants for both engines.
- Compute **cost per 1M output tokens** for every configuration. This one table is what makes your article different from every other benchmark post.

**Weekend (4h): Charts + outline.**
- Turn results into 3 charts (throughput vs concurrency; TTFT vs concurrency; cost per 1M tokens).
- Draft the article outline: setup → method → results → surprises → "which should you pick, and when."

**Week 2 self-check**: If a boss asks "is SGLang faster?", can you answer "faster at WHAT — TTFT or throughput, at which concurrency?" That reflex is the skill.

---

## Week 3 — Put it on K8s + publish (make it real)

**Tue (2h): GKE deployment.**
- Small GKE cluster, one spot L4 GPU node pool (GPU driver auto-install on).
- Deployment + Service manifest for the AWQ model on vLLM: GPU resource request (`nvidia.com/gpu: 1`), generous startup probe (model loading takes minutes — the classic gotcha).
- Commit manifests to `/k8s`.

**Thu (2h): Production-shaped touches.**
- Liveness/readiness probes against vLLM's health endpoint; resource requests/limits; test what happens on pod kill (how long until serving again? — write the number down, that's your recovery-time story).
- Tear the cluster down or scale to zero. Log total GCP spend.

**Fri (2h): Write.**
- Full article draft, 800–1,500 words. Structure: what I tested → how → 3 charts → what surprised me → recommendations. Honest voice beats polished voice.

**Weekend (4h): Publish + retro.**
- Publish on your blog. Post on LinkedIn — English and Chinese versions (two separate posts, different networks). Link blog → repo.
- 30-min retro in the repo: actual hours, actual dollars, what you'd redo.
- PMLE lane checkpoint: ML-fundamentals term list from the Exam Guide finished.
- **Then and only then: draft the Phase 2 playbook, using what Phase 1 taught you.**

---

## Definition of Done (Phase 1)

- [ ] Can explain all 5 knowledge goals cold (test yourself out loud, in English — double duty)
- [ ] Repo public: setup scripts, benchmark scripts, raw results, 3 charts, K8s manifests, honest README
- [ ] Article live on your own domain
- [ ] LinkedIn posts up (EN + CN), linking to blog and repo
- [ ] Total spend ≤ USD 40, logged
- [ ] Every pod/cluster terminated

## Known traps

1. **Leaving pods/clusters running overnight.** The #1 budget killer. Terminate, always.
2. **Perfectionism about benchmark methodology.** Reproducible-and-documented beats rigorous-and-unfinished. State limitations in the article; that honesty reads as senior, not junior.
3. **Writing the article on the last day.** Draft notes as you go; the weekend session is assembly, not creation.
4. **Letting Claude Code do the understanding.** It can write every script in this repo — fine. But if you can't re-explain what a script does, stop and ask it to teach you before moving on. The scripts are deliverables; the understanding is the asset.
5. **Version churn.** vLLM/SGLang release fast; if a command here doesn't match reality, trust the official docs of the version you installed, not any tutorial older than six months (including this file).
