# Tool & MCP Adapters

Keep your agents **tool-agnostic**. Instead of hardcoding Jira, Linear, Slack, or GitHub commands inside `agents/` or `playbooks/`, document how each employer's tools map to abstract capabilities inside `adapters/local/` (gitignored).

## Abstract Capability Contract

| Capability | Example Employer Tools | Used By Agents |
|---|---|---|
| **Work Tracking** | Linear, Jira, GitHub Projects, Asana | Chief of Staff, Tech Strategy, Incident Coach |
| **Code & PRs / RFCs** | GitHub, GitLab, Bitbucket | RFC Red-Teamer, Research-to-Prod, Platform DevEx |
| **Docs & Knowledge** | Google Docs, Notion, Confluence, Coda | Decision Archivist, Exec Comms, 1:1 Coach |
| **Messaging** | Slack, Microsoft Teams | Chief of Staff, Exec Comms |
| **Calendar** | Google Calendar, Outlook | Chief of Staff, 1:1 Coach |
| **Telemetry & Cost** | Datadog, Grafana, AWS Cost Explorer, BigQuery | FinOps Analyst, MLOps Auditor, Incident Coach |

## Setting Up at a New Company

1. Create `adapters/local/tool-map.md` (automatically gitignored) mapping the capabilities above to your company's approved MCP servers or CLIs.
2. Never store API tokens, workspace IDs, or private URLs in tracked files.
3. Confirm company security/AI policies before connecting any MCP server to employer data.
