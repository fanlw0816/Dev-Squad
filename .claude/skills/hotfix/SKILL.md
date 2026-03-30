---
name: hotfix
description: "Emergency fix workflow for production issues with minimal scope and fast turnaround."
argument-hint: "[issue description]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, Agent, AskUserQuestion
---

# Hotfix Workflow

Emergency fix workflow for critical production issues. Prioritizes speed and safety.

---

## Workflow

### Phase 1: Triage (5 minutes max)

1. **Gather critical information**:
   - "What's the production issue?"
   - "How many users affected?"
   - "Is there a workaround?"
   - "When did it start?"

2. **Assess severity**:

   | Severity | Criteria | Response |
   |----------|----------|----------|
   | P1 - Critical | Service down, data loss, security breach | Immediate hotfix |
   | P2 - High | Major feature broken | Hotfix within 1 hour |
   | P3 - Medium | Feature degraded | Next release |

3. **Decision**: Hotfix or scheduled fix?
   - If P1/P2: Proceed with hotfix
   - If P3: Recommend scheduled fix instead

---

### Phase 2: Root Cause Analysis (15 minutes max)

1. **Quick investigation**:
   - Check recent deployments
   - Check error logs
   - Identify the failing component

2. **Locate the bug**:
   - Find the problematic code
   - Understand the fix needed

3. **Document**:
   ```markdown
   # Hotfix: [Issue Title]

   ## Issue
   [Description of the problem]

   ## Root Cause
   [What's causing the issue]

   ## Affected Components
   - [Component 1]
   - [Component 2]

   ## Proposed Fix
   [What needs to change]

   ## Risk Assessment
   - Scope: [Single file / Multiple files / Database]
   - Risk: [Low / Medium / High]
   - Reversibility: [Easy / Moderate / Hard]
   ```

---

### Phase 3: Minimal Fix

**Critical principle**: Fix ONLY the immediate issue. No refactoring, no improvements.

1. **Create hotfix branch**:
   ```bash
   git checkout -b hotfix/[issue-id]-[description] main
   ```

2. **Implement minimal fix**:
   - Change only what's necessary
   - Don't improve surrounding code
   - Don't add new features

3. **Add test for the bug**:
   - Write a test that fails with current code
   - Test passes with the fix

---

### Phase 4: Fast Review

1. **Self-review checklist**:
   - [ ] Fix is minimal (only touches necessary code)
   - [ ] Test added for the bug
   - [ ] No unrelated changes
   - [ ] Existing tests still pass

2. **Quick peer review** (if team available):
   - Focus on: Does this fix the issue safely?
   - Skip: Code style, optimizations

---

### Phase 5: Deploy

1. **Deploy to staging**:
   - Verify fix works
   - Run smoke tests

2. **Deploy to production**:
   - Follow deployment procedure
   - Monitor for issues

3. **Verify**:
   - Confirm issue is resolved
   - Check error rates
   - Monitor user reports

---

### Phase 6: Post-Hotfix

1. **Create follow-up tasks**:
   - [ ] Proper fix (if hotfix was temporary)
   - [ ] Root cause prevention
   - [ ] Add more tests
   - [ ] Update monitoring

2. **Document incident**:
   - Create incident report
   - Update runbook if applicable

3. **Merge back to develop**:
   ```bash
   git checkout develop
   git merge hotfix/[issue-id]-[description]
   ```

---

## Hotfix Rules

| Rule | Reason |
|------|--------|
| Minimal scope only | Reduce risk of introducing new bugs |
| No refactoring | Refactoring can wait |
| Must have test | Prevent regression |
| Fast review | Time is critical |
| Document everything | Learn from incident |

## Output

- Minimal fix deployed
- Test added for the bug
- Incident documented
- Follow-up tasks created