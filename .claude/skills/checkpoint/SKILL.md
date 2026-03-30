---
name: checkpoint
description: "Save current progress to a checkpoint file. Use before context-heavy operations or as regular backup."
argument-hint: "[checkpoint description]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Bash, AskUserQuestion
---

# Progress Checkpoint

Save current development progress to a checkpoint file for recovery later.

---

## Workflow

### Phase 1: Gather Current State

1. **Collect git state**:
   ```bash
   git status
   git log --oneline -5
   ```

2. **Identify current work**:
   - Files being modified
   - Active feature/task
   - Test status

3. **Capture decisions**:
   - Recent architectural decisions
   - Pending choices
   - Blockers

---

### Phase 2: Create Checkpoint

Create checkpoint file at `production/session-state/checkpoints/YYYYMMDD_HHMM_description.md`:

```markdown
# Checkpoint: [Description]

**Time**: YYYY-MM-DD HH:MM
**Branch**: [current branch]

## Current Task

[What is being worked on]

## Progress

- [x] Completed item 1
- [x] Completed item 2
- [ ] In progress item
- [ ] Todo item

## Files Modified

| File | Status | Purpose |
|------|--------|---------|
| [path] | Modified/New | [purpose] |

## Key Decisions

1. [Decision 1 and rationale]
2. [Decision 2 and rationale]

## Open Questions

- [Question 1]
- [Question 2]

## Blockers

- [Blocker 1] - [status/resolution]

## Next Steps

1. [Next step 1]
2. [Next step 2]

## Test Status

- Unit tests: [X passing, Y failing]
- Integration tests: [status]

## Related Documents

- [Link to related specs/docs]
```

---

### Phase 3: Update Active State

Update `production/session-state/active.md` with checkpoint reference:

```markdown
<!-- STATUS -->
Project: [Project]
Feature: [Feature]
Task: [Task]
Last Checkpoint: [checkpoint file name]
<!-- /STATUS -->

## Current Work

[Summary of current work]

## Progress

- [x] Item 1
- [ ] Item 2 (in progress)
```

---

### Phase 4: Confirm

Report checkpoint creation:

> ✅ Checkpoint saved to `production/session-state/checkpoints/YYYYMMDD_HHMM_description.md`
>
> Run `/resume` to recover this checkpoint later.

---

## Usage

```
/checkpoint Implementing user authentication API
/checkpoint Before refactoring database layer
/checkpoint End of day - feature X 80% complete
```

---

## Output

- Timestamped checkpoint file
- Updated `active.md`
- Confirmation message