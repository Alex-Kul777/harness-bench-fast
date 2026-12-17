<!-- Model & harness selection guidance (EN mirror).
     Auto-generated block is rebuilt by scripts/build_model_selection.py (--check/--lint). -->
# Model & Harness Selection Guidance — what × with what × when

Practical guidance for choosing a **harness × model** for `harness-bench-fast` tasks,
built **only from already-completed runs** (`results/*.json`). ₽ is **actual provider billing
where a reconciled sidecar exists**, otherwise a tariff estimate (see the `Basis` column).

> **RU-first:** [`model-selection-guidance.md`](model-selection-guidance.md).
> Method & decisions — [`../CONTEXT.md`](../CONTEXT.md) and
> [`adr/0006-model-selection-guidance.md`](adr/0006-model-selection-guidance.md).

## TL;DR

- **Default choice for the vast majority of tasks — DeepSeek-V4.1-Flash-1214.** On Shot List it scores
  **52/52** (Pi and DeepSeek Harness) / 51/52 (OpenClaw) at **7–24 ₽** per run (~0.13–0.45 ₽ per solved
  task); Medium-66 — **57–61/66** for 124–249 ₽. The older 1017 revision scored the same (52/52 · 60/66)
  but cost 4–23× more (see the snapshots section).
- **Premium models do not pay off on current data.** The best premium (Claude Sonnet 4.5, 98.1%)
  costs **≈25× more** than an equal-scoring DeepSeek (the gap only grew with 1214). No floor/boundary
  task is closed by premium — DeepSeek takes them.
- **The harness matters as much as the model**: the same model scores differently across harnesses.
  Choose the **(harness × model) pair**, not "a model".
- **The reasoning level is barely a lever on 1214.** `off` ≈ `high` ≈ `max` (±1 task): on Shot List
  1214 scores 51–52/52 at any level, on Medium-66 — 55–61/66 (`off` 58 on Pi, `max` 61 on dsh); there
  is no `medium` on this revision (API → 400), and reasoning tokens appear even in the default "off".
  **Working point is `off`; `max` — only dsh, and only for that last task** (dsh M66: off 70.4M tokens
  → max 103.9M). On 1017 the lever was real but expensive: off/medium 51/52 → max 52/52 for ~5× and 84 min.
- **Cloud.ru batch — new models (2026-11).** One consolidated view (per-harness detail is in the matrix below):
  - ⚠️ **The long-context wave is cracked for the first time**: historically it was **0/6 for every model**; the new ones solve it — `kimi` 5/6 · `gpt` 5/6 · `glm` 4/6 · `gemini` 1/6 (dsh, 2026-11-26).
  - **Among the new models:** ₽ leader — **`GLM-5.3-FlashX`** (on both 52 and 66); raw depth leader — **`Kimi-K3`** (61/66); `GPT-6.1-Sol` is strong on 52 but **collapses at depth** (33/66, feasibility 14/40); `Gemini-3.8-Flash` holds its score but is token-heavy.
  - None of the new models beats DeepSeek-V4.1-Flash-1214 on ₽/solved.
- **52 ≠ 66: the shot list does not predict depth.** The best level on 52 does not guarantee depth:

  | Model | 52 (dsh) | 66 (dsh) | Takeaway |
  |---|---:|---:|---|
  | Kimi-K3 `medium` | 52 | **61** | holds the lead |
  | GLM-5.3-FlashX `max` | 51 | 55 | ok |
  | Gemini-3.8-Flash `off` | 52 | 55 | ok (×2.5 tokens) |
  | GPT-6.1-Sol `off` | 49 | **33** | 🔻 depth collapse |

  Rule of thumb: **fast iteration → Shot List 52; long/heavy multi-step → Medium-66.**
- **GigaChat 4 on Medium-66 (392–471), 2026-11-28 — run complete.** Across 66: `708B-A41` (dsh, `medium`) **41/66**
  · `37B-A3` (dsh, `medium`) **27/66** · `37B-A3` (dsh, `high`) **23/66** · `37B-A3` (Pi, `medium`) **18/66**.
  - **Does NOT crack the long wave:** 0/6 for every GigaChat 4 config (other new models above do).
  - **708B ≫ 37B** (62% vs 27–41%): reflect 60% vs 25–45%, feas 72% vs 33–50%.
  - **The harness matters:** 37B-A3 scores 18/66 on Pi vs 27/66 on dsh (reflect 5 vs 7).
  - **`medium` ≈ `high`** for 37B dsh (27 vs 23) — the reasoning lever does not pay off on M66.
  - **On ₽/solved it trails the leaders:** reflect 5–9/20 at 156–297 ₽/solved vs ~18 ₽ for DeepSeek;
    all ₽ are `est.` (no published cache tariff → cache priced at input rate, so the estimate is inflated).
- **Not covered:** `wave21 (hard-coupled)` is not measured at all; the long wave only partially
  (6/20); Light-391 has 3 runs. Such cells are `unmeasured`, never "fail".

## Recommendation matrix (auto-sync)

The block below is generated from `results/*.json` by `scripts/build_model_selection.py`.
Do not edit by hand — change the data/script and rebuild.

<!-- MSEL:BEGIN -->
Auto-sync: 185 rows (incl. 0/N) · tiers per bucket by ₽/solved · ✅ — Pareto point (within one task set)

| Bucket | Harness | Model | Tier | Result | Cost/solved | Basis | Min | Steps | Pareto | Stem |
| --- | --- | --- | :-: | ---: | ---: | :-: | ---: | ---: | :-: | --- |
| Shot List (52) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: high) ★ | Default | 52/52 | 0.13₽ | est. | 3.0 | 216 | ✅ | `pi_shotlist_ds41flash1214_high_20261217` |
| Shot List (52) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 52/52 | 0.13₽ | est. | 3.3 | 195 | — | `pi_shotlist_ds41flash1214_off_20261216` |
| Shot List (52) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: max) | Default | 52/52 | 0.14₽ | est. | 3.3 | 223 | — | `pi_shotlist_ds41flash1214_max_20261216` |
| Shot List (52) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 52/52 | 0.33₽ | est. | 28.7 | 202 | — | `oc_shotlist_ds41flash1214_high_20261217` |
| Shot List (52) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: max) | Default | 52/52 | 0.38₽ | est. | 6.6 | 241 | — | `dsh_shotlist_ds41flash1214_max_20261216` |
| Shot List (52) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 52/52 | 0.38₽ | est. | 32.5 | 221 | — | `oc_shotlist_ds41flash1214_off_20261216` |
| Shot List (52) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 52/52 | 0.46₽ | est. | 8.4 | 358 | — | `dsh_shotlist_ds41flash1214_high_20261217` |
| Shot List (52) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: medium) | Default | 52/52 | 1.07₽ | est. | 40.6 | 224 | — | `oc_shotlist_ds41flash_medium_20261107` |
| Shot List (52) | DeepSeek Harness | DeepSeek-V4.1-Flash-1017 (thinking: max) | Balanced | 52/52 | 4.18₽ | est. | 84.1 | 438 | — | `dsh_shotlist_ds41flash_max_20261118` |
| Shot List (52) | DeepSeek Harness | Gemini-3.8-Flash (thinking: off) | Balanced | 52/52 | 4.22₽ | est. | 49.1 | 469 | — | `dsh_shotlist_gem38flash_off_20261120` |
| Shot List (52) | DeepSeek Harness | GLM-5.4 (thinking: high) | Balanced | 52/52 | 4.39₽ | est. | 45.9 | 294 | — | `dsh_shotlist_glm54_high_20261212` |
| Shot List (52) | DeepSeek Harness | Kimi-K3 (thinking: medium) | Balanced | 52/52 | 5.52₽ | est. | 27.0 | 211 | — | `dsh_shotlist_kimik3_medium_20261120` |
| Shot List (52) | OpenClaw | GLM-5.4 (thinking: ultra) | Balanced | 52/52 | 5.73₽ | est. | 77.2 | 350 | — | `oc_shotlist_glm54_ultra_20261211` |
| Shot List (52) | OpenClaw | Gemini-3.8-Flash (thinking: off) | Balanced | 52/52 | 7.73₽ | est. | 54.8 | 472 | — | `oc_shotlist_gem38flash_off_20261120` |
| Shot List (52) | DeepSeek Harness | Kimi-K3 (thinking: max) | Balanced | 52/52 | 8.14₽ | est. | 43.4 | 251 | — | `dsh_shotlist_kimik3_max_20261120` |
| Shot List (52) | OpenClaw | Kimi-K3 (thinking: medium) | Premium | 52/52 | 11.18₽ | est. | 45.6 | 219 | — | `oc_shotlist_kimik3_medium_20261120` |
| Shot List (52) | DeepSeek Harness | Gemini-3.8-Flash (thinking: medium) | Premium | 52/52 | 12.81₽ | est. | 119.5 | 764 | — | `dsh_shotlist_gem38flash_medium_20261120` |
| Shot List (52) | DeepSeek Harness | Gemini-3.8-Flash (thinking: max) | Premium | 52/52 | 20.22₽ | est. | 142.0 | 1046 | — | `dsh_shotlist_gem38flash_max_20261120` |
| Shot List (52) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 51/52 | 0.35₽ | est. | 5.9 | 229 | — | `dsh_shotlist_ds41flash1214_off_20261216` |
| Shot List (52) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: ultra) | Default | 51/52 | 0.37₽ | est. | 30.5 | 207 | — | `oc_shotlist_ds41flash1214_ultra_20261216` |
| Shot List (52) | DeepSeek Harness | DeepSeek-V4.1-Flash-1017 (thinking: off) | Default | 51/52 | 0.84₽ | est. | 19.1 | 266 | — | `dsh_shotlist_ds41flash_off_20261111` |
| Shot List (52) | DeepSeek Harness | DeepSeek-V4.1-Flash-1017 (thinking: medium) | Default | 51/52 | 0.88₽ | est. | 22.4 | 269 | — | `dsh_shotlist_ds41flash_medium_20261117` |
| Shot List (52) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: high) | Default | 51/52 | 1.06₽ | est. | 40.3 | 244 | — | `oc_shotlist_ds41flash_high_20261107` |
| Shot List (52) | DeepSeek Harness | GLM-5.3-FlashX (thinking: max) | Default | 51/52 | 1.30₽ | est. | 23.2 | 281 | — | `dsh_shotlist_glm53flashx_max_20261120` |
| Shot List (52) | Pi | GPT-6.1-Sol (thinking: medium) | Default | 51/52 | 2.87₽ | est. | 20.7 | 243 | — | `pi_shotlist_gpt61sol_medium_20261119` |
| Shot List (52) | Pi | GPT-6.1-Sol (thinking: off) | Default | 51/52 | 3.06₽ | est. | 21.2 | 248 | — | `pi_shotlist_gpt61sol_off_20261119` |
| Shot List (52) | Pi | GPT-6.1-Sol (thinking: max) | Default | 51/52 | 3.73₽ | est. | 26.8 | 293 | — | `pi_shotlist_gpt61sol_max_20261119` |
| Shot List (52) | DeepSeek Harness | GLM-5.4 (thinking: max) | Balanced | 51/52 | 3.83₽ | est. | 47.6 | 320 | — | `dsh_shotlist_glm54_max_20261212` |
| Shot List (52) | Pi | Gemini-3.8-Flash (thinking: off) | Balanced | 51/52 | 4.04₽ | est. | 83.3 | 511 | — | `pi_shotlist_gem38flash_off_20261119` |
| Shot List (52) | Pi | Kimi-K3 (thinking: max) | Balanced | 51/52 | 4.17₽ | est. | 32.7 | 223 | — | `pi_shotlist_kimik3_max_20261119` |
| Shot List (52) | Pi | Kimi-K3 (thinking: medium) | Balanced | 51/52 | 4.63₽ | est. | 38.0 | 225 | — | `pi_shotlist_kimik3_medium_20261119` |
| Shot List (52) | Pi | Kimi-K3 (thinking: off) | Balanced | 51/52 | 5.08₽ | est. | 40.9 | 239 | — | `pi_shotlist_kimik3_off_20261119` |
| Shot List (52) | OpenClaw | GLM-5.4 (thinking: on) | Balanced | 51/52 | 5.73₽ | est. | 98.6 | 330 | — | `oc_shotlist_glm54_on_20261211` |
| Shot List (52) | Pi | Claude Sonnet 4.5 (thinking: n/a) | Premium | 51/52 | 20.79₽ | billing | 25.7 | 1352 | — | `pi_shotlist_sonnet45_20261114` |
| Shot List (52) | OpenClaw | GPT-5.5 (thinking: off) | Premium | 51/52 | 49.47₽ | est. | 30.5 | 267 | — | `oc_shotlist_gpt55_off_20261110` |
| Shot List (52) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: off) | Default | 50/52 | 1.01₽ | est. | 37.9 | 244 | — | `oc_shotlist_ds41flash_off_20261107` |
| Shot List (52) | DeepSeek Harness | GLM-5.4 (thinking: off) | Default | 50/52 | 2.30₽ | est. | 15.3 | 216 | — | `dsh_shotlist_glm54_off_20261211` |
| Shot List (52) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: n/a) | Balanced | 50/52 | 4.43₽ | est. | 47.3 | 237 | — | `oc_shotlist_ds41flash` |
| Shot List (52) | Pi | Gemini-3.8-Flash (thinking: medium) | Balanced | 50/52 | 7.43₽ | est. | 149.9 | 644 | — | `pi_shotlist_gem38flash_medium_20261119` |
| Shot List (52) | DeepSeek Harness | Kimi-K3 (thinking: off) | Balanced | 50/52 | 7.96₽ | est. | 39.4 | 235 | — | `dsh_shotlist_kimik3_off_20261120` |
| Shot List (52) | Pi | Gemini-3.8-Flash (thinking: max) | Premium | 50/52 | 11.55₽ | est. | 179.8 | 879 | — | `pi_shotlist_gem38flash_max_20261119` |
| Shot List (52) | Pi | Claude Sonnet 4.6 (thinking: medium) | Premium | 50/52 | 14.98₽ | est. | 14.3 | 1056 | — | `pi_sonnet46_shotlist_medium_20261114` |
| Shot List (52) | Pi | Claude Sonnet 4.6 (thinking: n/a) | Premium | 50/52 | 15.16₽ | est. | 14.6 | 1060 | — | `pi_sonnet46_shotlist_20261113` |
| Shot List (52) | OpenClaw | GPT-6.1-Sol (thinking: off) | Premium | 50/52 | 19.56₽ | est. | 50.0 | 280 | — | `oc_shotlist_gpt61sol_off_20261120` |
| Shot List (52) | OpenClaw | GPT-5.5 (thinking: high) | Premium | 50/52 | 58.07₽ | est. | 37.0 | 334 | — | `oc_shotlist_gpt55_high_20261110` |
| Shot List (52) | Pi | GLM-5.3-FlashX (thinking: max) | Default | 49/52 | 0.45₽ | est. | 11.8 | 258 | — | `pi_shotlist_glm53flashx_max_20261119` |
| Shot List (52) | Pi | DeepSeek-V4.1-Flash-1017 (thinking: n/a) | Default | 49/52 | 0.85₽ | est. | 21.3 | 330 | — | `pi_shotlist_ds41flash` |
| Shot List (52) | OpenClaw | GLM-5.3-FlashX (thinking: high) | Default | 49/52 | 1.55₽ | est. | 44.3 | 244 | — | `oc_shotlist_glm53flashx_high_20261120` |
| Shot List (52) | Pi | GLM-5.3 (thinking: n/a) | Balanced | 49/52 | 4.51₽ | est. | 64.9 | 349 | — | `pi_shotlist_glm53` |
| Shot List (52) | Hermes | DeepSeek-V4.1-Flash-1017 (thinking: off) | Balanced | 49/52 | 5.90₽ | est. | 22.0 | 221 | — | `hermes_shotlist_ds41flash_off_20261111` |
| Shot List (52) | DeepSeek Harness | GPT-6.1-Sol (thinking: off) | Balanced | 49/52 | 7.53₽ | est. | 44.6 | 333 | — | `dsh_shotlist_gpt61sol_off_20261120` |
| Shot List (52) | Pi | GLM-5.2 (thinking: off) | Balanced | 49/52 | 7.69₽ | est. | 102.8 | 388 | — | `pi_shotlist_glm52_thinking_off` |
| Shot List (52) | Pi | GPT-5.5 (thinking: high) | Premium | 49/52 | 11.61₽ | est. | 11.6 | 299 | — | `pi_shotlist_gpt55_high_20261110` |
| Shot List (52) | Pi | Claude Sonnet 4.6 (thinking: n/a) | Premium | 49/52 | 13.33₽ | billing | 14.0 | 996 | — | `pi_shotlist_sonnet46_20261114` |
| Shot List (52) | Pi | Claude Opus 4.8 (thinking: n/a) | Premium | 49/52 | 15.60₽ | billing | 12.3 | 808 | — | `pi_shotlist_opus48_20261114` |
| Shot List (52) | Pi | Claude Sonnet 4.6 (thinking: off) | Premium | 49/52 | 16.71₽ | est. | 12.8 | 1152 | — | `pi_shotlist_sonnet46_off_20261113` |
| Shot List (52) | OpenClaw | GLM-5.4 (thinking: off) | Default | 48/52 | 1.75₽ | est. | 34.2 | 151 | — | `oc_shotlist_glm54_off_20261211` |
| Shot List (52) | Pi | GPT-5.5 (thinking: off) | Balanced | 48/52 | 10.35₽ | est. | 9.0 | 300 | — | `pi_shotlist_gpt55_off_20261110` |
| Shot List (52) | Pi | Claude Opus 5.5 (thinking: n/a) | Premium | 48/52 | 11.59₽ | billing | 13.3 | 720 | — | `pi_shotlist_opus55_20261114` |
| Shot List (52) | DeepSeek Harness | GPT-6.1-Sol (thinking: max) | Premium | 48/52 | 13.03₽ | est. | 106.6 | 447 | — | `dsh_shotlist_gpt61sol_max_20261120` |
| Shot List (52) | OpenClaw | MiniMax-M3 (thinking: off) | Premium | 48/52 | 20.25₽ | est. | 295.4 | 312 | — | `oc_shotlist_minimaxm3_off_20261109` |
| Shot List (52) | DeepSeek Harness | GigaChat 4 37B-A3 (thinking: max) | Balanced | 47/52 | 7.63₽ | est. | 27.4 | 389 | — | `dsh_shotlist_gc4_37b_max_20261128` |
| Shot List (52) | DeepSeek Harness | GigaChat 4 37B-A3 (thinking: off) | Premium | 47/52 | 12.82₽ | est. | 33.9 | 419 | — | `dsh_shotlist_gc4_37b_off_20261128` |
| Shot List (52) | OpenClaw | MiniMax-M3 (thinking: medium) | Premium | 47/52 | 23.81₽ | est. | 306.9 | 328 | — | `oc_shotlist_minimaxm3_medium_20261109` |
| Shot List (52) | OpenClaw | GLM-5.2 (thinking: off) | Premium | 47/52 | 27.69₽ | est. | 231.9 | 247 | — | `oc_shotlist_thinking_off` |
| Shot List (52) | Pi | Claude Fable 5.1 (thinking: n/a) | Premium | 47/52 | 31.60₽ | billing | 19.6 | 752 | — | `pi_shotlist_fable51_20261114` |
| Shot List (52) | Pi | GLM-5.3-FlashX (thinking: high) | Default | 46/52 | 0.53₽ | est. | 12.2 | 262 | — | `pi_shotlist_glm53flashx_high_20261119` |
| Shot List (52) | DeepSeek Harness | GigaChat 4 37B-A3 (thinking: medium) | Balanced | 46/52 | 8.27₽ | est. | 27.3 | 400 | — | `dsh_shotlist_gc4_37b_medium_20261128` |
| Shot List (52) | OpenClaw | MiniMax-M3 (thinking: ultra) | Premium | 46/52 | 23.22₽ | est. | 52.1 | 305 | — | `oc_shotlist_minimaxm3_ultra_20261109` |
| Shot List (52) | Pi | Claude Fable 5 (thinking: n/a) | Premium | 46/52 | 27.46₽ | billing | 13.9 | 712 | — | `pi_shotlist_fable5_20261114` |
| Shot List (52) | Hermes | GLM-5.2 (thinking: off) | Premium | 46/52 | 32.80₽ | est. | 68.5 | н/д | — | `hermes_shotlist_thinking_off` |
| Shot List (52) | Pi | GLM-5.3-FlashX (thinking: low) | Default | 45/52 | 0.36₽ | est. | 10.5 | 235 | — | `pi_shotlist_glm53flashx_low_20261119` |
| Shot List (52) | DeepSeek Harness | GLM-5.3-FlashX (thinking: high) | Default | 44/52 | 0.71₽ | est. | 14.3 | 205 | — | `dsh_shotlist_glm53flashx_high_20261120` |
| Shot List (52) | OpenClaw | GLM-5.3 (thinking: n/a) | Default | 44/52 | 2.84₽ | est. | 46.1 | 148 | — | `oc_shotlist_glm53` |
| Shot List (52) | DeepSeek Harness | GPT-6.1-Sol (thinking: medium) | Balanced | 44/52 | 7.58₽ | est. | 121.4 | 360 | — | `dsh_shotlist_gpt61sol_medium_20261120` |
| Shot List (52) | Pi | GigaChat 4 37B-A3 (thinking: medium) | Balanced | 44/52 | 8.03₽ | est. | 12.8 | 407 | — | `pi_shotlist_gc4_37b_medium_20261129` |
| Shot List (52) | DeepSeek Harness | GLM-5.3-FlashX (thinking: low) | Default | 43/52 | 0.74₽ | est. | 17.1 | 217 | — | `dsh_shotlist_glm53flashx_low_20261120` |
| Shot List (52) | Pi | Qwen3.6-35B-A3B (thinking: n/a) | Balanced | 42/52 | 7.13₽ | est. | 18.5 | 327 | — | `pi_shotlist_qwen36` |
| Shot List (52) | OpenClaw | GigaChat 4 37B-A3 (thinking: medium) | Balanced | 40/52 | 9.71₽ | est. | 29.9 | 389 | — | `oc_shotlist_gc4_37b_medium_20261129` |
| Shot List (52) | OpenClaw | Qwen3.6-35B-A3B (thinking: n/a) | Premium | 40/52 | 51.97₽ | est. | 195.2 | 328 | — | `oc_shotlist_qwen36` |
| Shot List (52) | Hermes | Qwen3.6-35B-A3B (thinking: n/a) | Premium | 36/52 | 42.90₽ | est. | 38.6 | 301 | — | `hermes_shotlist_qwen36` |
| Shot List (52) | Pi | GigaChat 3.5 Reasoning (thinking: low) | Balanced | 35/52 | 10.05₽ | est. | 15.8 | 1116 | — | `pi_shotlist_giga35_reasoning_low_20261107` |
| Shot List (52) | Pi | GigaChat 3.5 Reasoning (thinking: medium) | Premium | 34/52 | 10.40₽ | est. | 19.2 | 1176 | — | `pi_shotlist_giga35_reasoning_medium_20261107` |
| Shot List (52) | Pi | GigaChat 3.5 Reasoning (thinking: high) | Premium | 34/52 | 12.82₽ | est. | 33.8 | 1160 | — | `pi_shotlist_giga35_reasoning_high_20261107` |
| Shot List (52) | Hermes | GPT-OSS-120B (thinking: n/a) | Balanced | 28/52 | 5.19₽ | est. | 37.9 | 427 | — | `hermes_shotlist_oss120b` |
| Shot List (52) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: off) | Balanced | 25/52 | 8.33₽ | est. | 48.1 | 429 | — | `oc_shotlist_giga35base_off_20261113` |
| Shot List (52) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: ultra) | Default | 20/52 | 1.94₽ | est. | 49.5 | 473 | — | `oc_shotlist_giga35base_ultra_20261114` |
| Shot List (52) | OpenClaw | GPT-OSS-120B (thinking: n/a) | Premium | 17/52 | 46.22₽ | est. | 205.2 | 120 | — | `oc_shotlist_oss120b` |
| Shot List (52) | Pi | GigaChat 3 Pro (thinking: n/a) | Premium | 16/52 | 59.81₽ | est. | 25.7 | 2034 | — | `pi_shotlist_gigachat3pro` |
| Medium · reflect (20) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 18/20 | 1.55₽ | est. | 23.1 | 264 | ✅ | `oc_medium_reflect_ds41flash1214_high_20261217` |
| Medium · reflect (20) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 17/20 | 1.51₽ | est. | 15.9 | 249 | ✅ | `pi_medium_reflect_ds41flash1214_off_20261216` |
| Medium · reflect (20) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: high) ★ | Default | 15/20 | 1.43₽ | est. | 60.8 | 255 | ✅ | `pi_medium_reflect_ds41flash1214_high_20261217` |
| Medium · reflect (20) | Pi | DeepSeek-V4.1-Flash-1017 (thinking: n/a) | Default | 5/5 (partial) | 17.11₽ | est. | 32.0 | 336 | — | `pi_reflect_ds41flash_20261106` |
| Medium · reflect (20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 18/20 | 1.98₽ | est. | 20.6 | 277 | — | `dsh_medium_reflect_ds41flash1214_high_20261217` |
| Medium · reflect (20) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: high) | Balanced | 17/20 | 16.23₽ | est. | 81.5 | 406 | — | `oc_medium_reflect_ds41flash_high_20261108` |
| Medium · reflect (20) | DeepSeek Harness | GLM-5.4 (thinking: max) | Balanced | 17/20 | 20.60₽ | est. | 85.4 | 353 | — | `dsh_medium_reflect_glm54_max_20261212` |
| Medium · reflect (20) | DeepSeek Harness | Gemini-3.8-Flash (thinking: off) | Balanced | 17/20 | 39.80₽ | est. | 77.4 | 810 | — | `dsh_medium_reflect_gem38flash_off_20261126` |
| Medium · reflect (20) | DeepSeek Harness | Kimi-K3 (thinking: medium) | Balanced | 17/20 | 46.20₽ | est. | 99.1 | 265 | — | `dsh_medium_reflect_kimik3_medium_20261126` |
| Medium · reflect (20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: max) | Default | 16/20 | 2.31₽ | est. | 21.1 | 290 | — | `dsh_medium_reflect_ds41flash1214_max_20261216` |
| Medium · reflect (20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1017 (thinking: off) | Balanced | 16/20 | 12.87₽ | est. | 95.8 | 379 | — | `dsh_medium_reflect_ds41flash_off_20261111` |
| Medium · reflect (20) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: medium) | Balanced | 16/20 | 15.15₽ | est. | 69.1 | 399 | — | `oc_medium_reflect_ds41flash_medium_20261108` |
| Medium · reflect (20) | DeepSeek Harness | GLM-5.4 (thinking: high) | Balanced | 16/20 | 20.31₽ | est. | 78.1 | 336 | — | `dsh_medium_reflect_glm54_high_20261212` |
| Medium · reflect (20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 15/20 | 1.81₽ | est. | 11.5 | 264 | — | `dsh_medium_reflect_ds41flash1214_off_20261216` |
| Medium · reflect (20) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: ultra) | Default | 15/20 | 2.07₽ | est. | 21.5 | 270 | — | `oc_medium_reflect_ds41flash1214_ultra_20261216` |
| Medium · reflect (20) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 15/20 | 5.48₽ | est. | 139.9 | 511 | — | `oc_medium_reflect_ds41flash1214_off_20261216` |
| Medium · reflect (20) | Pi | Claude Sonnet 4.6 (thinking: off) | Premium | 15/20 | 274.78₽ | est. | 33.4 | 1836 | — | `pi_medium_reflect_sonnet46_off_20261113` |
| Medium · reflect (20) | Pi | DeepSeek-V4.1-Flash-1017 (thinking: n/a) | Default | 11/15 (partial) | 32.75₽ | est. | 137.3 | 1124 | — | `pi_reflect_ds41flash_b_20261106` |
| Medium · reflect (20) | DeepSeek Harness | GLM-5.3-FlashX (thinking: max) | Balanced | 14/20 | 11.84₽ | est. | 57.6 | 347 | — | `dsh_medium_reflect_glm53flashx_max_20261126` |
| Medium · reflect (20) | DeepSeek Harness | GPT-6.1-Sol (thinking: off) | Balanced | 14/20 | 36.12₽ | est. | 48.1 | 297 | — | `dsh_medium_reflect_gpt61sol_off_20261126` |
| Medium · reflect (20) | Pi | Claude Sonnet 4.6 (thinking: medium) | Premium | 14/20 | 92.34₽ | est. | 97.4 | 1492 | — | `pi_medium_reflect_sonnet46_medium_20261113` |
| Medium · reflect (20) | Pi | GPT-5.5 (thinking: off) | Premium | 14/20 | 123.48₽ | est. | 25.9 | 327 | — | `pi_medium_reflect_gpt55_off_20261110` |
| Medium · reflect (20) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: max) | Default | 13/20 | 1.63₽ | est. | 33.6 | 254 | — | `pi_medium_reflect_ds41flash1214_max_20261216` |
| Medium · reflect (20) | OpenClaw | MiniMax-M3 (thinking: off) | Premium | 13/20 | 263.54₽ | est. | 162.0 | 698 | — | `oc_medium_reflect_minimaxm3_off_20261109` |
| Medium · reflect (20) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: off) | Balanced | 12/20 | 18.03₽ | est. | 128.5 | 467 | — | `oc_medium_reflect_ds41flash_off_20261108` |
| Medium · reflect (20) | OpenClaw | GPT-5.5 (thinking: off) | Premium | 12/20 | 320.52₽ | est. | 35.1 | 264 | — | `oc_medium_reflect_gpt55_off_20261110` |
| Medium · reflect (20) | OpenClaw | MiniMax-M3 (thinking: medium) | Premium | 11/20 | 269.11₽ | est. | 109.4 | 623 | — | `oc_medium_reflect_minimaxm3_medium_20261109` |
| Medium · reflect (20) | DeepSeek Harness | GigaChat 4 37B-A3 (thinking: high) | Premium | 9/20 | 156.33₽ | est. | 94.2 | 503 | — | `dsh_medium_reflect_gc4_37b_high_20261126` |
| Medium · reflect (20) | DeepSeek Harness | GigaChat 4 37B-A3 (thinking: medium) | Premium | 7/20 | 181.26₽ | est. | 121.1 | 470 | — | `dsh_medium_reflect_gc4_37b_medium_20261127` |
| Medium · reflect (20) | Pi | GigaChat 4 37B-A3 (thinking: medium) | Premium | 5/20 | 297.09₽ | est. | 174.9 | 409 | — | `pi_medium_reflect_gc4_37b_medium_20261127` |
| Medium · reflect (20) | Pi | GigaChat 3.5 Reasoning (thinking: low) | Premium | 2/20 | 1 632.19₽ | est. | 210.9 | 2176 | — | `pi_medium_reflect_giga35_low_20261107` |
| Medium · reflect (20) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: off) | н/д | 0/20 | н/д | est. | 84.6 | 935 | — | `oc_medium_reflect_giga35base_off_20261113` |
| Medium · reflect (20) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: ultra) | н/д | 0/20 | н/д | est. | 20.1 | 259 | — | `oc_medium_reflect_giga35base_ultra_20261114` |
| Medium · reflect (20) | Pi | GigaChat 3 Pro (thinking: n/a) | н/д | 0/20 | н/д | est. | 31.6 | 2948 | — | `pi_medium_reflect_gigachat3pro_20261109` |
| Medium · long (6/20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 6/6 (partial) | 13.40₽ | est. | 64.7 | 320 | ✅ | `dsh_medium_long_ds41flash1214_off_20261216` |
| Medium · long (6/20) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: medium) | Default | 2/6 (partial) | 6.29₽ | est. | 115.5 | 66 | ✅ | `oc_medium_long_ds41flash_medium_20261109` |
| Medium · long (6/20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: max) | Default | 6/6 (partial) | 18.69₽ | est. | 39.1 | 374 | — | `dsh_medium_long_ds41flash1214_max_20261216` |
| Medium · long (6/20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 5/6 (partial) | 20.11₽ | est. | 87.2 | 358 | — | `dsh_medium_long_ds41flash1214_high_20261217` |
| Medium · long (6/20) | DeepSeek Harness | DeepSeek-V4.1-Flash-1017 (thinking: off) | Balanced | 5/6 (partial) | 195.89₽ | est. | 244.9 | 436 | — | `dsh_medium_long_ds41flash_off_20261111` |
| Medium · long (6/20) | DeepSeek Harness | GPT-6.1-Sol (thinking: off) | Premium | 5/6 (partial) | 562.70₽ | est. | 88.7 | 566 | — | `dsh_medium_long_gpt61sol_off_20261126` |
| Medium · long (6/20) | DeepSeek Harness | Kimi-K3 (thinking: medium) | Premium | 5/6 (partial) | 1 457.66₽ | est. | 245.2 | 394 | — | `dsh_medium_long_kimik3_medium_20261126` |
| Medium · long (6/20) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 4/6 (partial) | 16.05₽ | est. | 35.3 | 405 | — | `oc_medium_long_ds41flash1214_high_20261217` |
| Medium · long (6/20) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: ultra) | Default | 4/6 (partial) | 18.91₽ | est. | 36.8 | 379 | — | `oc_medium_long_ds41flash1214_ultra_20261216` |
| Medium · long (6/20) | DeepSeek Harness | GLM-5.3-FlashX (thinking: max) | Premium | 4/6 (partial) | 373.24₽ | est. | 98.7 | 449 | — | `dsh_medium_long_glm53flashx_max_20261126` |
| Medium · long (6/20) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: max) | Balanced | 3/6 (partial) | 47.05₽ | est. | 48.5 | 598 | — | `pi_medium_long_ds41flash1214_max_20261216` |
| Medium · long (6/20) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: high) | Balanced | 3/6 (partial) | 52.16₽ | est. | 58.5 | 614 | — | `pi_medium_long_ds41flash1214_high_20261217` |
| Medium · long (6/20) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: high) | Balanced | 3/6 (partial) | 56.48₽ | est. | 128.2 | 183 | — | `oc_medium_long_ds41flash_high_20261109` |
| Medium · long (6/20) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: off) | Balanced | 3/6 (partial) | 58.55₽ | est. | 90.4 | 581 | — | `oc_medium_long_ds41flash1214_off_20261216` |
| Medium · long (6/20) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: off) | Balanced | 2/6 (partial) | 74.22₽ | est. | 58.3 | 630 | — | `pi_medium_long_ds41flash1214_off_20261216` |
| Medium · long (6/20) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: off) | Balanced | 2/6 (partial) | 94.45₽ | est. | 131.6 | 86 | — | `oc_medium_long_ds41flash_off_20261109` |
| Medium · long (6/20) | DeepSeek Harness | Gemini-3.8-Flash (thinking: off) | Premium | 1/6 (partial) | 2 675.78₽ | est. | 133.8 | 918 | — | `dsh_medium_long_gem38flash_off_20261126` |
| Medium · long (6/20) | OpenClaw | GPT-5.5 (thinking: off) | Premium | 1/6 (partial) | 12 926.41₽ | est. | 43.2 | 209 | — | `oc_medium_long_gpt55_off_20261110` |
| Medium · long (6/20) | Pi | GPT-5.5 (thinking: off) | Premium | 1/6 (partial) | 16 102.59₽ | est. | 47.6 | 426 | — | `pi_medium_long_gpt55_off_20261110` |
| Medium · long (6/20) | Pi | Claude Sonnet 4.6 (thinking: off) | Premium | 1/6 (partial) | 55 280.97₽ | est. | 119.4 | 2718 | — | `pi_medium_long_sonnet46_off_20261113` |
| Medium · long (6/20) | DeepSeek Harness | GigaChat 4 37B-A3 (thinking: high) | н/д | 0/6 (partial) | н/д | est. | 296.0 | 447 | — | `dsh_medium_long_gc4_37b_high_20261126` |
| Medium · long (6/20) | DeepSeek Harness | GigaChat 4 37B-A3 (thinking: medium) | н/д | 0/6 (partial) | н/д | est. | 500.8 | 764 | — | `dsh_medium_long_gc4_37b_medium_20261127` |
| Medium · long (6/20) | OpenClaw | — | н/д | 0/6 (partial) | н/д | est. | 40.3 | 326 | — | `oc_m66-plain-long_20261113` |
| Medium · long (6/20) | OpenClaw | — | н/д | 0/6 (partial) | н/д | est. | 22.0 | 173 | — | `oc_m66-ultra-long_20261114` |
| Medium · long (6/20) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: off) | н/д | 0/2 (partial) | н/д | est. | 45.6 | 4 | — | `oc_medium_long_ds41flash_off_20261108` |
| Medium · long (6/20) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: off) | н/д | 0/6 (partial) | н/д | est. | 40.3 | 326 | — | `oc_medium_long_giga35base_off_20261113` |
| Medium · long (6/20) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: ultra) | н/д | 0/6 (partial) | н/д | est. | 22.0 | 173 | — | `oc_medium_long_giga35base_ultra_20261114` |
| Medium · long (6/20) | OpenClaw | MiniMax-M3 (thinking: medium) | н/д | 0/6 (partial) | н/д | est. | 154.9 | 284 | — | `oc_medium_long_minimaxm3_medium_20261109` |
| Medium · long (6/20) | OpenClaw | MiniMax-M3 (thinking: off) | н/д | 0/6 (partial) | н/д | est. | 363.2 | 276 | — | `oc_medium_long_minimaxm3_off_20261109` |
| Medium · long (6/20) | Pi | DeepSeek-V4.1-Flash-1017 (thinking: n/a) | н/д | 0/3 (partial) | н/д | est. | 288.7 | 1650 | — | `pi_long_ds41flash_20261106` |
| Medium · long (6/20) | Pi | GigaChat 4 37B-A3 (thinking: medium) | н/д | 0/6 (partial) | н/д | est. | 311.9 | 1288 | — | `pi_medium_long_gc4_37b_medium_20261127` |
| Medium · long (6/20) | Pi | GigaChat 3.5 Reasoning (thinking: low) | н/д | 0/6 (partial) | н/д | est. | 62.2 | 1419 | — | `pi_medium_long_giga35_low_20261107` |
| Medium · long (6/20) | Pi | GigaChat 3 Pro (thinking: n/a) | н/д | 0/6 (partial) | н/д | est. | 23.5 | 1020 | — | `pi_medium_long_gigachat3pro_20261109` |
| Medium · long (6/20) | Pi | Claude Sonnet 4.6 (thinking: medium) | н/д | 0/6 (partial) | н/д | est. | 103.2 | 1004 | — | `pi_medium_long_sonnet46_medium_20261113` |
| Medium · feasibility (40) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: off) ★ | Default | 39/40 | 1.34₽ | est. | 31.1 | 431 | ✅ | `dsh_medium_feasibility_ds41flash1214_off_20261216` |
| Medium · feasibility (40) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: ultra) | Default | 39/40 | 1.42₽ | est. | 38.5 | 426 | — | `oc_medium_feasibility_ds41flash1214_ultra_20261216` |
| Medium · feasibility (40) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: max) | Default | 39/40 | 1.55₽ | est. | 24.3 | 492 | — | `pi_medium_feasibility_ds41flash1214_max_20261216` |
| Medium · feasibility (40) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: off) | Default | 39/40 | 1.56₽ | est. | 27.8 | 385 | — | `pi_medium_feasibility_ds41flash1214_off_20261216` |
| Medium · feasibility (40) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: max) | Default | 39/40 | 1.70₽ | est. | 35.4 | 476 | — | `dsh_medium_feasibility_ds41flash1214_max_20261216` |
| Medium · feasibility (40) | Pi | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 39/40 | 1.82₽ | est. | 136.3 | 556 | — | `pi_medium_feasibility_ds41flash1214_high_20261217` |
| Medium · feasibility (40) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: medium) | Balanced | 39/40 | 12.65₽ | est. | 123.7 | 811 | — | `oc_medium_feasibility_ds41flash_medium_20261108` |
| Medium · feasibility (40) | DeepSeek Harness | DeepSeek-V4.1-Flash-1017 (thinking: off) | Balanced | 39/40 | 12.68₽ | est. | 161.8 | 727 | — | `dsh_medium_feasibility_ds41flash_off_20261111` |
| Medium · feasibility (40) | DeepSeek Harness | Kimi-K3 (thinking: medium) | Balanced | 39/40 | 49.99₽ | est. | 152.2 | 499 | — | `dsh_medium_feasibility_kimik3_medium_20261126` |
| Medium · feasibility (40) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: high) | Balanced | 38/40 | 13.40₽ | est. | 105.0 | 783 | — | `oc_medium_feasibility_ds41flash_high_20261108` |
| Medium · feasibility (40) | OpenClaw | GPT-5.5 (thinking: off) | Premium | 38/40 | 259.46₽ | est. | 61.9 | 473 | — | `oc_medium_feasibility_gpt55_off_20261110` |
| Medium · feasibility (40) | Pi | GPT-5.5 (thinking: off) | Premium | 38/40 | 289.77₽ | est. | 125.9 | 712 | — | `pi_medium_feasibility_gpt55_off_20261110` |
| Medium · feasibility (40) | DeepSeek Harness | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 37/40 | 1.52₽ | est. | 45.2 | 440 | — | `dsh_medium_feasibility_ds41flash1214_high_20261217` |
| Medium · feasibility (40) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: off) | Balanced | 37/40 | 1.86₽ | est. | 42.1 | 509 | — | `oc_medium_feasibility_ds41flash1214_off_20261216` |
| Medium · feasibility (40) | DeepSeek Harness | GLM-5.3-FlashX (thinking: max) | Balanced | 37/40 | 13.35₽ | est. | 114.6 | 798 | — | `dsh_medium_feasibility_glm53flashx_max_20261126` |
| Medium · feasibility (40) | DeepSeek Harness | Gemini-3.8-Flash (thinking: off) | Balanced | 37/40 | 28.27₽ | est. | 114.9 | 890 | — | `dsh_medium_feasibility_gem38flash_off_20261126` |
| Medium · feasibility (40) | OpenClaw | DeepSeek-V4.1-Flash-1017 (thinking: off) | Balanced | 36/40 | 15.91₽ | est. | 169.6 | 873 | — | `oc_medium_feasibility_ds41flash_off_20261108` |
| Medium · feasibility (40) | OpenClaw | MiniMax-M3 (thinking: off) | Premium | 33/40 | 261.68₽ | est. | 266.4 | 989 | — | `oc_medium_feasibility_minimaxm3_off_20261109` |
| Medium · feasibility (40) | OpenClaw | MiniMax-M3 (thinking: medium) | Premium | 26/40 | 506.65₽ | est. | 385.8 | 1329 | — | `oc_medium_feasibility_minimaxm3_medium_20261109` |
| Medium · feasibility (40) | OpenClaw | DeepSeek-V4.1-Flash-1214 (thinking: high) | Default | 23/40 | 1.37₽ | est. | 25.9 | 243 | — | `oc_medium_feasibility_ds41flash1214_high_20261217` |
| Medium · feasibility (40) | Pi | Claude Sonnet 4.6 (thinking: medium) | Premium | 21/40 | 453.55₽ | est. | 474.7 | 2770 | — | `pi_medium_feasibility_sonnet46_medium_20261113` |
| Medium · feasibility (40) | Pi | Claude Sonnet 4.6 (thinking: off) | Premium | 20/40 | 1 640.02₽ | est. | 250.3 | 3031 | — | `pi_medium_feasibility_sonnet46_off_20261113` |
| Medium · feasibility (40) | DeepSeek Harness | GPT-6.1-Sol (thinking: off) | Premium | 14/40 | 52.99₽ | est. | 40.2 | 254 | — | `dsh_medium_feasibility_gpt61sol_off_20261126` |
| Medium · feasibility (40) | Pi | GigaChat 3.5 Reasoning (thinking: low) | Premium | 11/40 | 898.30₽ | est. | 517.1 | 2973 | — | `pi_medium_feasibility_giga35_low_20261107` |
| Medium · feasibility (40) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: off) | Premium | 1/40 | 380.05₽ | est. | 49.0 | 279 | — | `oc_medium_feasibility_giga35base_off_20261113` |
| Medium · feasibility (40) | OpenClaw | GigaChat 3.5-432B-A28B (thinking: ultra) | н/д | 0/40 | н/д | est. | 62.6 | 369 | — | `oc_medium_feasibility_giga35base_ultra_20261114` |
| Medium · feasibility (40) | Pi | GigaChat 3 Pro (thinking: n/a) | н/д | 0/40 | н/д | est. | 15.0 | 1408 | — | `pi_medium_feasibility_gigachat3pro_20261109` |
| Light (391) | Hermes | — | Default | 387/391 | 20.09₽ | est. | 404.6 | н/д | — | `hermes_full_391` |

**Anti-patterns — paying without winning** (dominated by a cheaper config with equal/better result):

- `Claude Sonnet 4.6 (thinking: off)` @ 1 640.02₽ (wave19-feasibility) ← `dsh_medium_feasibility_ds41flash1214_high_20261217`
- `MiniMax-M3 (thinking: medium)` @ 506.65₽ (wave19-feasibility) ← `dsh_medium_feasibility_ds41flash1214_high_20261217`
- `GPT-5.5 (thinking: off)` @ 320.52₽ (medium-reflect) ← `dsh_medium_reflect_ds41flash1214_high_20261217`
- `GigaChat 3 Pro (thinking: n/a)` @ 59.81₽ (shot-list) ← `dsh_shotlist_ds41flash1214_high_20261217`
- `GPT-6.1-Sol (thinking: off)` @ 52.99₽ (wave19-feasibility) ← `dsh_medium_feasibility_ds41flash1214_high_20261217`
- `Kimi-K3 (thinking: medium)` @ 49.99₽ (wave19-feasibility) ← `dsh_medium_feasibility_ds41flash1214_max_20261216`
- `GPT-OSS-120B (thinking: n/a)` @ 46.22₽ (shot-list) ← `dsh_shotlist_ds41flash1214_high_20261217`
- `Gemini-3.8-Flash (thinking: off)` @ 39.80₽ (medium-reflect) ← `dsh_medium_reflect_ds41flash1214_high_20261217`
- `GLM-5.2 (thinking: off)` @ 32.80₽ (shot-list) ← `dsh_shotlist_ds41flash1214_high_20261217`
- `Claude Fable 5.1 (thinking: n/a)` @ 31.60₽ (shot-list) ← `dsh_shotlist_ds41flash1214_high_20261217`
- `Claude Fable 5 (thinking: n/a)` @ 27.46₽ (shot-list) ← `dsh_shotlist_ds41flash1214_high_20261217`
- `Claude Sonnet 4.5 (thinking: n/a)` @ 20.79₽ (shot-list) ← `dsh_shotlist_ds41flash1214_high_20261217`
<!-- MSEL:END -->

## How to read it (situation recommendations)

- **`shot-list`** — the only densely comparable bucket (4 harnesses, full set).
  Action: **Default = DeepSeek-V4.1-Flash-1214**, `thinking: off`, on Pi or DeepSeek Harness (52/52 for 7–24 ₽).
- **`medium-reflect` (20)** — DeepSeek is on the Pareto frontier (16/20 @12.9₽); the new
  Gemini/Kimi give 17/20 but cost more (40–46₽) → only if those 2 tasks matter more than ₽.
- **`long-context` (6/20)** — partial → low confidence; ⚠️ but non-zero for the first time:
  **kimi 5/6 · gpt 5/6** (historically 0/6).
- **`wave19-feasibility` (40)** — DeepSeek 39/40 @12.7₽ is the cheap frontier; `Kimi-K3` 39/40
  but ×4 the cost (→ anti-pattern); **`GPT-6.1-Sol` 14/40 — avoid**.
- **Long/heavy multi-step tasks** — `Kimi-K3` (`medium`, raw max 61/66) or `GLM-5.3-FlashX`
  (`max`, best ₽/result, 55/66 for ~2.2k₽); or **dsh × 1214 `max`** (61/66 for 216 ₽ — orders of
  magnitude cheaper).
- **`light-391`** — no single-harness comparable pair → `unmeasured` only.
- **`hard-coupled (wave21)`** — not measured at all → no recommendation until runs exist.

## DeepSeek V4.1-Flash snapshots: 1017 vs 1214

DeepSeek ships V4.1-Flash as "dated" snapshots: **1017** (Oct 17) and **1214** (Dec 14). The
architecture is the same (MoE 552B + 196B Engram, ~1M context); post-training changes — the key
thing in 1214 is parallel tool calls ([Habr, Selectel](https://habr.com/ru/companies/selectel/articles/1120424/)).

| | DeepSeek-V4.1-Flash-1017 | DeepSeek-V4.1-Flash-1214 |
|---|---|---|
| cloud.ru catalogue id | `deepseek-ai/DeepSeek-V4.1-Flash-1017` | `deepseek-ai/DeepSeek-V4.1-Flash-1214` |
| context | 1 048 576 | 1 048 576 |
| input / output / cache_read, ₽ per 1M | 64.94 / 194.81 / 6.5 | **24.4122 / 122 / 0** |
| `reasoning_effort` | none, minimal, low, medium, high, xhigh, ultra, max | low, high, xhigh, max (or int 1–100); `medium` → 400 |
| ⚠️ base id | `deepseek-ai/DeepSeek-V4.1-Flash` **removed from the catalogue (404)** | only `-1017`, `-1214`, `-Latest` remain |

**Measured on harness-bench-fast** (matched pairs; 1017 — November run, harness 0.16.0):

- Shot List (52): 1017 — dsh `off` 51/52 (1.98M tok, 19.1 min, 43₽), dsh `max` 52/52 (7.11M, 84.1 min, 217₽);
  1214 — dsh `off` 51/52 (2.77M, 5.9 min, 18₽), dsh `max` 52/52 (2.98M, 6.6 min, 20₽).
- Medium-66: 1017 — dsh `off` 60/66 (103.2M, 502 min, 1680₽); 1214 — dsh `off` 60/66 (70.4M, 107 min, 160₽),
  dsh `max` 61/66 (103.9M, 96 min, 216₽).
- Token efficiency (tasks per 1M tokens): dsh Shot List `max` 7.3 → 17.4; Medium-66 dsh `off` 0.58 → 0.85.
- ₽: the whole 18-run 1214 batch (695M tokens) = **2 025₽**; at 1017 rates — **~46 500₽** (23×; cache billed at
  the input rate). For 1214 `cache_read`=0 by owner decision — do not compare its ₽ with 1017-era reconciled figures.

**What not to do (1214 anti-patterns):**

- Don't run `max`/`ultra` for +1 task: dsh Medium-66 `off` 70.4M tokens vs `max` 103.9M.
- Don't use OpenClaw `high` at depth: 45/66 (feasibility 23/40) vs `off` 55/66 and `ultra` 58/66.
- Don't pick the model from the old "DeepSeek-V4.1-Flash" (1017) rows: different tariff and API.

## Coverage & confidence

- `pass_rate` = passed/total from JSON (re-derived to catch stale fields).
- `cost_per_solved` = ₽ / solved tasks — the price axis and tiers.
- `coverage.full` = whether the full suite was measured; `coverage.version` = task-set version.
- Confidence: `high` (≥2 runs), `medium` (1 run, full suite), `low` (1 run, partial suite).

## Methodology

1. Source — `results/*.json`; premium-ladder ₽ come from provider billing **where a reconciled
   sidecar exists** (`results/reconciled/`), otherwise a tariff estimate (the `Basis` column).
2. Classification (harness/model/reasoning/suite) — shared `scripts/fork_metadata.py`, so stems
   match the published fork rows.
3. The Pareto frontier is computed **within a comparable set** (`bucket × total` = one task-set
   version), over `pass_rate ↑` and `cost_per_solved ↓`; a lone set yields no frontier; dominated → anti-patterns.
4. "Premium justified" rule (ADR R2-Q5): not dominated **and** ≥ +3 pp pass **or** closes ≥1
   floor/boundary task. No premium qualifies on current data.
5. Comparison only within one task-set version/protocol; partial coverage = `unmeasured`.
6. Tiers are terciles of ₽/solved **within a comparable set**, not global; `★` marks the
   cheapest frontier pick of a bucket (on a full set).
