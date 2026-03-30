---
name: deploy-check
description: "Pre-deployment validation checklist for Docker, CI/CD, and environment configuration."
argument-hint: "[environment: dev|staging|prod]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash, AskUserQuestion
---

# Deployment Check Workflow

Validate readiness for deployment across infrastructure, configuration, and code.

---

## Workflow

### Phase 1: Environment Selection

Ask the user:
- "Which environment are you deploying to? (dev, staging, prod)"
- "Is this a new deployment or updating an existing one?"

---

### Phase 2: Docker Configuration Check

Verify Dockerfiles:

1. **Base image versions**
   - No `:latest` tags
   - All images pinned to specific versions

2. **Security**
   - Non-root user specified
   - No secrets in ENV variables
   - Proper .dockerignore configured

3. **Health checks**
   - HEALTHCHECK instruction present
   - Health endpoint implemented in application

4. **Multi-stage builds**
   - Production images use multi-stage for smaller size

Check docker-compose (if applicable):
- Service names follow convention
- Networks properly configured
- Volumes for persistent data
- Resource limits defined

---

### Phase 3: CI/CD Pipeline Check

Verify pipeline configuration:

1. **Build stage**
   - Dependencies locked (package-lock.json, requirements.txt with versions)
   - Lint and format checks pass
   - Build succeeds

2. **Test stage**
   - Unit tests configured
   - Integration tests configured
   - Coverage threshold enforced

3. **Deploy stage**
   - Environment variables configured in CI
   - Secrets stored in CI secrets (not in code)
   - Approval gate for production

4. **Rollback**
   - Rollback procedure documented
   - Previous version tagged

---

### Phase 4: Environment Configuration Check

Verify environment setup:

1. **Required variables**
   - All required environment variables documented
   - .env.example contains all variables
   - No hardcoded values in code

2. **Secrets management**
   - Database credentials in secrets manager
   - API keys in secrets manager
   - No secrets in version control

3. **Database**
   - Migration status clean
   - Database backups configured
   - Connection pooling configured

4. **Monitoring**
   - Health check endpoint responds
   - Logging configured
   - Error tracking configured

---

### Phase 5: Application Check

Verify application readiness:

1. **Health endpoints**
   - `/health` or `/healthz` returns 200
   - Checks database connectivity
   - Checks Redis connectivity (if used)

2. **Graceful shutdown**
   - SIGTERM handled properly
   - Connections closed cleanly
   - In-flight requests completed

3. **Performance**
   - Response times within budget
   - Memory usage within limits
   - No known memory leaks

---

### Phase 6: Generate Report

```markdown
# Deployment Readiness: [Environment]

## Summary

**Status**: READY / NOT READY

## Docker Configuration

| Check | Status | Notes |
|-------|--------|-------|
| No :latest tags | ✅/❌ | |
| Non-root user | ✅/❌ | |
| Health check | ✅/❌ | |
| Secrets not in ENV | ✅/❌ | |

## CI/CD Pipeline

| Check | Status | Notes |
|-------|--------|-------|
| Tests pass | ✅/❌ | |
| Lint passes | ✅/❌ | |
| Build succeeds | ✅/❌ | |
| Secrets configured | ✅/❌ | |

## Environment

| Check | Status | Notes |
|-------|--------|-------|
| All env vars documented | ✅/❌ | |
| Secrets in vault | ✅/❌ | |
| Migrations applied | ✅/❌ | |
| Backups configured | ✅/❌ | |

## Application

| Check | Status | Notes |
|-------|--------|-------|
| Health endpoint | ✅/❌ | |
| Graceful shutdown | ✅/❌ | |
| Performance OK | ✅/❌ | |

## Blocking Issues

1. [Issue that prevents deployment]
2. [Another blocking issue]

## Warnings (Non-blocking)

1. [Issue that should be addressed but doesn't block]
2. [Another warning]

## Recommended Actions Before Deployment

1. [Action item]
2. [Action item]
```