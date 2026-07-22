# CLAUDE.md

This repo follows **PLAYBOOK.md**. Read it before doing anything.

- **Current week: 1**
- **Budget cap: USD 40 total** — every suggestion must respect this.
- All setup must be **reproducible shell scripts**, not prose. If it was typed into a terminal, it belongs in a script in `/setup`.
- Keep benchmark results in `/results` as raw JSON/CSV plus generated charts.
- Folder layout: `/setup` (install & serve scripts), `/benchmarks` (sweep scripts), `/k8s` (manifests), `/results` (raw data + charts).
- Division of labor: Claude Code writes and edits code; execution happens on the RunPod GPU. The user's understanding is the asset — explain anything they couldn't re-explain themselves.
