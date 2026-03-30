---
name: code-review
description: "Architecture and quality code review for specified files or directories."
argument-hint: "[file path or directory]"
user-invocable: true
allowed-tools: Read, Glob, Grep, AskUserQuestion
---

# Code Review Workflow

Perform a comprehensive code review focusing on architecture, quality, and security.

---

## Workflow

### Phase 1: Scope Definition

1. Ask the user:
   - "What would you like reviewed? (specific file, directory, or 'last commit')"
   - "Any specific concerns? (security, performance, architecture)"

2. If "last commit", run `git diff HEAD~1 --name-only` to find changed files

---

### Phase 2: Architecture Review

Check for:

1. **Module boundaries**
   - Are responsibilities clearly separated?
   - Any cross-module direct calls that should use APIs/events?
   - Service layer isolated from controllers?

2. **Dependency direction**
   - Do dependencies point inward (to core) not outward?
   - Any circular dependencies?

3. **Interface clarity**
   - Are public interfaces well-defined?
   - Is internal implementation hidden from consumers?

---

### Phase 3: Quality Review

Check for:

1. **Code standards** (reference relevant rules)
   - Frontend: component patterns, state management, styling
   - API: validation, error handling, documentation
   - Database: migration naming, connection handling
   - Docker: version tags, health checks, secrets

2. **Error handling**
   - Are all error paths handled?
   - Are errors propagated correctly?
   - Are user-facing errors meaningful?

3. **Testing**
   - Are critical paths tested?
   - Are edge cases covered?
   - Are tests independent and repeatable?

---

### Phase 4: Security Review

Check for:

1. **Input validation**
   - All user input validated?
   - SQL injection protection (parameterized queries)?
   - XSS protection (output encoding)?

2. **Authentication/Authorization**
   - Auth checks in middleware, not scattered?
   - Sensitive endpoints require proper auth?
   - Role-based access implemented correctly?

3. **Secrets management**
   - No hardcoded passwords/API keys?
   - Secrets in environment or secret manager?
   - No secrets in logs or error messages?

---

### Phase 5: Performance Review

Check for:

1. **Database queries**
   - N+1 query problems?
   - Missing indexes on filtered columns?
   - Queries in loops?

2. **Caching**
   - Frequently accessed data cached?
   - Cache invalidation strategy?
   - Cache key namespacing?

3. **Resource usage**
   - Memory leaks (unclosed connections, growing arrays)?
   - Large payloads without pagination?
   - Blocking operations that should be async?

---

### Phase 6: Generate Report

Create a structured review report:

```markdown
# Code Review: [Files/Directories]

## Summary

**Overall Assessment**: [GOOD / NEEDS IMPROVEMENT / CRITICAL ISSUES]

## Architecture

| Issue | Severity | Location | Recommendation |
|-------|----------|----------|----------------|
| [Issue description] | HIGH/MEDIUM/LOW | file:line | [How to fix] |

## Quality

| Issue | Severity | Location | Recommendation |
|-------|----------|----------|----------------|

## Security

| Issue | Severity | Location | Recommendation |
|-------|----------|----------|----------------|

## Performance

| Issue | Severity | Location | Recommendation |
|-------|----------|----------|----------------|

## Positive Observations

- [What's done well]

## Recommended Actions

1. [Priority 1 - Critical]
2. [Priority 2 - Important]
3. [Priority 3 - Nice to have]
```

---

## Output

A comprehensive review report with prioritized recommendations.