---
name: regression-test
description: "Run and validate regression tests after changes to ensure no existing functionality is broken."
argument-hint: "[changed files or 'last-commit']"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash, AskUserQuestion
---

# Regression Test Workflow

Validate that recent changes haven't broken existing functionality.

---

## Workflow

### Phase 1: Identify Changed Scope

1. **Get changed files**:
   ```bash
   # If 'last-commit'
   git diff HEAD~1 --name-only

   # If specific files provided, use those
   ```

2. **Categorize changes**:
   | Category | Files |
   |----------|-------|
   | Frontend | [list] |
   | API | [list] |
   | Database | [list] |
   | Services | [list] |
   | Config | [list] |

---

### Phase 2: Determine Test Scope

Based on changes, determine which tests to run:

| Changed | Test Scope |
|---------|------------|
| Frontend component | Component tests + integration tests |
| API endpoint | API tests + service tests |
| Database migration | All integration tests + smoke tests |
| Service layer | Service tests + API tests |
| Config | Smoke tests + relevant integration tests |

---

### Phase 3: Run Tests

1. **Run unit tests**:
   ```bash
   pytest tests/unit -v
   # or
   npm test
   ```

2. **Run integration tests**:
   ```bash
   pytest tests/integration -v
   ```

3. **Run smoke tests** (if applicable):
   ```bash
   pytest tests/smoke -v
   ```

---

### Phase 4: Analyze Results

1. **If all tests pass**:
   - Report success
   - List coverage of changed areas

2. **If tests fail**:
   - For each failure:
     - Is this a legitimate regression?
     - Or is the test outdated?
   - Generate failure report

---

### Phase 5: Failure Report

```markdown
# Regression Test Report

## Summary
- Total tests: N
- Passed: N
- Failed: N
- Skipped: N

## Failures

### Test 1: [test_name]
- File: [path]
- Error: [error message]
- Analysis: [Likely cause]

### Test 2: [test_name]
...

## Recommendations

| Test | Action | Priority |
|------|--------|----------|
| [test] | Fix code (regression) | High |
| [test] | Update test (outdated) | Medium |
```

---

### Phase 6: Resolution

For each failure:

1. **If regression**:
   - Identify the change that caused it
   - Either fix the code or update the change
   - Re-run test

2. **If test outdated**:
   - Document why test needs update
   - Ask user: "Should I update this test?"

---

## Output

- Test execution results
- Failure analysis (if any)
- Resolution recommendations