<p align="center">
  <h1 align="center">Dev Squad</h1>
  <p align="center">
    AI-powered web development team in a single Claude Code session.
    <br />
    8 agents. 16 workflows. Progress memory. Full lifecycle: 0→1 and 1→N.
  </p>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <a href=".claude/agents"><img src="https://img.shields.io/badge/agents-8-blueviolet" alt="8 Agents"></a>
  <a href=".claude/skills"><img src="https://img.shields.io/badge/skills-16-green" alt="16 Skills"></a>
  <a href=".claude/hooks"><img src="https://img.shields.io/badge/hooks-7-orange" alt="7 Hooks"></a>
  <a href=".claude/rules"><img src="https://img.shields.io/badge/rules-7-red" alt="7 Rules"></a>
  <a href="https://docs.anthropic.com/en/docs/claude-code"><img src="https://img.shields.io/badge/built%20for-Claude%20Code-f5f5f5?logo=anthropic" alt="Built for Claude Code"></a>
</p>

---

## Why This Exists

Building web applications with AI is powerful — but a single chat session has no structure. No one stops you from hardcoding secrets, skipping API validation, writing spaghetti code, or deploying without testing. There's no architecture review, no service boundary enforcement, no one asking "does this API contract match between frontend and backend?"

**Dev Squad** solves this by giving your AI session the structure of a real development team. Instead of one general-purpose assistant, you get 8 specialized agents organized into a team hierarchy — architects who coordinate cross-module decisions, leads who own their domains, and specialists who do the hands-on work.

**Key features:**
- **Progress memory**: Never lose work — checkpoints and session state survive context loss
- **0→1 support**: Start new projects with structured workflows
- **1→N support**: Iterate on existing projects with change management

---

## What's Included

| Category | Count | Description |
|----------|-------|-------------|
| **Agents** | 8 | Specialized subagents: 3 Leads + 5 Specialists |
| **Skills** | 16 | Workflow commands for development, iteration, and operations |
| **Hooks** | 7 | Automated validation and progress preservation |
| **Rules** | 7 | Path-scoped coding standards |
| **Templates** | 5 | Document templates for APIs, services, schemas, messages, ADRs |

## Progress Memory

**Never lose your work again.** Dev Squad maintains file-backed progress state:

- **`/start`** — Detects saved progress, asks if you want to continue or start fresh
- **`/checkpoint`** — Save current progress at any point
- **`/resume`** — Load previous checkpoint to continue work

### How It Works

```
production/session-state/
├── active.md          # Current session state (auto-updated)
└── checkpoints/       # Manual checkpoints
```

1. **Session start**: Automatically checks for saved progress
2. **Pre-compaction**: State dumped before context compression
3. **Session end**: Progress logged
4. **Manual backup**: Run `/checkpoint` anytime

### Recovery Flow

```
Session crashes or context lost
        │
        ▼
Run /start
        │
        ├─ Progress found? ─→ "Continue previous work?"
        │                      │
        │                      ├─ Yes → /resume
        │                      └─ No → Fresh start
        │
        └─ No progress ─→ Fresh start options
```

## Agent Hierarchy

```
                    [Human Developer]
                           |
           +---------------+---------------+
           |               |               |
     architect-lead   frontend-lead   backend-lead
           |               |               |
     +-----+-----+   +-----+-----+   +-----+-----+
     |           |   |           |   |           |
  dba-dev   messaging-dev  frontend-dev  api-dev  devops-dev
```

### Leads (Tier 1)

| Agent | Description |
|-------|-------------|
| `architect-lead` | Architecture decisions, cross-module coordination, ADR authoring |
| `frontend-lead` | Frontend architecture, component design, state management |
| `backend-lead` | Backend architecture, API design, service boundaries |

### Specialists (Tier 2)

| Agent | Description | Tech Stack |
|-------|-------------|------------|
| `frontend-dev` | UI implementation, components | React/Vue |
| `api-dev` | API endpoints, business logic | FastAPI/Flask |
| `database-dev` | Schema, migrations, Redis | PostgreSQL, Redis |
| `messaging-dev` | Message queues, events | Pulsar, RabbitMQ |
| `devops-dev` | Docker, CI/CD, deployment | Docker |

## Skills (Workflow Commands)

Type `/` in Claude Code to access all skills:

### Session Management

| Skill | Purpose |
|-------|---------|
| `/start` | Smart onboarding — detects saved progress, continues or starts fresh |
| `/checkpoint` | Save current progress to a checkpoint file |
| `/resume` | Load previous checkpoint to continue work |

### New Development (0→1)

| Skill | Purpose |
|-------|---------|
| `/onboard-codebase` | Analyze and document existing codebase for AI-assisted development |
| `/feature-plan` | Coordinate full feature development across modules |
| `/api-design` | Design API endpoints with full specification |
| `/db-migrate` | Guided database migration with rollback |

### Iteration & Maintenance (1→N)

| Skill | Purpose |
|-------|---------|
| `/change-request` | Handle requirement changes with impact analysis |
| `/refactor` | Safely refactor code while preserving behavior |
| `/hotfix` | Emergency production fix with minimal scope |
| `/regression-test` | Validate changes don't break existing features |
| `/code-review` | Architecture and quality review |
| `/tech-debt` | Track and prioritize technical debt |

### Release & Operations

| Skill | Purpose |
|-------|---------|
| `/release` | Version bumping, changelog, deployment preparation |
| `/deploy-check` | Pre-deployment validation checklist |
| `/incident` | Production incident response workflow |

## Hooks (Automated Validation)

| Hook | Trigger | What It Does |
|------|---------|--------------|
| `validate-commit.sh` | `git commit` | Blocks hardcoded secrets, missing API validation, :latest Docker tags |
| `validate-push.sh` | `git push` | Warns on force push, direct pushes to main |
| `validate-docker.sh` | Dockerfile changes | Ensures Docker best practices |
| `validate-migration.sh` | Migration changes | Ensures rollback documentation |
| `session-start.sh` | Session open | Loads project context, shows saved progress |
| `session-stop.sh` | Session close | Logs session accomplishments |
| `pre-compact.sh` | Context compression | Dumps session state before compaction |

## Rules (Path-Scoped Standards)

Rules are automatically applied based on file location:

| Rule | Path | Enforces |
|------|------|----------|
| `frontend-code.md` | `src/frontend/**` | Component patterns, state management, no inline styles |
| `api-code.md` | `routes/**`, `controllers/**` | Request validation, error format, no hardcoded config |
| `service-code.md` | `services/**` | Clear boundaries, dependency injection |
| `database-code.md` | `migrations/**` | Migration naming, rollback docs, no hardcoded connections |
| `messaging-code.md` | `messaging/**` | Message versioning, idempotent consumers |
| `docker-code.md` | `Dockerfile*` | No :latest, health checks, no secrets in ENV |
| `test-code.md` | `tests/**` | Test naming, coverage, fixtures |

## Development Lifecycles

### Starting a New Project (0→1)

```
/start → /feature-plan → /api-design → /db-migrate → /deploy-check → /release
```

1. **`/start`** — Onboard and choose your tech stack
2. **`/feature-plan`** — Design and coordinate feature implementation
3. **`/api-design`** — Define API contracts
4. **`/db-migrate`** — Create database schemas
5. **`/deploy-check`** — Validate deployment readiness
6. **`/release`** — Ship to production

### Iterating on Existing Project (1→N)

```
/change-request → /refactor → /regression-test → /release
```

1. **`/onboard-codebase`** — (First time) Analyze and document existing code
2. **`/change-request`** — Plan requirement changes with impact analysis
3. **`/refactor`** — Improve code quality safely
4. **`/regression-test`** — Ensure nothing is broken
5. **`/release`** — Deploy new version

### Handling Production Issues

```
/hotfix → /regression-test → /release
```

1. **`/hotfix`** — Emergency fix with minimal scope
2. **`/regression-test`** — Validate the fix
3. **`/release`** — Deploy hotfix

## Getting Started

### Prerequisites

- [Git](https://git-scm.com/)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (`npm install -g @anthropic-ai/claude-code`)
- **Recommended**: Python 3 or Node.js (for JSON validation in hooks)

### Setup for New Projects

1. **Clone or copy this template**:
   ```bash
   git clone https://github.com/your-org/dev-squad.git my-project
   cd my-project
   ```

2. **Open Claude Code**:
   ```bash
   claude
   ```

3. **Run `/start`** — Choose "New project (0→1)"

### Setup for Existing Projects

1. **Copy `.claude/` and `production/` directories** to your existing project:
   ```bash
   cp -r dev-squad/.claude your-existing-project/
   cp -r dev-squad/production your-existing-project/
   ```

2. **Open Claude Code** in your project:
   ```bash
   cd your-existing-project
   claude
   ```

3. **Run `/start`** — It will detect existing code and offer to onboard

## Project Structure

```
.claude/
  settings.json              # Permissions and hooks configuration
  agents/                    # 8 agent definitions
  skills/                    # 16 workflow commands
  rules/                     # 7 path-scoped coding standards
  hooks/                     # 7 validation scripts
  docs/
    context-management.md    # Progress memory documentation
    agent-coordination-map.md
    coding-standards.md
    templates/               # 5 document templates
production/
  session-state/
    active.md                # Current session state
    checkpoints/             # Saved progress checkpoints
  session-logs/              # Session history
src/                         # Application source code
migrations/                  # Database migrations
tests/                       # Test suites
docs/                        # Technical documentation
docker/                      # Docker configuration
```

## How It Works

### Agent Coordination

- **Vertical delegation**: architect-lead delegates to frontend-lead/backend-lead, Leads delegate to Specialists
- **Horizontal consultation**: Same-tier agents can consult each other
- **Conflict resolution**: Disagreements escalate to architect-lead
- **Domain boundaries**: Agents don't modify files outside their domain without explicit delegation

### Collaboration Protocol

**This is not an auto-pilot system.** Every agent follows a strict collaboration protocol:

1. **Ask** — agents ask questions before proposing solutions
2. **Present options** — agents show 2-3 options with trade-offs
3. **You decide** — the user always makes the call
4. **Draft** — agents show work before finalizing
5. **Approve** — nothing gets written without your sign-off

### Automated Safety

Hooks run automatically on every session:

- **validate-commit.sh** blocks commits with hardcoded secrets, missing API validation, :latest Docker tags
- **validate-push.sh** warns on direct pushes to main
- **validate-docker.sh** ensures Docker best practices
- **validate-migration.sh** ensures migrations have rollback plans
- **pre-compact.sh** saves state before context compression

## Supported Tech Stack

| Layer | Technologies |
|-------|-------------|
| Frontend | React, Vue |
| Backend | FastAPI, Flask |
| Database | PostgreSQL, Redis |
| Messaging | Pulsar, RabbitMQ |
| Deployment | Docker |

## Customization

Everything is meant to be customized:

- **Add/remove agents** — modify agent files in `.claude/agents/`
- **Edit agent prompts** — tune behavior for your project
- **Modify skills** — adjust workflows in `.claude/skills/`
- **Add rules** — create new path-scoped rules
- **Tune hooks** — adjust validation strictness

## License

MIT License. See [LICENSE](LICENSE) for details.