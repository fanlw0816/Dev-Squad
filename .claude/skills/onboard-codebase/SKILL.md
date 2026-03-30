---
name: onboard-codebase
description: "Analyze and document existing codebase for AI-assisted development. Use when adding this framework to an existing project."
argument-hint: "[directory or 'all']"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion
---

# Codebase Onboarding Workflow

Analyze and document existing codebase to enable effective AI-assisted development.

---

## Workflow

### Phase 1: Discovery

1. **Scan project structure**:
   ```bash
   find . -type f -name "*.py" -o -name "*.js" -o -name "*.ts" | head -100
   ```

2. **Identify main components**:
   - Frontend framework
   - Backend framework
   - Database type
   - Messaging system
   - Deployment setup

3. **Ask clarifying questions**:
   - "What's the main purpose of this application?"
   - "What are the key features?"
   - "Any known issues or technical debt?"

---

### Phase 2: Architecture Analysis

1. **Map the architecture**:

   ```markdown
   # Architecture Overview

   ## Tech Stack
   | Layer | Technology | Version |
   |-------|------------|---------|
   | Frontend | [Framework] | [Version] |
   | Backend | [Framework] | [Version] |
   | Database | [Type] | [Version] |
   | Cache | Redis | [Version] |
   | Messaging | [System] | [Version] |

   ## Project Structure
   [Directory tree with descriptions]

   ## Key Modules
   | Module | Path | Purpose |
   |--------|------|---------|
   | [Name] | [Path] | [Description] |
   ```

2. **Identify entry points**:
   - API routes
   - Main components
   - Background jobs
   - Event handlers

3. **Find configuration**:
   - Environment variables
   - Config files
   - Secrets management

---

### Phase 3: Code Patterns Analysis

1. **Identify coding patterns**:
   - Naming conventions
   - File organization
   - Error handling style
   - Logging approach

2. **Document patterns**:
   ```markdown
   # Code Patterns

   ## Naming Conventions
   - Files: [pattern]
   - Classes: [pattern]
   - Functions: [pattern]
   - Variables: [pattern]

   ## File Organization
   - Controllers in: [path]
   - Services in: [path]
   - Models in: [path]

   ## Error Handling
   [How errors are handled]

   ## Logging
   [Logging approach]
   ```

---

### Phase 4: Dependency Mapping

1. **Identify key dependencies**:
   ```bash
   cat requirements.txt  # or package.json
   ```

2. **Map internal dependencies**:
   - Which modules depend on which?
   - Are there circular dependencies?
   - What's shared across modules?

3. **Document**:
   ```markdown
   # Dependencies

   ## External Dependencies
   | Package | Version | Purpose |
   |---------|---------|---------|
   | [name] | [version] | [purpose] |

   ## Internal Module Dependencies
   ```
   [Module A] → [Module B] → [Module C]
   ```
   ```

---

### Phase 5: Test Coverage Analysis

1. **Check existing tests**:
   ```bash
   find . -name "*_test.py" -o -name "*.test.js" -o -name "*.spec.ts"
   ```

2. **Analyze coverage**:
   - Which modules have tests?
   - What's the coverage percentage?
   - What's missing?

3. **Document**:
   ```markdown
   # Test Coverage

   ## Current State
   - Total test files: N
   - Estimated coverage: N%

   ## Tested Modules
   - [Module 1]: [test files]

   ## Untested Modules
   - [Module A]
   - [Module B]

   ## Priority for New Tests
   1. [Critical path without tests]
   2. [Next priority]
   ```

---

### Phase 6: Generate Documentation

Create the following files:

1. **`docs/architecture/overview.md`** - Architecture overview
2. **`docs/architecture/module-map.md`** - Module documentation
3. **`docs/development/patterns.md`** - Code patterns and conventions
4. **`docs/development/testing.md`** - Test coverage and strategy

---

### Phase 7: Update Configuration

1. **Update `CLAUDE.md`**:
   - Add tech stack info
   - Add project-specific patterns
   - Link to generated docs

2. **Create `.claude/docs/existing-codebase.md`**:
   ```markdown
   # Existing Codebase Context

   ## Onboarding Date
   [Date]

   ## Key Findings
   - [Finding 1]
   - [Finding 2]

   ## Known Issues
   - [Issue 1]
   - [Issue 2]

   ## Technical Debt
   - [Debt item 1]
   - [Debt item 2]

   ## Recommendations
   - [Recommendation 1]
   - [Recommendation 2]
   ```

---

## Output

- Architecture documentation
- Module map with dependencies
- Code patterns documentation
- Test coverage analysis
- Updated CLAUDE.md
- Known issues and recommendations