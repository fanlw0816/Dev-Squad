---
paths:
  - "docker/**"
  - "Dockerfile*"
  - "docker-compose*"
  - ".dockerignore"
---

# Docker Configuration Rules

- No `:latest` image tags — use specific versions (e.g., `python:3.11-slim`, not `python:latest`)
- HEALTHCHECK instruction required in Dockerfile for long-running services
- Environment variables must be documented in README or .env.example
- Secrets must use Docker secrets or mounted files, not ENV variables
- Container naming must include project prefix
- Multi-stage builds required for production images (smaller final image)
- No running as root user — specify `USER app` or similar
- .dockerignore must exclude unnecessary files (node_modules, .git, __pycache__)

## Examples

**Correct** (multi-stage, health check, non-root, specific versions):
```dockerfile
# Build stage
FROM python:3.11-slim AS builder

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Production stage
FROM python:3.11-slim

# Create non-root user
RUN useradd --create-home --shell /bin/bash app

WORKDIR /app

# Copy from builder
COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --chown=app:app . .

USER app

EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8000/health || exit 1

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
```

**Correct** (docker-compose with secrets and health checks):
```yaml
version: "3.8"

services:
  api:
    build: .
    image: myproject/api:1.2.0  # Specific version
    container_name: myproject-api
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
    environment:
      - DATABASE_URL=postgresql://db:5432/mydb
      - REDIS_URL=redis://cache:6379
    secrets:
      - db_password
      - api_key

secrets:
  db_password:
    file: ./secrets/db_password.txt
  api_key:
    file: ./secrets/api_key.txt
```

**Incorrect** (latest tag, no health check, secrets in ENV):
```dockerfile
# VIOLATION: :latest tag
# VIOLATION: no HEALTHCHECK
# VIOLATION: secrets in ENV
# VIOLATION: running as root
FROM python:latest

ENV DATABASE_PASSWORD="secret123"  # WRONG: secret in ENV
ENV API_KEY="sk-abc123"           # WRONG: secret in ENV

COPY . .
RUN pip install -r requirements.txt

# No USER instruction - runs as root
# No HEALTHCHECK

CMD ["python", "main.py"]
```