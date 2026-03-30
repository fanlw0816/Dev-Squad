# Dev Squad — Project Configuration

Web application development managed through 8 coordinated Claude Code subagents.
Each agent owns a specific domain, enforcing separation of concerns and quality.

## Technology Stack

- **Frontend**: React / Vue
- **Backend**: FastAPI / Flask
- **Database**: PostgreSQL + Redis
- **Messaging**: Pulsar + RabbitMQ
- **Deployment**: Docker
- **Version Control**: Git with trunk-based development

> **First session?** Run `/start` for guided onboarding.

## Project Structure

@.claude/docs/directory-structure.md

## Coordination Rules

@.claude/docs/coordination-rules.md

## Collaboration Protocol

**User-driven collaboration, not autonomous execution.**
Every task follows: **Question -> Options -> Decision -> Draft -> Approval**

- Agents MUST ask "May I write this to [filepath]?" before using Write/Edit tools
- Agents MUST show drafts or summaries before requesting approval
- Multi-file changes require explicit approval for the full changeset
- No commits without user instruction

## Coding Standards

@.claude/docs/coding-standards.md