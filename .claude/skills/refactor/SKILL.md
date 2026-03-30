---
name: refactor
description: "Guided refactoring workflow for improving existing code without changing behavior."
argument-hint: "[target file or directory]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, Agent, AskUserQuestion
---

# Refactoring Workflow

Safely refactor existing code while preserving behavior.

---

## Workflow

### Phase 1: Identify Refactoring Target

1. **Ask the user**:
   - "What code do you want to refactor? (file path or pattern)"
   - "What's the goal? (improve readability, reduce complexity, extract module, etc.)"
   - "Any constraints? (don't change public API, keep performance, etc.)"

2. **Analyze current state**:
   - Read the target code
   - Identify code smells
   - Check test coverage

---

### Phase 2: Analysis

Run checks to understand the code:

1. **Complexity analysis**
   - Cyclomatic complexity
   - Lines of code
   - Number of dependencies

2. **Test coverage**
   - Are there existing tests?
   - What behaviors are tested?

3. **Dependencies**
   - Who calls this code?
   - What does this code call?

---

### Phase 3: Refactoring Plan

Generate a refactoring plan:

```markdown
# Refactoring Plan: [Target]

## Current State

| Metric | Value |
|--------|-------|
| Lines of code | N |
| Cyclomatic complexity | N |
| Test coverage | N% |
| Dependencies | N |

## Identified Issues

1. [Issue 1: e.g., "Deeply nested conditionals"]
2. [Issue 2: e.g., "Duplicate code in functions X and Y"]
3. [Issue 3: e.g., "Mixed responsibilities in class Z"]

## Refactoring Steps

### Step 1: [Refactoring action]
- File: [path]
- Change: [description]
- Risk: Low/Medium/High
- Tests to update: [list]

### Step 2: [Refactoring action]
...

## Safety Measures

- [ ] All existing tests pass before starting
- [ ] Run tests after each step
- [ ] Keep changes small and atomic
- [ ] No behavior changes

## Rollback Strategy
[How to undo if something goes wrong]
```

---

### Phase 4: Pre-Refactoring Safety

Before any changes:

1. **Ensure tests exist and pass**
   ```bash
   pytest tests/ -v
   ```

2. **If no tests exist**:
   - Offer to create characterization tests first
   - "This code has no tests. Should I create characterization tests before refactoring?"

3. **Create backup branch**
   ```bash
   git checkout -b refactor/[target]-backup
   ```

---

### Phase 5: Execute Refactoring

For each step in the plan:

1. **Make the change**
   - Small, focused change
   - Follow existing code style

2. **Run tests immediately**
   ```bash
   pytest tests/related -v
   ```

3. **If tests fail**:
   - Debug the failure
   - Either fix the change or revert
   - Do NOT modify tests to pass (unless test was wrong)

4. **Commit after each successful step**

---

### Phase 6: Post-Refactoring Verification

1. **Run full test suite**
   ```bash
   pytest tests/ -v
   ```

2. **Check code quality**
   - Lint passes
   - Type checks pass (if applicable)

3. **Review with user**
   - Show before/after diff
   - Highlight improvements

---

## Refactoring Patterns

Common refactoring patterns available:

| Pattern | When to Use |
|---------|-------------|
| Extract Function | Long functions, duplicate code |
| Extract Class | Class with multiple responsibilities |
| Rename Variable/Function | Unclear names |
| Move Function | Function in wrong class |
| Replace Conditional with Polymorphism | Complex switch/if-else chains |
| Decompose Conditional | Complex conditional logic |
| Consolidate Duplicate Conditional Fragments | Same code in all branches |
| Replace Magic Number with Constant | Hardcoded values |
| Introduce Parameter Object | Long parameter list |
| Remove Assignments to Parameters | Parameter reassignment |

---

## Output

- Refactored code
- All tests passing
- Git commits for each step
- Summary of improvements