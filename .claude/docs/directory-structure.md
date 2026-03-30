# Directory Structure

```
/
├── CLAUDE.md                    # Master configuration
├── .claude/                     # Agent definitions, skills, hooks, rules
│   ├── settings.json            # Permissions and hooks configuration
│   ├── agents/                  # 8 agent definitions
│   ├── skills/                  # 8 workflow commands
│   ├── rules/                   # 7 path-scoped coding standards
│   ├── hooks/                   # 6 validation scripts
│   └── docs/                    # Documentation and templates
│       └── templates/           # 5 document templates
├── src/                         # Application source code
│   ├── frontend/                # Frontend code (React/Vue)
│   └── backend/                 # Backend code (FastAPI/Flask)
├── migrations/                  # Database migrations
├── tests/                       # Test suites
├── docs/                        # Technical documentation
│   ├── api/                     # API specifications
│   └── architecture/            # Architecture Decision Records
├── docker/                      # Docker configuration
├── scripts/                     # Utility scripts
└── production/                  # Production management
    ├── session-state/           # Session state (gitignored)
    └── session-logs/            # Session logs (gitignored)
```