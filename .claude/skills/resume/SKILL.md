---
name: resume
description: "Resume work from last checkpoint or session state. Use after context loss, session restart, or to pick up previous work."
argument-hint: "[checkpoint name or 'last']"
user-invocable: true
allowed-tools: Read, Glob, Grep, AskUserQuestion
---

# Resume Work

Load previous progress from checkpoint or session state to continue work.

---

## Workflow

### Phase 1: Find Available Checkpoints

1. **List checkpoints**:
   ```bash
   ls -lt production/session-state/checkpoints/
   ```

2. **Check active state**:
   - Read `production/session-state/active.md`

3. **If no argument provided**:
   - Show recent checkpoints
   - Ask user which to resume

---

### Phase 2: Load Checkpoint

If resuming from checkpoint file:

1. **Read checkpoint content**
2. **Summarize to user**:
   - When was it saved?
   - What was being worked on?
   - What was completed?
   - What's next?

3. **Read related files**:
   - Files mentioned in checkpoint
   - Modified files from git status

---

### Phase 3: Context Recovery

Present recovery summary:

```markdown
# Recovery Summary

**Checkpoint**: [name]
**Saved**: [timestamp]
**Branch**: [branch]

## What Was Being Done

[Description from checkpoint]

## Completed
- [x] Item 1
- [x] Item 2

## In Progress
- [ ] Item 3 (was at [specific point])

## Next Steps
1. [Next action]
2. [Following action]

## Files to Resume
- [file1] - [what was being done]
- [file2] - [what was being done]

## Open Questions
- [Question from checkpoint]
```

---

### Phase 4: Confirm Resume

Ask user:
> "I've loaded the checkpoint. Ready to continue with [next step]? Or would you like to do something else?"

---

### Phase 5: Update Active State

Update `active.md` with resumed context:

```markdown
<!-- STATUS -->
Project: [Project]
Feature: [Feature]
Task: [Task]
Resumed from: [checkpoint]
<!-- /STATUS -->

## Current Work

[Summary]

## Progress

- [x] Item 1
- [ ] Item 2 (resuming here)
```

---

## Usage

```
/resume              # Show recent checkpoints and pick one
/resume last         # Resume from most recent checkpoint
/resume 20260330     # Resume specific checkpoint by date prefix
```

---

## Output

- Checkpoint content displayed
- Related files loaded
- Recovery summary
- Ready to continue