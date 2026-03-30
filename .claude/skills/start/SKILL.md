---
name: start
description: "Smart onboarding — detects saved progress, lets you continue or start fresh. No assumptions."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, AskUserQuestion
---

# Smart Onboarding

This skill is the entry point for every session. It checks for saved progress first,
then guides you to the right workflow. It never assumes — it asks.

---

## Workflow

### 1. Detect Saved Progress (Silent, Priority)

**Before anything else**, check for existing progress:

1. **Read active session state**:
   - Check `production/session-state/active.md`
   - Look for STATUS block and current work

2. **Check for checkpoints**:
   - List files in `production/session-state/checkpoints/`
   - Find most recent checkpoint

3. **Detect project state**:
   - Source code exists? (`src/`, `*.py`, `*.js`, `*.ts`)
   - Tests exist? (`tests/`)
   - Docker configured? (`Dockerfile`)
   - Docs exist? (`docs/`)

**Store all findings internally.**

---

### 2. If Saved Progress Exists

If `active.md` has meaningful content OR checkpoints exist:

**Present the saved progress first:**

> **Welcome back! I found your previous progress:**
>
> ```
> Project: [from STATUS block]
> Feature: [from STATUS block]
> Task: [from STATUS block]
> Last updated: [from active.md]
> ```
>
> **Progress:**
> - [x] Completed item 1
> - [x] Completed item 2
> - [ ] Item 3 (in progress)
>
> **What would you like to do?**
>
> **A) Continue previous work** — Pick up where you left off
>
> **B) Start something new** — Begin a new feature or task
>
> **C) View full context** — Show all saved details before deciding

Wait for user's answer.

---

#### If A: Continue previous work

1. Run `/resume` to load full context
2. Show the next steps from the checkpoint
3. Ask: "Ready to continue with [next step]?"

---

#### If B: Start something new

1. Ask: "Should I archive the current progress first?"
   - If yes: Create checkpoint with `/checkpoint`, then clear `active.md`
   - If no: Just proceed (old progress remains available)
2. Go to "Ask Where the User Is" section

---

#### If C: View full context

1. Read and display full `active.md` content
2. Read and display latest checkpoint summary
3. Then ask: "Continue previous work or start new?"

---

### 3. If No Saved Progress (Fresh Start)

Present the fresh start options:

> **Welcome to Dev Squad!**
>
> I don't see any saved progress. Where are you at with your project?
>
> **A) New project (0→1)** — Start a new web application from scratch
>
> **B) Existing codebase (1→N)** — I have a working project and need to iterate
>
> **C) Onboard existing code** — Add AI assistance to an existing project
>
> **D) Specific task** — I know exactly what I need
>
> **E) Just exploring** — Show me what this system can do

Wait for user's answer.

---

### 4. Route Based on Answer

#### If A: New project (0→1)

1. Ask about project type:
   - "What kind of web application? (API service, full-stack app, microservices)"
2. Ask about tech stack:
   - "Frontend preference? (React, Vue, None)"
   - "Backend preference? (FastAPI, Flask, Django)"
3. Create initial `active.md` with project info
4. Recommend `/feature-plan` to design the first feature

---

#### If B: Existing codebase (1→N)

1. Share what you found: "I can see [X source files / Y migrations / Docker config]..."
2. Ask what kind of iteration:
   - "New feature" → `/feature-plan`
   - "Change existing feature" → `/change-request`
   - "Improve code quality" → `/refactor`
   - "Prepare for release" → `/release`

---

#### If C: Onboard existing code

1. Confirm: "I'll analyze your codebase for AI-assisted development."
2. Run `/onboard-codebase`
3. Create initial `active.md` with discovered architecture

---

#### If D: Specific task

Route to appropriate skill:

| Task | Skill |
|------|-------|
| Implement new feature | `/feature-plan` |
| Change existing feature | `/change-request` |
| Add API endpoint | `/api-design` |
| Database change | `/db-migrate` |
| Fix production issue | `/hotfix` |
| Refactor code | `/refactor` |
| Review code | `/code-review` |
| Run tests | `/regression-test` |
| Prepare release | `/release` |

---

#### If E: Just exploring

1. Explain the agent hierarchy
2. Show skills grouped by purpose
3. Offer to demonstrate

---

### 5. Update Session State

After routing decision:

1. **Update `production/session-state/active.md`** with:
   - Current task
   - Progress checklist
   - Files being worked on
   - Next steps

2. **Confirm with user** before proceeding to next skill

---

## Decision Flow

```
Start
  │
  ├─ Saved progress exists?
  │   │
  │   ├─ Yes ─→ Show progress → Continue? or Start new?
  │   │                           │
  │   │                           ├─ Continue → /resume
  │   │                           └─ Start new → Archive? → Fresh start options
  │   │
  │   └─ No ─→ Fresh start options
  │
  └─ Route to appropriate skill
```

---

## Example Interactions

### Returning User

```
> /start

Welcome back! I found your previous progress:

Project: E-commerce API
Feature: User Authentication
Task: Implement JWT refresh tokens
Last updated: 2026-03-30 14:30

Progress:
- [x] Set up JWT library
- [x] Create login endpoint
- [ ] Implement refresh token endpoint (in progress)
- [ ] Add token expiration tests

What would you like to do?
A) Continue previous work
B) Start something new
C) View full context

> A

Loading full context...
Ready to continue with: Implement refresh token endpoint
```

### New User

```
> /start

Welcome to Dev Squad!
I don't see any saved progress. Where are you at?

A) New project (0→1)
B) Existing codebase (1→N)
C) Onboard existing code
D) Specific task
E) Just exploring

> A

What kind of web application? (API service, full-stack app, microservices)
...
```