# Work Context Overlay (Example Template)

Copy this folder to `work-context/` (which is strictly `.gitignore`d) whenever you start a new role:

```bash
cp -r work-context.example work-context
```

Keep all employer-specific files inside `work-context/`. For extra hygiene, you can store `work-context/` on a company-managed machine or encrypted volume and symlink it into this repo.

## Recommended Directory Layout Inside `work-context/`

```text
work-context/
├── org.md                 # Team structure, direct reports, stakeholders, peer EMs/Staff
├── stack.md               # Cloud, K8s, ML infra, serving stack, data platforms, acronyms
├── goals.md               # Current half/quarter OKRs, key launches, constraints
└── memory/
    ├── decisions/         # Local ADRs & LDRs
    ├── 1on1s/             # Running 1:1 docs (never committed)
    ├── meetings/          # Raw notes & extracted action items
    ├── reviews/           # RFC reviews & ML readiness audits
    └── brag-log.md        # Anonymized career impact log
```
