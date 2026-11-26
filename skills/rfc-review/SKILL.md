---
name: rfc-review
description: Run a multi-lens Technical Architect review of an RFC, design doc, or AI/ML launch proposal using the RFC Review Rubric and ML Production Readiness Rubric.
---

# Skill: Multi-Lens RFC & Architecture Review

## When to Use
Use when reviewing a Platform, MLOps, or Applied AI technical design doc, RFC, or architecture proposal.

## Workflow Steps
1. **Load Context & Rubrics:**
   - Read `agents/02-architecture-strategy/rfc-red-teamer.md`
   - Read `playbooks/rfc-review-rubric.md`
   - Read `playbooks/science-mlops-platform-seams.md`
   - If the proposal involves models, RAG, agents, or ML pipelines, also load `agents/03-applied-ai-science/experiment-eval-architect.md`, `agents/04-mlops-platform/mlops-readiness-auditor.md`, and `playbooks/ml-production-readiness-rubric.md`.
   - Check `work-context/stack.md` and `work-context/goals.md` (if present) for constraints.
2. **Classify the Proposal:**
   - Identify impacted disciplines (Platform / MLOps / Applied AI) and flag any **One-Way Door** decisions.
3. **Execute Structured Red-Team Pass:**
   - Evaluate against all 7 dimensions of `playbooks/rfc-review-rubric.md` (Problem/Non-Goals, Contracts/Seams, Failure Modes/Rollback, Security/Privacy, Observability, FinOps, AI/ML checks).
   - Rank every finding as **P0 (Blocker)**, **P1 (High Risk)**, **P2 (Simplification)**, or **Nit**.
4. **Produce Output:**
   - Use the output format in `agents/02-architecture-strategy/rfc-red-teamer.md`.
   - Include ready-to-paste constructive comments the user can post directly onto the RFC.
   - Offer to record any resulting architectural decision as an ADR in `work-context/memory/decisions/` using `templates/adr-decision-record.md`.
