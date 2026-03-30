---
name: change-request
description: "Guided workflow for handling requirement changes in existing features."
argument-hint: "[change description]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, Agent, AskUserQuestion
---

# Change Request Workflow

Handle requirement changes for existing features with impact analysis and safe implementation.

---

## Workflow

### Phase 1: Understand the Change

1. **Gather requirements**
   - "What feature is being changed?"
   - "What's the current behavior?"
   - "What's the new expected behavior?"
   - "Why is this change needed?"

2. **Identify affected components**
   - Find related code: `Grep` for keywords, function names, API paths
   - Check related tests
   - Check documentation

---

### Phase 2: Impact Analysis

1. **Code impact**
   - Which files need modification?
   - Are there shared components that affect other features?
   - Is this a breaking change for existing consumers?

2. **Data impact**
   - Does this require database schema changes?
   - Are there data migration requirements?
   - Is backward compatibility needed?

3. **API impact**
   - Is this a breaking API change?
   - Do we need versioning (v2 endpoint)?
   - What's the deprecation strategy?

4. **Test impact**
   - Which existing tests need updates?
   - What new tests are needed?
   - Is regression testing required?

---

### Phase 3: Change Proposal

Generate a change proposal document:

```markdown
# Change Request: [Title]

## Summary
[Brief description of the change]

## Current Behavior
[How it works now]

## New Behavior
[How it should work after change]

## Impact Assessment

### Code Changes
| File | Change Type | Risk |
|------|-------------|------|
| [file] | Modified/New/Deleted | Low/Medium/High |

### API Changes
| Endpoint | Change Type | Breaking? |
|----------|-------------|-----------|
| [endpoint] | Modified/New/Deprecated | Yes/No |

### Database Changes
| Table | Change | Migration Required |
|-------|--------|-------------------|
| [table] | [change] | Yes/No |

### Tests Affected
- [test files that need updates]

## Migration Strategy
[How to transition existing users/data]

## Rollback Plan
[How to revert if issues arise]

## Timeline
| Phase | Estimated Effort |
|-------|-----------------|
| Implementation | [hours/days] |
| Testing | [hours/days] |
| Deployment | [hours/days] |
```

---

### Phase 4: Stakeholder Review

Use `AskUserQuestion` to confirm:

1. "Is this impact assessment correct?"
2. "Should we proceed with this approach?"
3. "Any additional constraints or requirements?"

---

### Phase 5: Implementation

1. **Create feature branch** (if not exists)

2. **Implement in order**:
   - Database migrations (if needed)
   - Backend changes
   - Frontend changes
   - Update tests
   - Update documentation

3. **Run validation**:
   - Unit tests pass
   - Integration tests pass
   - No regressions

---

### Phase 6: Verification Checklist

Before marking complete:

- [ ] All affected code updated
- [ ] Tests updated and passing
- [ ] Documentation updated
- [ ] Migration tested (if applicable)
- [ ] Rollback procedure documented
- [ ] No breaking changes OR deprecation notice issued

---

## Output

- Change proposal document
- Implemented changes
- Updated tests
- Updated documentation
- Rollback procedure