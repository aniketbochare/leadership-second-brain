# RFC & Technical Design Review Rubric

Used by the **RFC Red-Teamer** and **Technical Architect** workflows across Platform, MLOps, and Applied AI systems.

## Review Severity Tiers
- **P0 — Blocker:** Must be resolved before implementation (data loss, security/privacy flaw, unbounded cost, unrecoverable failure mode, broken cross-team contract, missing eval/baseline for AI).
- **P1 — High Risk / Clarify Before Merge:** Significant trade-off, missing rollback/migration plan, ambiguous ownership, or unproven scaling assumption.
- **P2 — Recommendation / Simplification:** Cleaner abstraction, reduced operational burden, or better DevEx.
- **Nit:** Minor wording, formatting, or optional polish.

---

## 1. Problem Framing & Non-Goals
- [ ] Is the problem grounded in a clear user, developer, or business outcome—not a solution looking for a problem?
- [ ] Are **Non-Goals** explicit so scope creep is prevented?
- [ ] Were at least **2 credible alternatives** (including "do nothing / buy / simpler baseline") seriously evaluated with trade-offs?

## 2. Architecture, Contracts & Seams
- [ ] Are system boundaries, APIs, data schemas, and versioning contracts explicit?
- [ ] Does this cross a **Science ↔ MLOps ↔ Platform** seam? If so, who owns the contract, SLA, and on-call?
- [ ] Are One-Way Door decisions (storage formats, public APIs, vendor lock-in, multi-tenancy model) clearly called out?

## 3. Scale, Reliability & Failure Modes
- [ ] What happens when every downstream dependency is slow, throttled, stale, or returns garbage?
- [ ] Are timeouts, retries (with jitter/idempotency), circuit breakers, rate limits, and backpressure designed in?
- [ ] What is the **blast radius** of a bad deploy, bad config, or bad model push?
- [ ] Is there a safe **migration path** and a tested **rollback plan** (including stateful/schema rollback)?

## 4. Security, Privacy & Governance
- [ ] AuthN/AuthZ, least privilege, secret management, tenant isolation.
- [ ] PII / sensitive data handling: logging redaction, retention, training-data consent, prompt/response storage.
- [ ] For GenAI/Agents: prompt injection, tool-execution sandboxing, output validation/guardrails.

## 5. Observability & Operability
- [ ] Golden signals (latency p50/p95/p99, error rate, throughput, saturation) defined with target SLOs.
- [ ] How will an on-call engineer debug this at 3 AM? (structured logs, trace IDs, runbooks, dashboards).
- [ ] Who owns ongoing KTLO, dependency upgrades, and alert fatigue?

## 6. Economics & Capacity (FinOps)
- [ ] Estimated steady-state and peak compute/storage/GPU/token costs.
- [ ] Cost per unit of value (e.g., \$ per 1,000 inferences, \$ per training run, GPU utilization target).
- [ ] Hard guardrails against runaway spend (token caps, autoscaling ceilings, budget alerts).

## 7. AI / ML Specific Checks (When Applicable)
- [ ] Offline eval metric clearly linked to online business metric—and a simple baseline exists for comparison.
- [ ] Training-serving skew analyzed (feature computation parity, preprocessing determinism).
- [ ] Graceful degradation / deterministic fallback if model latency spikes or confidence drops.
- [ ] Shadow mode, canary, or A/B rollout strategy defined with explicit stop/rollback criteria.
