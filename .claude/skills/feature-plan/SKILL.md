---
name: feature-plan
description: "Coordinate full feature development across frontend, backend, and database modules."
argument-hint: "[feature description]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, Agent, AskUserQuestion
---

# Feature Planning Workflow

Orchestrate the development of a complete feature across multiple modules.

---

## Team Composition

- **architect-lead** — Overall coordination, cross-module decisions
- **backend-lead** — API and service coordination
- **frontend-lead** — UI component coordination
- **api-dev** — API endpoint implementation
- **frontend-dev** — UI implementation
- **database-dev** — Schema and migration (if needed)
- **messaging-dev** — Event handling (if needed)

---

## Workflow

### Phase 1: Requirement Analysis

1. Ask the user:
   - "Describe the feature in 2-3 sentences"
   - "What user problem does this solve?"
   - "What's the expected timeline?"

2. Use `Agent` tool with `architect-lead`:
   - Provide the feature description
   - Ask for module decomposition
   - Identify which modules are affected (frontend, backend, database, messaging)

3. Present the decomposition to user for approval

---

### Phase 2: Architecture Design

1. For each affected module, spawn the relevant Lead agent:

   ```
   Agent(subagent_type="backend-lead", prompt="Design backend architecture for [feature]...")
   Agent(subagent_type="frontend-lead", prompt="Design frontend architecture for [feature]...")
   ```

2. Collect proposals from each Lead

3. Use `architect-lead` to coordinate cross-module interfaces:
   - API contracts between frontend and backend
   - Event schemas for messaging
   - Database schema for data layer

4. Present consolidated architecture to user:
   - File structure
   - API endpoints
   - Database changes
   - Event flows

5. Get user approval on architecture

---

### Phase 3: Implementation (Parallel)

Spawn Specialists in parallel where possible:

```
# Backend work
Agent(subagent_type="api-dev", prompt="Implement API endpoints for [feature]...")

# Frontend work (can run in parallel)
Agent(subagent_type="frontend-dev", prompt="Implement UI components for [feature]...")

# Database (if needed, can run in parallel)
Agent(subagent_type="database-dev", prompt="Create migration for [feature]...")

# Messaging (if needed)
Agent(subagent_type="messaging-dev", prompt="Implement event handlers for [feature]...")
```

**Decision Points**: Use `AskUserQuestion` when Specialists need clarification.

---

### Phase 4: Integration

1. Review all Specialist outputs
2. Verify API contracts match between frontend and backend
3. Verify database schema matches API requirements
4. Check that all configuration is externalized

---

### Phase 5: Validation

Offer to run validation:
- "Should I run tests to verify the implementation?"
- "Would you like to run `/code-review` on the new code?"

---

### Phase 6: Sign-off

Generate a summary report:

```markdown
# Feature: [Feature Name]

## Status: COMPLETE / NEEDS WORK / BLOCKED

## Implemented Components

| Component | File | Status | Owner |
|-----------|------|--------|-------|
| API Endpoints | src/backend/api/... | ✅ Complete | api-dev |
| Frontend Components | src/frontend/... | ✅ Complete | frontend-dev |
| Database Migration | migrations/... | ✅ Complete | database-dev |
| Event Handlers | messaging/... | ✅ Complete | messaging-dev |

## Tests
- Unit tests: [X] passing
- Integration tests: [X] passing

## Open Issues
- [List any issues or follow-up tasks]

## Next Steps
- [Recommended next actions]
```

---

## Output

A complete feature implementation with:
- Working code in all affected modules
- Tests for critical paths
- Documentation updates
- Summary report