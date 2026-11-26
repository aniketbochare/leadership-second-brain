# Model Card & Science → MLOps Handoff Contract

Use this contract when transitioning a model, RAG system, or AI agent from exploration into production engineering.

## 1. Overview & Ownership
- **Model / System Name & Version:**
- **Applied AI Owner:**
- **MLOps / Serving Owner:**
- **Target Product Surface & Use Case:**
- **Out-of-Scope Uses (Do NOT use for):**

## 2. Baseline & Evaluation Summary
- **Baseline Compared Against:**
- **Golden Eval Dataset (version/hash & size):**
- **Headline Offline Metrics vs. Baseline:**
- **Critical Slice / Edge-Case Performance:**
- **Expected Online KPI & Guardrail Metrics:**

## 3. Reproducibility & Artifacts
- **Code Repo / Commit SHA:**
- **Training / Eval Data Snapshot & Lineage:**
- **Model Weights / Prompt Template Registry URI:**
- **Feature / Preprocessing Parity Notes:** (exact shared library or verification test)

## 4. Serving Envelope & Fallback Contract
- **Input / Output Schema:**
- **Latency Budget:** p50 ___ ms | p95 ___ ms | p99 ___ ms
- **Expected QPS (avg / peak):**
- **Hardware / API Dependency & Unit Cost:** (\$ per 1k requests)
- **Fallback Behavior on Timeout / Error / Low Confidence:**

## 5. Safety, Privacy & Drift Monitoring
- **PII / Sensitive Data Constraints:**
- **Guardrails / Red-Team Test Status:**
- **Drift & Quality Signals to Alert On:**
- **Rollback Trigger & Procedure:**
