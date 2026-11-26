# Managing the Three-Way Seam: Applied AI Science ↔ MLOps ↔ Platform

A field guide for a **Hands-On Sr. EM & Technical Architect** owning all three functions (or bridging them across org boundaries).

---

## 1. Archetype Incentives & Natural Friction

| Discipline | Primary Optimization Target | What Frustrates Them | Common Blind Spot |
|---|---|---|---|
| **Applied AI Scientists** | Model quality, novelty, fast hypothesis iteration | Rigid infra, slow data access, boilerplate YAML/K8s | Tail latency, unit cost, edge-case failure modes, KTLO |
| **MLOps Engineers** | Reproducibility, pipeline reliability, serving SLOs, FinOps | Unversioned notebooks, "throw it over the wall" models, silent schema changes | Over-building generic ML platforms before 2nd use case exists |
| **Platform Engineers** | Multi-tenancy, security, uptime, standardized golden paths | Snowflake GPU clusters, special-case exemptions, unreviewed infra spend | Treating stateful/GPU/ML workloads like stateless CRUD microservices |

---

## 2. Classic Seam Anti-Patterns (Detect Early)

1. **"Notebook Over the Wall"**
   - *Symptom:* Science finishes a 3-month exploration and hands MLOps an undocumented Python script with hardcoded paths and 4x the latency budget.
   - *Fix:* Embed an MLOps/Platform partner at **Kickoff** (not handoff). Define latency, cost, and data contracts before modeling starts.
2. **"Premature Cathedral Platform"**
   - *Symptom:* MLOps/Platform spends 2 quarters building a custom orchestrator/feature store while Scientists hack around it in raw scripts to ship features.
   - *Fix:* **Rule of Three**—build golden paths by extracting working patterns from real production AI workloads, measured by voluntary scientist adoption.
3. **"Offline Metric Victory, Online Business Flatline"**
   - *Symptom:* Model improves offline F1/NDCG/eval score by +8%, ships with huge fanfare, and moves zero product metrics.
   - *Fix:* Require an explicit offline-to-online causal hypothesis and fast shadow/A-B iteration before deep optimization.
4. **"Unowned 3 AM Pager"**
   - *Symptom:* Model quality degrades silently due to upstream data drift; Platform says "pods are healthy," MLOps says "pipeline ran," Science says "we don't carry a pager."
   - *Fix:* Shared SLOs with explicit tiering: Platform owns infra/compute uptime, MLOps owns pipeline/serving/monitoring health, Science owns model-quality regression triage and eval baselines.
5. **"GPU Sprawl & Invisible Burn"**
   - *Symptom:* Idle A100/H100 notebooks, uncached LLM calls, oversized models serving simple tasks.
   - *Fix:* Showback dashboards by team/project, auto-idle shutdowns for dev GPUs, and tiered model routing (small/fast model first, large model only when needed).

---

## 3. Healthy Interface Contracts

- **Science → MLOps Contract:** Delivered via `templates/model-card-handoff.md` (reproducible artifact, golden eval set, latency/cost envelope, fallback behavior).
- **MLOps → Platform Contract:** Declarative compute/GPU profiles, isolated namespaces/quotas, standardized telemetry/secrets/IAM primitives.
- **Platform → Everyone Contract:** Paved roads with self-service templates, <30 min "hello world to staging" experience, clear escape hatches when workloads genuinely outgrow defaults.
