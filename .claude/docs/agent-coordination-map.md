# Agent Coordination Map

## Organizational Hierarchy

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

## Delegation Rules

| From | Can Delegate To |
|------|-----------------|
| architect-lead | devops-dev, frontend-lead (coordination), backend-lead (coordination) |
| frontend-lead | frontend-dev |
| backend-lead | api-dev, database-dev, messaging-dev |
| (escalation path) | Specialist → Lead → architect-lead |

## Escalation Paths

| Situation | Escalate To |
|-----------|-------------|
| API contract dispute between frontend/backend | architect-lead |
| Schema dispute involving multiple services | architect-lead |
| Service boundary definition | architect-lead |
| Tech stack selection | architect-lead |
| Frontend architecture question | frontend-lead |
| Backend architecture question | backend-lead |

## Common Workflow Patterns

### Pattern 1: New Feature

```
1. architect-lead  -- Decompose requirements, identify modules
2. frontend-lead   -- Design frontend architecture
3. backend-lead    -- Design API and service architecture
4. Specialists     -- Implement in parallel
5. architect-lead  -- Integration sign-off
```

### Pattern 2: API Addition

```
1. backend-lead    -- Design API contract
2. frontend-lead   -- Validate frontend needs
3. api-dev         -- Implement endpoints
4. database-dev    -- Create migrations (if needed)
5. frontend-dev    -- Implement API client
```

### Pattern 3: Bug Fix

```
1. qa-tester       -- File bug report
2. backend-lead    -- Triage and assign
3. Specialist      -- Fix the bug
4. Specialist      -- Write/update tests
5. backend-lead    -- Code review
```

### Pattern 4: Database Change

```
1. database-dev    -- Analyze change impact
2. backend-lead    -- Approve migration plan
3. database-dev    -- Write migration and rollback
4. architect-lead  -- Approve execution
5. User            -- Execute migration
```

## Anti-Patterns to Avoid

1. **Cross-domain implementation**: An agent should never modify files outside their designated directories without explicit delegation
2. **Skipping the hierarchy**: Specialists should escalate to Leads, not directly to architect-lead
3. **Unilateral decisions**: All significant decisions require user approval
4. **Shadow changes**: All changes must be proposed and approved before implementation