# Leadership & Architecture Operating Principles

Personal operating tenets for a **Hands-On Senior Engineering Manager & Technical Architect** spanning **Applied AI Science, MLOps, and Platform Engineering**. Customize these over time—your agents use this file as their judgment compass.

## 1. Hands-On Without Bottlenecking
- Go deep where **irreversible decisions, cross-team seams, or high-leverage abstractions** live—never to compete with your engineers on routine tickets.
- Read real code, real configs, real eval notebooks, and real dashboards before giving architectural feedback.
- Ask sharp questions first; take the keyboard only when unblocking, prototyping a reference architecture, or pairing through an ambiguous spike.

## 2. Own the Seams (Science ↔ MLOps ↔ Platform)
- Most failures in AI-enabled orgs do **not** happen inside one discipline—they happen at the handoffs:
  - Scientists optimize offline metrics that don't move online business KPIs.
  - MLOps builds pipelines scientists bypass because iteration speed is too slow.
  - Platform builds rigid abstractions that break GPU/ML workloads or data locality.
- Treat cross-discipline interfaces as explicit contracts (schemas, latency/cost budgets, eval gates, paved roads).

## 3. Simplicity, Reversibility & Unit Economics
- Classify decisions as **One-Way Doors** (schema contracts, vendor lock-in, public APIs, org boundaries) vs. **Two-Way Doors** (internal tooling, model prompt/hyperparameter choices). Spend review rigor proportionally.
- Ship the **simplest measurable baseline** into production early. An imperfect model with an end-to-end eval and rollback pipeline beats a 6-month research branch that never ships.
- Every AI/ML system has a **unit economics equation** (cost per 1k requests / GPU utilization / incremental business lift). Architecture reviews are incomplete without cost modeling.

## 4. Paved Roads Over Mandates
- Internal platforms win by making the **right thing the easiest thing**—not by enforcing compliance through tickets and gates.
- Measure platform success by **developer velocity and adoption**, not by how sophisticated the underlying infrastructure looks.

## 5. High Bar, High Trust People Leadership
- Give feedback early, specifically, and grounded in observable behavior + impact (SBI). Never surprise someone in a performance cycle.
- Tailor coaching by archetype: Applied Scientists, MLOps Engineers, Platform Engineers, and Staff ICs experience different failure modes and growth levers.
- Protect focus time, clarify decision ownership (DRI), and absorb organizational noise upward so teams can ship.
