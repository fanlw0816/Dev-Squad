---
name: release
description: "Release workflow for version bumping, changelog generation, and deployment preparation."
argument-hint: "[version or 'patch'|'minor'|'major']"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion
---

# Release Workflow

Prepare and execute a release with proper versioning and documentation.

---

## Workflow

### Phase 1: Version Decision

1. **Determine version bump**:

   | Type | When to Use | Example |
   |------|-------------|---------|
   | Patch | Bug fixes, minor changes | 1.0.0 → 1.0.1 |
   | Minor | New features, backward compatible | 1.0.0 → 1.1.0 |
   | Major | Breaking changes | 1.0.0 → 2.0.0 |

2. **Ask user**:
   - "What type of release? (patch/minor/major)"
   - "Or specify exact version (e.g., 1.2.0)"

---

### Phase 2: Pre-Release Checks

1. **Check all tests pass**:
   ```bash
   pytest tests/ -v
   ```

2. **Check no uncommitted changes**:
   ```bash
   git status
   ```

3. **Check main branch**:
   ```bash
   git branch --show-current
   ```

4. **Run deploy-check**:
   - Invoke `/deploy-check staging` first

---

### Phase 3: Generate Changelog

1. **Get commits since last release**:
   ```bash
   git log $(git describe --tags --abbrev=0)..HEAD --oneline
   ```

2. **Categorize changes**:
   ```markdown
   # Changelog

   ## [version] - YYYY-MM-DD

   ### Added
   - [New features]

   ### Changed
   - [Changes to existing features]

   ### Fixed
   - [Bug fixes]

   ### Breaking Changes
   - [Breaking changes with migration notes]

   ### Dependencies
   - [Dependency updates]
   ```

---

### Phase 4: Version Update

1. **Update version files**:
   - `package.json` (if Node.js)
   - `pyproject.toml` or `setup.py` (if Python)
   - `VERSION` file (if exists)

2. **Update changelog file**

3. **Commit version bump**:
   ```bash
   git add .
   git commit -m "chore: release v[version]"
   ```

---

### Phase 5: Tag and Branch

1. **Create tag**:
   ```bash
   git tag -a v[version] -m "Release v[version]"
   ```

2. **Push tag**:
   ```bash
   git push origin v[version]
   ```

---

### Phase 6: Deployment Preparation

1. **Build artifacts**:
   ```bash
   docker build -t myapp:v[version] .
   ```

2. **Run smoke tests on staging**:
   - Deploy to staging
   - Run smoke tests
   - Verify critical paths

3. **Generate release notes**:
   ```markdown
   # Release v[version]

   ## Release Date
   YYYY-MM-DD

   ## Summary
   [Brief description of this release]

   ## Highlights
   - [Key feature 1]
   - [Key feature 2]

   ## Breaking Changes
   [If any, with migration guide]

   ## Known Issues
   [If any]

   ## Upgrade Instructions
   [Steps to upgrade from previous version]
   ```

---

### Phase 7: Post-Release

1. **Deploy to production** (with approval):
   - "Ready to deploy to production. Proceed?"

2. **Create release on GitHub** (if applicable):
   - Title: `v[version]`
   - Description: Release notes

3. **Announce**:
   - Update team channels
   - Notify stakeholders

---

## Rollback Procedure

If issues found after release:

1. **Immediate rollback**:
   ```bash
   kubectl rollout undo deployment/myapp
   # or
   docker service update --image myapp:v[previous] myapp
   ```

2. **Document incident**:
   - What went wrong
   - Why it wasn't caught
   - How to prevent in future

---

## Output

- Version bump commit
- Git tag
- Changelog updated
- Release notes
- Deployment ready