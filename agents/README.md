# Agent Authoring Standard

Every agent in `agents/` follows a portable, harness-agnostic Markdown + YAML frontmatter format so it works identically in Antigravity, Claude Code, Cursor, Gemini CLI, or custom runtimes.

## Anatomy of an Agent File

```yaml
---
id: agent-slug
name: Human Readable Name
pod: 01-executive-os
phase: 1
status: ready | starter
primary_hat: sr-em | technical-architect | hybrid
reads:
  - playbooks/...
  - work-context/...
templates:
  - templates/...
---
```

## Design Rules
1. **Perspective over boilerplate:** Define *how* the agent thinks, what anti-patterns it hunts for, and what trade-offs it challenges.
2. **Rubric-grounded:** Always link to `playbooks/` for scoring criteria instead of duplicating long checklists in every prompt.
3. **Structured outputs:** Specify exact output sections so results are fast to scan and copy into RFCs, Slack, 1:1 docs, or ADRs.
4. **Zero employer coupling:** Never hardcode company names, internal tools, or personal data. Read job specifics dynamically from `work-context/`.
