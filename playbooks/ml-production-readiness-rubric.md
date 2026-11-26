# ML & AI Production Readiness Rubric

Go/No-Go gate used by the **MLOps Readiness Auditor**, **Experiment & Eval Architect**, and **Research-to-Prod Translator** before promoting any model, RAG pipeline, or AI agent to production.

## Gate Decision Levels
- **GO:** All P0 gates pass; P1 items have dated follow-up owners.
- **CONDITIONAL GO (Shadow / Canary Only):** Core safety and observability pass; limited traffic while validating online metrics.
- **NO-GO:** Any P0 gate fails.

---

## Gate 1: Problem, Baseline & Eval Rigor (Applied AI)
- **P0 — Golden Eval Set:** Versioned, leakage-free evaluation dataset representing real production distribution AND known edge/adversarial cases.
- **P0 — Baseline Comparison:** Quantitative lift demonstrated over a simple heuristic, prior production model, or cheaper/smaller model.
- **P0 — Offline ↔ Online Proxy Alignment:** Explicit hypothesis linking offline eval metrics to online product/business KPIs and guardrails.
- **P1 — Slice Analysis:** Performance broken down by critical cohorts/segments (not just aggregate averages).

## Gate 2: Data Lineage & Training-Serving Parity (Science ↔ MLOps)
- **P0 — Reproducibility:** Exact data snapshot/hash, code commit, config, prompt version, and model weights logged in registry.
- **P0 — Zero Silent Skew:** Feature transforms / tokenization / retrieval chunking shared or verified identical between offline eval and online serving.
- **P1 — Freshness & Backfill:** Data staleness SLOs defined; backfill procedure documented.

## Gate 3: Serving, Latency & Fallback Resilience (MLOps ↔ Platform)
- **P0 — Latency & Load Tested:** p95/p99 latency and throughput verified under peak + 2x load on production-equivalent hardware.
- **P0 — Graceful Fallback:** Deterministic or lightweight fallback path tested when model times out, OOMs, rate-limits, or produces invalid structured output.
- **P0 — One-Click Rollback:** Verified ability to revert model weights, prompts, or routing config in minutes without code redeployment.

## Gate 4: Safety, Privacy & AI Governance
- **P0 — Data & PII Compliance:** Training/inference data approved for use; PII scrubbed from logs/traces/evals as required.
- **P0 — Guardrails & Abuse Controls:** For LLMs/agents—input/output validation, tool-permission boundaries, rate/cost caps, red-team test results recorded.
- **P1 — Model Card Complete:** Intended use, out-of-scope uses, known limitations, and owner documented (`templates/model-card-handoff.md`).

## Gate 5: Post-Launch Observability & Lifecycle (MLOps)
- **P0 — Operational Alerts:** Latency, error rate, GPU memory/utilization, and token/cost burn alerts wired to on-call.
- **P0 — Quality / Drift Monitoring:** Automated tracking of input feature drift, output distribution shifts, fallback rate, and ongoing human/LLM-as-judge eval sampling.
- **P1 — Retraining / Refresh Plan:** Clear ownership and trigger criteria for retraining, prompt tuning, or deprecation.

## Gate 6: Economics (FinOps)
- **P0 — Unit Cost Sign-Off:** Projected monthly compute/API spend at launch and 6-month scale approved against expected value.
