# Leadership Second Brain

A portable, tool-agnostic **Second Brain & Agent Operating System** for a **Hands-On Senior Engineering Manager & Technical Architect** leading teams across **Applied AI Science, MLOps, and Platform Engineering**.

## Core Design Principle: Clean-Room Portability

You should be able to carry your **judgment, mental models, rubrics, templates, and agent workflows** from job to job—without ever carrying a single byte of employer proprietary data.

```text
leadership-second-brain/   <-- Personal Git repo (portable across every job)
├── agents/                <-- 18 specialized agent personas & review protocols
├── playbooks/             <-- Your personal rubrics, anti-patterns & mental models
├── skills/                <-- Repeatable workflows (SKILL.md format)
├── templates/             <-- RFCs, ADRs, model handoffs, 1:1s, 30-60-90 plans
├── adapters/              <-- Employer-agnostic connector patterns (MCP / CLIs)
├── scripts/               <-- Portability & IP-hygiene checks
└── work-context/          <-- GITIGNORED! Local job overlay (never committed)
```

- **Portable Core (`agents/`, `playbooks/`, `skills/`, `templates/`):** Stateless intelligence you own forever.
- **Job Overlay (`work-context/`):** Gitignored directory populated at each new company from `work-context.example/` (org chart, tech stack, OKRs, local meeting/1:1 notes).

## Quick Start (Day 1 at Any Job)

1. **Initialize your local work context** (never committed to Git):
   ```bash
   cp -r work-context.example work-context
   ```
2. Fill in `work-context/org.md`, `work-context/stack.md`, and `work-context/goals.md` (or keep `work-context/` in a separate company-approved encrypted folder and symlink it).
3. Open this repository in your agent harness (**Antigravity**, Claude Code, Cursor, Gemini CLI, etc.). The harness reads [`AGENTS.md`](./AGENTS.md) to route requests to the right agent, playbook, and template.
4. Before committing improvements to your personal repo, run the IP-hygiene check:
   ```bash
   ./scripts/audit-portability.sh
   ```

## Agent Roster Overview

| Pod | Agents | Status |
|---|---|---|
| **01. Executive OS** | Chief of Staff, Decision Archivist, Exec Comms Ghostwriter | Phase 1 (Ready) |
| **02. Architecture & Strategy** | RFC Red-Teamer *(Ready)*, Tech Strategy Synthesizer, FinOps & Build-vs-Buy | Phase 2 / 4 |
| **03. Applied AI & Science** | Experiment & Eval Architect *(Ready)*, Research-to-Prod Translator *(Ready)*, SOTA Scout | Phase 2 / 4 |
| **04. MLOps & Platform** | MLOps Readiness Auditor *(Ready)*, Platform DevEx Advisor, Incident & Postmortem Coach | Phase 2 / 3 / 4 |
| **05. People & Org Leadership** | 1:1 Coaching Partner *(Ready)*, Perf & Promo Architect, Hiring Calibration, Org Topology | Phase 3 / 4 |
| **06. Career Mobility** | First-90-Days Navigator, Brag Doc Curator | Phase 4 |

See [`ROADMAP.md`](./ROADMAP.md) for the full 4-phase rollout plan.
