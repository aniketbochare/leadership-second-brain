# RFC-[NNNN]: [Title]

- **Author(s):**
- **Technical Architect / Sponsor:**
- **Status:** Draft | In Review | Approved | Rejected
- **Target Launch / Milestone:**
- **Disciplines Impacted:** [ ] Applied AI  [ ] MLOps  [ ] Platform  [ ] Product  [ ] Security/Legal

---

## 1. Executive Summary (BLUF)
In 3–5 sentences: what are we building, why now, what measurable outcome does it move, and what is the estimated cost/timeline?

## 2. Context, Goals & Non-Goals
- **Goals:** (measurable outcomes)
- **Non-Goals:** (explicitly out of scope to prevent creep)
- **Success Metrics:** (business KPIs, latency/reliability SLOs, adoption targets)

## 3. Proposed Architecture
- High-level diagram (Mermaid or link)
- Core components, data flow, and ownership boundaries
- Explicit API / Schema / Model contracts

## 4. Alternatives Considered
Why not a simpler baseline, vendor/OSS tool, or existing internal platform primitive?

## 5. Failure Modes, Reliability & Rollback
- Dependency failure behavior (timeouts, retries, circuit breakers, fallbacks)
- Blast radius & mitigation
- Migration plan & step-by-step rollback strategy

## 6. AI / ML Considerations *(Remove if pure infra)*
- Baseline & offline evaluation metrics (and how they map to online metrics)
- Training-serving parity & data lineage
- Drift/quality monitoring, guardrails, and human-in-the-loop fallback

## 7. Security, Privacy & Compliance
- AuthN/AuthZ, tenant isolation, PII handling, audit logging

## 8. FinOps & Capacity Plan
- Compute / storage / GPU / API token unit economics at launch and 12-month projection
- Cost guardrails & scaling limits

## 9. Rollout Plan & Open Questions
- Phased rollout (dev → shadow → canary → GA)
- Unresolved questions requiring review sign-off
